#!/bin/sh
pkill -x swayidle 2>/dev/null

if [ "$(uname -s)" = "FreeBSD" ]; then
    CMD_OFF='swaymsg "output * dpms off"'
    CMD_ON='swaymsg "output * dpms on"'
else
    CMD_OFF='swaymsg "output * power off"'
    CMD_ON='swaymsg "output * power on"'
fi

swayidle -w \
    timeout 600 "$CMD_OFF" \
    resume "$CMD_ON; ~/.local/bin/refresh-waybar; ~/.local/bin/refresh-apps.sh" &
