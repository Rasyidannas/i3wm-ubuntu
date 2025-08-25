#!/usr/bin/env bash

# Rofi theme (change to your style)
ROFI_THEME="$HOME/.config/rofi/powermenu/type-3/style-1.rasi"

# Power options
options="\n\n\n\n\nCancel"

# Show menu
chosen=$(echo -e "$options" | rofi -dmenu -theme "$ROFI_THEME" -p "Power Menu:")

case "$chosen" in
    "") systemctl poweroff ;;
    "") systemctl reboot ;;
    "") "$HOME/.config/scripts/lock" && systemctl suspend ;;
    "") "$HOME/.config/scripts/lock" ;;   # change if you use another locker
    "") i3-msg exit ;;
    "Cancel") exit 0 ;;
esac
