#!/bin/sh

pkill -x swayidle
exec swayidle -w \
  timeout 600 'swaymsg "output * dpms off"' resume 'swaymsg "output * dpms on"' \
  timeout 800 'swaymsg exec "$lock"' \
  timeout 1000 'systemctl suspend' \
  before-sleep 'swaymsg exec "$lock"'
