#!/bin/bash
# 09710-ark-generic.sh
# ARK Logic generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "edd8" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring ARK ark for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|ark|g' "$XORG_CONF" || exit 2
exit 0