# Recovery for an A/B installation

Keep verified boot and DTBO backups per phone, a copy of the Linux filesystem or a tested replacement, and known-good Android recovery media. Record the pre-test active slot and Linux filesystem UUID. The older workspace contains a zero-byte backup with a 2026-12-05 name, so verify every backup's size and hash before relying on it.

If a temporary boot falls back, re-enter the bootloader and inspect the selected slot. On the historical arrangement, use the verified LineageOS A slot to recover access. Preserve both partitions and retain pstore or serial logs where available. An unsuccessful boot may mark B unbootable. Treat any slot switch or partition restore as a separate operator action after checking the exact device and layout.

Restore only the verified matching backup for the affected partition. Verify the written boot bytes against the image hash, boot the expected slot and check the rootfs UUID. Keep the other slot available until each recovery check passes.
