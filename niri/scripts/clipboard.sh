#!/usr/bin/env bash
# Clipboard history (cliphist) via fuzzel.
cliphist list | fuzzel --dmenu --prompt "󰅍  " --placeholder "Clipboard…" --width 70 | cliphist decode | wl-copy
