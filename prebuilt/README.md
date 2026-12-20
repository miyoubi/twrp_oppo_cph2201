# Prebuilt boot images

These files are the MT6889 prebuilts used by the known-working Reno5 Pro
TWRP tree. They are kept here so the tree is reproducible without a local
Android build tree.

| File | Purpose | SHA-256 |
|---|---|---|
| `kernel` | Gzipped arm64 kernel | `bfb2ca3ff7a0dded1d3948fb0533e2bca41ac325d738aedf97dd58940fd2b656` |
| `dtb.img` | MT6889 DTB (FDT at offset 64) | `f2008797cf90d5e8e1760eaf4a235d2d5a0cfd1778c50662b8c5d16ed86e1b0f` |
| `dtbo.img` | MT6889 DTBO (five concatenated FDTs) | `0d2623fe6cbeb08b9f53c2656fa458b04b061c373b00d2a99559db2027e7d63d` |

Replace these with the images from the exact target device when the panel,
touch controller or kernel command line differs.
