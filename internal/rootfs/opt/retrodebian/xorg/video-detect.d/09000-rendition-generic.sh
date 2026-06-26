#!/bin/bash
# 9000-rendition-generic.sh
# match Rendition cards

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "1163" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring Rendition rendition for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i \
    -e "s|{DeviceDriver}|rendition|g" \
    "$XORG_CONF" || exit 2

exit 0