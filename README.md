# TWRP device tree for OPPO MT6889

TWRP 12.1 device tree for the OPPO MT6889 platform (MediaTek Dimensity
1000+), used by the Reno5 Pro family.

The product name stays `PDSM00` so existing Reno5 Pro ZIPs see the device
name they expect. `CPH2201`, `OP4EA3` and `ossi` are also accepted by the
OTA assert list.

## Building

Place this directory in a TWRP 12.1 source tree as:

```text
device/oppo/device_twrp_oppo_mt6889
```

Then:

```bash
source build/envsetup.sh
lunch twrp_mt6889-eng
mka recoveryimage
```

The output is a recovery image. It does not replace the boot, vendor,
system or DTBO partitions.

## Notes

- `PRODUCT_DEVICE` is `PDSM00` for ZIP compatibility.
- The BOE panel notch offsets are opt-in: `TW_PANEL_VARIANT=boe mka recoveryimage`.
- The prebuilt DTB has the MTK primary dual-pipe path disabled for the
  Samsung DSC panel. Use `tools/patch-dtb-dual-pipe.py --enable prebuilt/dtb.img`
  to restore it.
