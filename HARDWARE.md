# OnePlus 8T hardware

| Component | Board details |
| --- | --- |
| Device | OnePlus 8T, kernel board name `kebab` |
| SoC | Qualcomm SM8250 with Adreno 650 |
| Internal display | Samsung AMB655X, MIPI DSI with DSC, 1080 × 2400 |
| Touch | Synaptics TCM Oncell S3908 on I²C |
| Wireless | Qualcomm QCA6390 on PCIe with board PMU |
| USB-C display | DP Alt Mode candidate uses PM8150B TCPM, USB3/DP combo PHY and FSA4480 |
| Historical installation | Slot A ran LineageOS. Slot B booted Armbian via Qualcomm ABL with a separate Linux root filesystem. |

The production device tree is `qcom/sm8250-oneplus-kebab.dtb`. OnePlus 8 (instantnoodle) is reference hardware with its own device tree.
