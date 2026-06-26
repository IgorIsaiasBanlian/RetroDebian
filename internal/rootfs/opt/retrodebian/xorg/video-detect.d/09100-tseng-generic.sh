#!/bin/bash
# 09100-tseng-generic.sh
# Tseng Labs generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "100c" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring Tseng tseng for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|tseng|g' "$XORG_CONF" || exit 2
exit 0