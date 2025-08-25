#!/usr/bin/env bash

# Theme
ROFI_THEME="$HOME/.config/rofi/applets/type-1/style-1.rasi"

# Current brightness
current=$(brightnessctl get)
max=$(brightnessctl max)
percent=$(( 100 * current / max ))

# Options (removed "Set to 0%")
options="🔆 Increase (+10%)\n🔅 Decrease (-10%)\n💡 Set to 50%\n🌞 Set to 100%\nCancel"

# Show menu
chosen=$(echo -e "$options" | rofi -dmenu -theme "$ROFI_THEME" -p "Brightness ($percent%)")

case "$chosen" in
    "🔆 Increase (+10%)")
        brightnessctl set +10%
        ;;
    "🔅 Decrease (-10%)")
        if [ "$percent" -le 10 ]; then
            notify-send "🔅 Brightness" "Already at minimum (10%)"
        else
            brightnessctl set 10%-
        fi
        ;;
    "💡 Set to 50%")
        brightnessctl set 50%
        ;;
    "🌞 Set to 100%")
        brightnessctl set 100%
        ;;
    "Cancel")
        exit 0
        ;;
esac
