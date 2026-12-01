#!/bin/sh

# Ensure Workspace 1 is active and set to horizontal split
swaymsg "workspace 1; layout splith"

# Launch Calcurse if missing
if ! pgrep -f "footclient --title Calcurse" > /dev/null; then
    swaymsg "workspace 1; exec footclient --title Calcurse calcurse"
    # Small sleep to let the first window "take up space"
    sleep 0.2
fi

# Launch Btop if missing
if ! pgrep -f "footclient --title Btop" > /dev/null; then
    swaymsg "workspace 1; exec footclient --title Btop btop"
fi
