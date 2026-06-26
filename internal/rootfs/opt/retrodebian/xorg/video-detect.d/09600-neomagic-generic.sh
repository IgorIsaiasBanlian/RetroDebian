#!/bin/bash
# 09600-neomagic-generic.sh
# NeoMagic generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "10c8" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring NeoMagic neomagic for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|neomagic|g' "$XORG_CONF" || exit 2
exit 0