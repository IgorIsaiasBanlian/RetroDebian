#!/bin/bash
# 09700-apm-generic.sh
# Alliance ProMotion generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "1142" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring APM apm for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|apm|g' "$XORG_CONF" || exit 2
exit 0