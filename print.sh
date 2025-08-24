#!/bin/zsh
iconv -f UTF-8 -t CP850 $1 > /dev/usb/lp0
