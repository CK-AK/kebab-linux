# Test boot and deployment

This procedure targets the historical OnePlus 8T layout with Armbian in slot B and LineageOS in slot A. Use an unlocked test device and verify the model, serial and its current partition layout. Check the intended rootfs filesystem UUID and match Image, DTB, initramfs and modules to one release.

1. Record `fastboot devices`, `fastboot -s SERIAL getvar product` and `fastboot -s SERIAL getvar current-slot`. Use the verified serial for every command.
2. Use a trusted recovery environment to read and save both boot images and the relevant DTBO partitions. Save partition sizes, names and hashes. Keep Android and personal data backups available before testing.
3. With the correct rootfs present, use `fastboot -s SERIAL boot boot_b-kebab.img` for a temporary boot. Confirm new boot ID, kernel version, rootfs UUID, display, touch and Wi-Fi. See RECOVERY.md if the bootloader falls back to slot A.
4. Permanent deployment is a separate operator action. Confirm the selected serial, partition label and image size and hash before writing the verified B-slot boot. Read back the written byte count and verify the hash. A new rootfs deployment additionally requires confirming the dedicated Linux partition and available space. Preserve the Android slot and existing DTBO unless the device installation plan explicitly requires changing them.
