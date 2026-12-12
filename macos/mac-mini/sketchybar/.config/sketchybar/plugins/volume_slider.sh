#!/bin/bash

case "$PERCENTAGE" in
    ''|*[!0-9]*) exit 0 ;;
esac

if [ "$PERCENTAGE" -gt 100 ]; then
    exit 0
fi

osascript -e "set volume output volume $PERCENTAGE"
if [ "$PERCENTAGE" -gt 0 ]; then
    osascript -e 'set volume output muted false'
fi

sketchybar --set volume.slider slider.percentage="$PERCENTAGE"
