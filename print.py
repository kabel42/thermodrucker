#!/bin/python
import sys

with open(sys.argv[1]) as doc:
    with open("/dev/usb/lp0", "wb") as dev:
        for line in doc.readlines():
            if line.startswith("#"):
                dev.write(b"\x1bP0")
                line = line[1:].lstrip(" ")
            else:
                dev.write(b"\x1bP3")
            dev.write(line.encode("CP850"))
    dev.write(b"\n")
