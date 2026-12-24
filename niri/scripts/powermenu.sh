#!/usr/bin/env bash
# Power menu via fuzzel.
choice=$(printf '%s\n' \
    "󰌾  Lock" \
    "󰤄  Suspend" \
    "󰍃  Log out" \
    "󰜉  Reboot" \
    "⏻  Shut down" \
    | fuzzel --dmenu --prompt "  " --placeholder "Power…" --lines 5 --width 22) || exit 0

case "$choice" in
    *Lock)      loginctl lock-session ;;
    *Suspend)   systemctl suspend ;;
    *"Log out")
        if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]]; then
            hyprctl dispatch 'hl.dsp.exit()' || hyprctl dispatch exit
        else
            niri msg action quit --skip-confirmation
        fi ;;
    *Reboot)    systemctl reboot ;;
    *"Shut down") systemctl poweroff ;;
esac
