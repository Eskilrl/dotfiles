#!/usr/bin/env bash

# init wallpaper daemon
#swww-daemon & 
# setting wallpaper
#swww img ~/Wallpapers/mountain-sunset.jpg &

hyprpaper &

nm-applet --indicator &

# the bar
waybar & 

# terminal
#alacritty &

# dunst
dunst
