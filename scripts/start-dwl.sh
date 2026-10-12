#!/bin/sh
WALLPAPER="$HOME/dotfiles/wallpapers/trees.png"

if [ ! -f "$WALLPAPER" ]; then
    echo "Wallpaper not found: $WALLPAPER" >&2
    exit 1
fi

waybar &
swaybg -i "$WALLPAPER" -m fill &
gammastep &
mako &

swhks &
pkexec swhkd -c "$HOME/.config/swhkd/swhkdrc" 

wait
