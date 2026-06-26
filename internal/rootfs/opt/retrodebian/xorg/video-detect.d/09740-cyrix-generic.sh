#!/bin/bash
# 09740-cyrix-generic.sh
# Cyrix / MediaGX / GXm generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "1078" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring Cyrix cyrix for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|cyrix|g' "$XORG_CONF" || exit 2
exit 0