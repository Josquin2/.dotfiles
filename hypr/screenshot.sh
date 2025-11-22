#!/bin/sh
OUT=~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png
slurp | xargs -I{} grim -g {} "$OUT"

