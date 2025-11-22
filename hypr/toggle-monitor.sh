#!/bin/bash

config_file="$HOME/.config/hypr/hyprland.conf"

connected_monitors=$(hyprctl monitors | grep 'Monitor' | wc -l)
echo "Number of connected monitors: $connected_monitors"

if [ "$connected_monitors" -gt 1 ]; then
    # if more than 1 disable one
    sed -i 's/monitor=eDP-1,1920x1200@60,0x0,1.33/monitor=eDP-1,disable/' "$config_file"
else
    # else enable it
    sed -i 's/monitor=eDP-1,disable/monitor=eDP-1,1920x1200@60,0x0,1.33/' "$config_file"
fi

