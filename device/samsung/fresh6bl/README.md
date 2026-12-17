# TWRP device tree for Samsung Galaxy Watch6 44mm (SM-R940 / fresh6bl)

Based on the device tree by AhmetTheDev0725 (auto-generated from the stock
recovery image), adapted to build with TWRP minimal manifest (`twrp-12.1`).

Changes compared to the original tree:
- switched to the `vendor/twrp` product layout (`twrp_fresh6bl`);
- updated prebuilt kernel, dtb and recovery dtbo from the latest stock firmware
  `R940XXS2CZF5` (Wear OS 16, 2026-07);
- added stock kernel modules (`lib/modules`) and vendor firmware to the recovery
  ramdisk so display and touch work in recovery;
- added `system_ext`, `vendor_dlkm` and `system_dlkm` to `recovery.fstab`.

Build: `.github/workflows/build.yml` (GitHub Actions, ubuntu-24.04,
minimal-manifest-twrp `twrp-12.1`).

Target: `lunch twrp_fresh6bl-eng && mka recoveryimage`
Output: `recovery.img` (partition size 100663296 bytes).
