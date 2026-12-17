#!/bin/bash
cd "$(dirname "$0")/src" && make clean && make && sudo make install || exit 1
echo
echo "Installation complete:"
echo
modinfo ax_usb_nic