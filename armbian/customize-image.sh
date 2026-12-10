#!/usr/bin/env bash
set -euo pipefail

[[ "$3" == oneplus-kebab ]] || exit 0
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends \
    network-manager bluez rfkill iw wireless-regdb pipewire wireplumber \
    alsa-utils alsa-ucm-conf mesa-utils vainfo iio-sensor-proxy qbootctl qrtr-tools

cp -a /tmp/overlay/. /
mkdir -p /lib/firmware/postmarketos
ln -sfn ../qcom/sm8250/OnePlus/adsp.mbn /lib/firmware/postmarketos/adsp.mbn
ln -sfn ../qcom/sm8250/OnePlus/cdsp.mbn /lib/firmware/postmarketos/cdsp.mbn
ln -sfn ../qcom/sm8250/OnePlus/kebab/venus.mbn /lib/firmware/postmarketos/venus.mbn
systemctl enable NetworkManager.service bluetooth.service qbootctl.service
dconf update
