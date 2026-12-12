#!/bin/bash

VOLUME="$(osascript -e 'output volume of (get volume settings)')"
MUTED="$(osascript -e 'output muted of (get volume settings)')"

case "$VOLUME" in
    ''|*[!0-9]*) exit 0 ;;
esac

BLUE=0xff7fbbb3
GREY1=0xff859289

if [ "$MUTED" = "true" ] || [ "$VOLUME" -eq 0 ]; then
    ICON="󰝟"
    ICON_COLOR=$GREY1
elif [ "$VOLUME" -lt 33 ]; then
    ICON="󰕿"
    ICON_COLOR=$BLUE
elif [ "$VOLUME" -lt 66 ]; then
    ICON="󰖀"
    ICON_COLOR=$BLUE
else
    ICON="󰕾"
    ICON_COLOR=$BLUE
fi

sketchybar --set volume.icon \
    icon="$ICON" \
    icon.color=$ICON_COLOR

sketchybar --set volume.slider \
    slider.percentage="$VOLUME"
