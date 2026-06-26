#!/bin/bash
# 09800-vmware-generic.sh
# VMware SVGA generic

XORG_CONF="$1"

[ -n "$XORG_CONF" ] || exit 2
[ -f "$XORG_CONF" ] || exit 2

[ "$PCI_VENDOR_ID" = "15ad" ] || exit 1

logger -t retrodebian-xorg-autoconfig "Configuring VMware vmware for $PCI_DEVICE_NAME [$PCI_DEVICE_ID]"

sed -i -e 's|{DeviceDriver}|vmware|g' "$XORG_CONF" || exit 2
exit 0