#!/usr/bin/env python3
"""Toggle MTK_DRM_OPT_PRIM_DUAL_PIPE in a MediaTek DTB.

The Samsung AMOLED panel driver sets DSC slice_mode=1, which makes
mtk_crtc_is_dual_pipe() return true when MTK_DRM_OPT_PRIM_DUAL_PIPE is enabled.
The BOE panel uses slice_mode=0 and does not take that path. Recovery only
needs a simple framebuffer, so the dual-pipe path can be disabled for the
Samsung panel without changing the BOE path.

Usage:
    tools/patch-dtb-dual-pipe.py --disable prebuilt/dtb.img
    tools/patch-dtb-dual-pipe.py --enable  prebuilt/dtb.img
"""

import argparse
import struct
import sys
from pathlib import Path

FDT_MAGIC = 0xD00DFEED
FDT_BEGIN_NODE = 1
FDT_END_NODE = 2
FDT_PROP = 3
FDT_NOP = 4
FDT_END = 9
HELPER_NAME = "helper-name"
HELPER_VALUE = "helper-value"
TARGET_OPT = "MTK_DRM_OPT_PRIM_DUAL_PIPE"


def find_fdt(blob: bytes) -> int:
    magic = struct.pack(">I", FDT_MAGIC)
    offset = blob.find(magic)
    if offset < 0:
        raise ValueError("no FDT magic found")
    return offset


def properties(blob: bytes, fdt_offset: int):
    header = struct.unpack_from(">10I", blob, fdt_offset)
    (magic, totalsize, off_struct, off_strings, off_rsvmap, version,
     last_comp_version, boot_cpuid, size_strings, size_struct) = header
    if magic != FDT_MAGIC:
        raise ValueError("bad FDT header")
    struct_start = fdt_offset + off_struct
    strings_start = fdt_offset + off_strings
    pos = struct_start
    path = []
    while True:
        token = struct.unpack_from(">I", blob, pos)[0]
        pos += 4
        if token == FDT_BEGIN_NODE:
            end = blob.index(b"\0", pos)
            name = blob[pos:end].decode("ascii", "replace")
            path.append(name)
            pos = end + 1
            while pos % 4:
                pos += 1
        elif token == FDT_END_NODE:
            if path:
                path.pop()
        elif token == FDT_PROP:
            length, nameoff = struct.unpack_from(">II", blob, pos)
            pos += 8
            data_offset = pos
            name_end = blob.index(b"\0", strings_start + nameoff)
            name = blob[strings_start + nameoff:name_end].decode("ascii", "replace")
            yield "/" + "/".join(p for p in path if p), name, data_offset, length
            pos += length
            while pos % 4:
                pos += 1
        elif token == FDT_NOP:
            continue
        elif token == FDT_END:
            break
        else:
            raise ValueError(f"bad FDT token {token:#x} at {pos - 4:#x}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--disable", action="store_true")
    group.add_argument("--enable", action="store_true")
    parser.add_argument("dtb", type=Path)
    args = parser.parse_args()

    blob = bytearray(args.dtb.read_bytes())
    fdt_offset = find_fdt(blob)
    names = None
    name_prop = None
    value_prop = None
    for path, name, data_offset, length in properties(blob, fdt_offset):
        if name == HELPER_NAME:
            raw = bytes(blob[data_offset:data_offset + length])
            names = [s.decode("ascii") for s in raw.split(b"\0") if s]
            name_prop = (path, data_offset, length)
        elif name == HELPER_VALUE:
            value_prop = (path, data_offset, length)
    if names is None or value_prop is None:
        raise SystemExit("helper-name/helper-value properties not found")
    if TARGET_OPT not in names:
        raise SystemExit(f"{TARGET_OPT} not present in helper-name")
    index = names.index(TARGET_OPT)
    path, data_offset, length = value_prop
    if length != len(names) * 4:
        raise SystemExit(
            f"helper-value has {length // 4} cells but helper-name has {len(names)} entries")
    if index * 4 + 4 > length:
        raise SystemExit("helper-value is too short")
    old = struct.unpack_from(">I", blob, data_offset + index * 4)[0]
    new = 0 if args.disable else 1
    struct.pack_into(">I", blob, data_offset + index * 4, new)
    args.dtb.write_bytes(blob)
    print(f"{args.dtb}: {path}/{HELPER_VALUE}[{index}] ({TARGET_OPT}) {old} -> {new}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
