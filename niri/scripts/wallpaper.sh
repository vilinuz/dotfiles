#!/usr/bin/env bash
# Wallpaper manager for awww (swww successor).
#   wallpaper.sh            pick one with fuzzel
#   wallpaper.sh --random   random wallpaper
#   wallpaper.sh --restore  re-apply last wallpaper (used at startup)
#   wallpaper.sh <file>     set a specific file
set -euo pipefail

DIRS=("$HOME/Pictures/new-wallpapers" "$HOME/Pictures/wallpapers" "$HOME/Wallpaper" "/usr/share/backgrounds")
DEFAULT="$HOME/Pictures/new-wallpapers/wallhaven-3kvvw9.jpg"
STATE_DIR="$HOME/.cache/niri-rice"
LINK="$STATE_DIR/wallpaper" # also read by hyprlock
mkdir -p "$STATE_DIR"

list() {
    find "${DIRS[@]}" -maxdepth 3 -type f -not -path '*/.git/*' \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) 2>/dev/null | sort
}

apply() {
    local img="$1"
    pkill -x awww-daemon 2>/dev/null || true
    pkill -x swaybg 2>/dev/null || true
    swaybg -i "$img" -m fill >/dev/null 2>&1 &
    disown
    ln -sfn "$img" "$LINK"
}

case "${1:-}" in
--restore)
    if [[ -e "$LINK" ]]; then apply "$(readlink -f "$LINK")"; else apply "$DEFAULT"; fi
    ;;
--random)
    apply "$(list | shuf -n1)"
    ;;
"")
    choice=$(list | sed "s|^$HOME|~|" | fuzzel --dmenu --prompt "󰸉  " --placeholder "Wallpaper…" --width 60) || exit 0
    apply "${choice/#\~/$HOME}"
    ;;
*)
    apply "$(readlink -f "$1")"
    ;;
esac
