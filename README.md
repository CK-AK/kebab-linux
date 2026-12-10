# kebab-linux

Armbian system integration for OnePlus 8T (kebab). This repository owns the board and userspace settings, rootfs, ABL packaging, firmware input handling and release/deployment procedures. [kebab-kernel](https://github.com/CK-AK/kebab-kernel) owns the kernel source, DTS, drivers and complete configurations.

[armbian/revisions.env](armbian/revisions.env) pins the Armbian build framework and the kernel. The build fetches both commits, applies the system integration overlay and builds the pinned kernel with Armbian's downstream patch stack disabled. Changes to the kernel start in kebab-kernel. Update the pin here after build and device validation.

- [BUILD.md](BUILD.md) covers rebuilding the manually deployed kernel and preparing a fresh Armbian image.
- [HARDWARE.md](HARDWARE.md) describes the device and boot layout.
- [DRIVER_STATUS.md](DRIVER_STATUS.md) records the observed test results.
- [FLASH.md](FLASH.md) covers test boot and deployment prerequisites.
- [RECOVERY.md](RECOVERY.md) covers the A/B fallback and backups.
