#!/bin/bash
orphans=$(pacman -Qdtq)
if [[ -n "$orphans" ]]; then
    sudo pacman -Rns $orphans
else
    echo "No orphaned packages found."
fi
