#!/bin/zsh
# 54 Zeichen pro Zeile

echo -n "\x1bP3\x1bH0\x1bW0" > /dev/usb/lp0
