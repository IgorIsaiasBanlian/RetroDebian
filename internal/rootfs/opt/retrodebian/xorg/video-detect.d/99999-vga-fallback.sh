#!/bin/bash
# 99999-vga-fallback.sh
# ultimate fallback

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

logger -t retrodebian-xorg-autoconfig "Configuring ultimate VGA fallback for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i \
    -e "s|{DeviceDriver}|vga|g" \
    "$XORG_CONF" || exit 2

exit 0