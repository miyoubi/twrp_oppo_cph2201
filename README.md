# TWRP device tree for OPPO CPH2201 (MT6889)

TWRP 12.1 device tree for the OPPO CPH2201 / Reno5 Pro family
(MediaTek Dimensity 1000+).

`cph2201` is the product device. `CPH2201`, `OP4EA3`, `ossi` and `mt6889`
remain in the OTA assert list for compatible variants.

## Building

Place this directory in a TWRP 12.1 source tree as:

```text
device/oppo/device_twrp_oppo_mt6889
```

Then:

```bash
source build/envsetup.sh
lunch twrp_cph2201-eng
mka recoveryimage
```

The output is a recovery image. It does not replace the boot, vendor,
system or DTBO partitions.

## Notes

- The BOE panel notch offsets are opt-in: `TW_PANEL_VARIANT=boe mka recoveryimage`.
- The prebuilt DTB has the MTK primary dual-pipe path disabled for the
  Samsung DSC panel. Use `tools/patch-dtb-dual-pipe.py --enable prebuilt/dtb.img`
  to restore it.
