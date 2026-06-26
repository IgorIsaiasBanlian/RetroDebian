#!/bin/bash
# 09300-cirrus-generic.sh
# Cirrus Logic generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "1013" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring Cirrus cirrus for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|cirrus|g' "$XORG_CONF" || exit 2
exit 0