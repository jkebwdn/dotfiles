#!/bin/bash

AQUA=0xff83c092
GREY1=0xff859289

INTERFACE="$(networksetup -listallhardwareports 2>/dev/null | awk '
    /^Hardware Port: Wi-Fi$/ { wifi = 1; next }
    wifi && /^Device: / { print $2; exit }
')"

if [ -n "$INTERFACE" ] && ifconfig "$INTERFACE" 2>/dev/null | grep -q 'status: active'; then
    sketchybar --set wifi.icon icon="󰖩" icon.color=$AQUA
else
    sketchybar --set wifi.icon icon="󰖪" icon.color=$GREY1
fi
