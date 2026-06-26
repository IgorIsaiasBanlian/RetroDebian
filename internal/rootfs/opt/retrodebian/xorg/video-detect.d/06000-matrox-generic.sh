#!/bin/bash
# 6000-matrox-generic.sh
# match Matrox cards through Xorg mga driver

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "102b" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring Matrox mga for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i \
    -e "s|{DeviceDriver}|mga|g" \
    "$XORG_CONF" || exit 2

exit 0