#!/bin/sh
# Kill any existing swayidle instances
pkill swayidle

# Start swayidle
swayidle -w \
    timeout 600 'swaymsg "output * power off"' \
    resume 'swaymsg "output * power on"; pkill swaync; swaync & sleep 1; ~/.local/bin/refresh-apps.sh' \
    after-resume '~/.local/bin/refresh-waybar'
