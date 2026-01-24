#!/bin/bash

killall -9 picom nm-applet volumeicon xss-lock 2 >/dev/null

sleep 1

feh --bg-fill "$HOME/Pictures/Wallpaper/background.jpg" &

picom --config "$HOME/.config/picom/picom.conf" -b &

xss-lock -- betterlockscreen -l &
nm-applet &  
volumeicon &
dunst &
flameshot &
/usr/lib/xdg-desktop-portal-gtk &

(sleep 5; while true; do
    "$HOME/.config/qtile/battery_check.sh"
    sleep 60
done) &
