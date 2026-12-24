#!/usr/bin/env bash
# Select a region, then annotate it in satty (copies to clipboard on save).
region=$(slurp -d -b 120a1f66 -c b58cffff -w 2) || exit 0
grim -g "$region" - | satty --filename - \
    --output-filename "$HOME/Pictures/Screenshots/satty-$(date +%F_%H-%M-%S).png" \
    --copy-command wl-copy \
    --early-exit
