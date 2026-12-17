#!/bin/bash
cd "$(dirname "$0")/src" && make clean && make && sudo make install || exit 1
# Keep the in-kernel ax88179_178a driver from claiming the dongles first.
sudo install --group=root --owner=root --mode=0644 ax_usb_nic_blacklist.conf /etc/modprobe.d/ || exit 1
echo
echo "Installation complete:"
echo
modinfo ax_usb_nic
