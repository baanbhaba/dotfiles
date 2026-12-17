#!/usr/bin/env bash
# Lock screen cleanly with theme audio feedback before hibernating.

LOCK_SND="$HOME/.config/hypr/sounds/current/lock.wav"
[ -f "$LOCK_SND" ] || LOCK_SND="$HOME/.config/hypr/sounds/lock.wav"
[ ! -f "$HOME/.config/hypr/.sounds_muted" ] && paplay "$LOCK_SND" 2>/dev/null &

if ! pidof hyprlock >/dev/null; then
    hyprlock &
    sleep 0.5
fi

exec systemctl hibernate
