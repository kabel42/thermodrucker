#!/bin/zsh
# 24 Zeichen pro Zeile

echo -n "\x1bP0\x1bH0\x1bW0" > /dev/usb/lp0
