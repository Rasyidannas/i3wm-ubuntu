#!/usr/bin/env bash

# Theme (same style as your rofi applets)
ROFI_THEME="~/.config/rofi/applets/type-1/style-1.rasi"

# Get current volume and mute status
volume=$(pactl get-sink-volume @DEFAULT_SINK@ | awk '{print $5}' | head -n1)
mute=$(pactl get-sink-mute @DEFAULT_SINK@ | awk '{print $2}')

if [ "$mute" = "yes" ]; then
    status="🔇 Muted"
else
    status="🔊 $volume"
fi

# Rofi options menu
options=(
    "🔊 Increase (+5%)"
    "🔉 Decrease (-5%)"
    "🔇 Toggle Mute"
    "🔆 Set to 50%"
    "🔆 Set to 100%"
    "❌ Cancel"
)

# Show menu (styled like rofi applets)
chosen=$(printf '%s\n' "${options[@]}" | rofi -dmenu -theme "$ROFI_THEME" -p "Audio ($status)")

# Handle choice
case "$chosen" in
    "🔊 Increase (+5%)") pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
    "🔉 Decrease (-5%)") pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
    "🔇 Toggle Mute") pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
    "🔆 Set to 50%") pactl set-sink-volume @DEFAULT_SINK@ 50% ;;
    "🔆 Set to 100%") pactl set-sink-volume @DEFAULT_SINK@ 100% ;;
    *) exit 0 ;;
esac

