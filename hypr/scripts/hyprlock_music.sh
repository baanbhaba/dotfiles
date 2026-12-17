#!/usr/bin/env bash
set -euo pipefail

mode="${1:-title}"
status="$(playerctl -p musicplayer status 2>/dev/null || true)"

if [ "$status" != "Playing" ] && [ "$status" != "Paused" ]; then
  exit 0
fi

escape_pango() {
  local s="$1"
  s="${s//&/&amp;}"
  s="${s//</&lt;}"
  s="${s//>/&gt;}"
  printf '%s' "$s"
}

trunc() {
  local s="$1"
  local max="$2"
  if [ "${#s}" -gt "$max" ]; then
    printf '%s…' "${s:0:$((max - 1))}"
  else
    printf '%s' "$s"
  fi
}

if [ "$mode" = "title" ]; then
  title="$(playerctl -p musicplayer metadata xesam:title 2>/dev/null || true)"
  [ -z "$title" ] && exit 0
  if [ "$status" = "Playing" ]; then
    icon="▶"
  else
    icon="❚❚"
  fi
  escape_pango "$icon  $(trunc "$title" 54)"
else
  artist="$(playerctl -p musicplayer metadata xesam:artist 2>/dev/null || true)"
  album="$(playerctl -p musicplayer metadata xesam:album 2>/dev/null || true)"
  out=""
  if [ -n "$artist" ] && [ -n "$album" ]; then
    out="$artist · $album"
  elif [ -n "$artist" ]; then
    out="$artist"
  elif [ -n "$album" ]; then
    out="$album"
  fi
  [ -z "$out" ] && exit 0
  escape_pango "$(trunc "$out" 62)"
fi
