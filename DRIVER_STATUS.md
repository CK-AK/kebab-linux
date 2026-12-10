# Driver and device validation

| Function | Recorded status |
| --- | --- |
| Normal B-slot boot | 2026-12-06 boot partition readback matched the installed boot image, and the device restarted into `6.18.65-kebab-display1` |
| Internal display | GDM active and DSI enabled at 1080 × 2400, with visible output confirmed on the phone |
| Touch | S3908 input device enumerated; archived event capture is empty |
| Wi-Fi | Interface enumerated and 23 access points found after reboot. User confirmed Wi-Fi operation. Throughput was not measured |
| External display | Temporary boot of separate DP test DTS produced EDID and external picture. Unplug/reconnect and internal display were observed |
| USB keyboard with DP | Pending dedicated device test |
| GPU acceleration, Bluetooth, audio, modem, camera, suspend | No acceptance results for this migrated revision |
| BinderFS | Later source configuration enabled BinderFS. Historical Image/DTB build completed. Device validation is pending |

For a fresh build, capture kernel release, boot ID, slot, internal display, touch events, Wi-Fi association and logs. Test the DP variant separately and record cable/adapter and hotplug results.
