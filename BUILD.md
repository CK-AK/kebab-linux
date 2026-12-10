# Build Armbian and recreate the stable boot image

An x86-64 Debian/Ubuntu host needs Git, network access, Armbian's supported build environment with sudo and loop devices for rootfs assembly, and space for source, packages and images. Use a dedicated build host. The original stable system was assembled in two steps. It used the Armbian 26.11.3 Resolute GNOME rootfs built with 6.18.65, followed by a manual kernel update to the B slot on 2026-12-06.

## Rebuild the manually deployed ABI

Use the commit in `armbian/revisions.env` and follow kebab-kernel's BUILD.md with `configs/kebab-deployed.config`. Install the matching modules in an offline copy of the ARM64 rootfs. Place Image and the production DTB where the rootfs's initramfs hooks expect them, then run `depmod` and `mkinitramfs` via an ARM64 environment or emulated chroot for `6.18.65-kebab-display1`. Include the same ABL, USB gadget, display and firmware hooks as the target rootfs. Generate an initramfs from your own rootfs and review its contents before distributing a boot image.

```bash
bin/pack-boot Image sm8250-oneplus-kebab.dtb initrd.img ROOTFS_UUID boot_b-kebab.img
```

Use the ext4 filesystem UUID of the intended rootfs. `bin/pack-boot` uses mkbootimg to bundle gzip-compressed Image, appended DTB and supplied initramfs as an ABL Android boot image. The historical boot image SHA-256 is `578cf0800c6005e4d33aec480c5345a3715e0393e121f1ad4c5d65c6da93900c`. A newly generated initramfs and toolchain may yield a different hash.

## Build a fresh Armbian image

Supply authorized OnePlus firmware files `a650_zap.mbn`, `adsp.mbn`, `cdsp.mbn` and `venus.mbn` in a local directory. Armbian installs additional redistributable firmware through its configured packages. The build runs with independent output and stages only the four explicit local inputs.

```bash
KEBAB_FIRMWARE_DIR=/path/to/authorized-firmware bin/build-image
```

Set `KEBAB_WORK_DIR` to place the build on a separate filesystem. On a build host where sudo drops required proxy variables, launch the script with those variables explicitly supplied to the privileged environment. The defaults are Resolute GNOME and the deployed kernel configuration. Set `KEBAB_CONFIG=current` for BinderFS or `KEBAB_RELEASE=noble` for the historical local GNOME profile. Armbian applies its standard config hooks and package ABI naming. Use the standalone procedure above for the exact manually deployed config and release string. A fresh build is a new system image and requires its own acceptance test.

Armbian's ABL extension emits the matching `*.rootfs.img`, `*.boot_sm8250-oneplus-kebab.img` and recovery variant under the build output directory, optionally compressed. The standard kebab boot format appends the production DTB. The Android DTBO partition is a separate input managed per device; retain its verified original backup and hash for recovery.

## Package a device-specific DTBO

The standard Armbian build leaves the Android DTBO partition alone. For a separate DTBO build, inspect the verified donor table with `mkdtimg dump`. Build the matching kebab overlay sources with `dtc -@ -a 4` where applicable. Use an AOSP cfg file to preserve entry order, page size, IDs, revisions and custom values from the verified table. Run `mkdtimg cfg_create NEW_DTBO_IMG KEBAB_DTBO_CFG`, then compare its dump and hash against the release manifest. Keep an independently verified backup and follow the device's existing signing requirements. See the [AOSP DTBO format and tooling](https://source.android.com/docs/core/architecture/dto/partitions).

## Provenance and release

The build framework baseline is Armbian `ddb935698ca1958c7f9c28ce8c19849a7a36366a`. The workspace diff updated the board, family kernel pin, APT diagnostics and HTTPS repository URLs, and carried historical 6.12 AMB655X and 6.18 kebab DTS patches. The system changes are in `armbian/kebab.patch` and retain the [Armbian license](armbian/COPYING). The kernel changes are maintained in kebab-kernel's merged tree. The public rootfs overlay retains the desktop, device permissions and Wi-Fi power settings. The old workstation profile also contained device-specific account/SSH settings, a network profile and mail notification scripts, dual-boot desktop helpers and an optional VNC unit that are local deployment inputs.

For a release, record both Git commits, package checksums, toolchain and the hardware results in DRIVER_STATUS.md. Pair each boot with its rootfs and matching modules. Review firmware redistribution rights and the initramfs/rootfs contents before uploading artifacts.

Run `bin/build-image --config-only` to resolve the same Armbian build settings without supplying firmware or building the rootfs. The CI job checks the resolved kernel pin and that the downstream patch directory is empty.
