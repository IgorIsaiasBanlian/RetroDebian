#!/bin/bash
# 8000-via-generic.sh
# match VIA integrated graphics through Xorg via driver

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "1106" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring VIA via for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i \
    -e "s|{DeviceDriver}|via|g" \
    "$XORG_CONF" || exit 2

exit 0