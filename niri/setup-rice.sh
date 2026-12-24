#!/usr/bin/env bash
# One-shot installer for the niri-glass rice. Needs sudo.
set -euo pipefail

echo "==> Installing packages"
sudo pacman -S --needed \
    clang niri xwayland-satellite xdg-desktop-portal-gnome xdg-desktop-portal-gtk \
    waybar fuzzel swaync awww hyprlock hypridle \
    polkit-gnome grim slurp satty wl-clipboard cliphist \
    playerctl brightnessctl network-manager-applet blueman pavucontrol \
    papirus-icon-theme nwg-look ttf-jetbrains-mono-nerd ttf-nerd-fonts-symbols

echo "==> Installing niri-glass binary + session (from ~/src/niri, pinned rev 49fc611)"
# Low-RAM machine + LTO: limit parallel jobs so the build isn't OOM-killed.
(cd "$HOME/src/niri" && CARGO_BUILD_JOBS=2 cargo build --release)
cd "$HOME/src/Niri-glass"
./install.sh "$HOME/src/niri"   # build is already done, this just installs

echo "==> Validating ~/.config/niri/config.kdl"
niri-glass validate

echo "==> GTK dark mode + icons"
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
gsettings set org.gnome.desktop.interface font-name 'JetBrainsMono Nerd Font 10'

echo
echo "Done. Log out and pick 'Niri (Liquid Glass)' in your login manager."
echo "Validate config any time with:  niri-glass validate"
