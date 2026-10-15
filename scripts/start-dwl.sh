#!/bin/sh
WALLPAPER="$HOME/.dotfiles/wallpapers/trees.png"

if [ ! -f "$WALLPAPER" ]; then
    echo "Wallpaper not found: $WALLPAPER" >&2
    exit 1
fi

brightnessctl set 25%

waybar &
swaybg -i "$WALLPAPER" -m fill &
gammastep &
mako &
swayidle \
    timeout 180 'hyprlock' \
    timeout 185 'wlopm --off \*' \
    resume 'wlopm --on \*' \
    before-sleep 'hyprlock' &

swhks &
pkexec swhkd -c "$HOME/.config/swhkd/swhkdrc" 

wait
