#!/bin/bash

BAT_DIR="/sys/class/power_supply/BAT0"
[ -d "$BAT_DIR" ] || exit 0

while true; do
    bat_status=$(cat "$BAT_DIR/status" 2>/dev/null)
    bat_level=$(cat "$BAT_DIR/capacity" 2>/dev/null)

    if [ "$bat_status" = "Discharging" ] && [ -n "$bat_level" ]; then
        if [ "$bat_level" -le 5 ]; then
            notify-send -u critical "BATTERY CRITICAL ($bat_level%)" "Hibernating in 15 seconds to prevent data loss. Plug in charger to cancel."
            sleep 15
            if [ "$(cat "$BAT_DIR/status" 2>/dev/null)" = "Discharging" ]; then
                "$HOME/.local/bin/hibernate-lock.sh"
            fi
        elif [ "$bat_level" -le 10 ]; then
            notify-send -u critical "BATTERY CRITICAL: $bat_level%" "Connect charger immediately."
        elif [ "$bat_level" -le 20 ]; then
            notify-send -u critical "BATTERY LOW: $bat_level%" "Plug in your charger."
        fi
    fi
    sleep 60
done
