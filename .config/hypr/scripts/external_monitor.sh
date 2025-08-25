#!/usr/bin/env bash


# Check if HDMI-A-1 is connected
if hyprctl monitors | grep -q "HDMI-A-1"; then
    # External monitor connected → enable it and disable laptop display
    hyprctl keyword monitor "HDMI-A-1,3440x1440@60,0x0,1"
    hyprctl keyword monitor "eDP-1,disable"
else
    # External monitor disconnected → re-enable laptop display
    hyprctl keyword monitor "eDP-1,3072x1920@60,0x0,2"
fi

