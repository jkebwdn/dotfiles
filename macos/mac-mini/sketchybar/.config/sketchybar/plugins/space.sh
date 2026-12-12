#!/bin/bash

BG_DIM=0xff1e2326
GREY1=0xff859289

if [ "$SELECTED" = "true" ]; then
    sketchybar --set "$NAME" background.drawing=on label.color=$BG_DIM
else
    sketchybar --set "$NAME" background.drawing=off label.color=$GREY1
fi
