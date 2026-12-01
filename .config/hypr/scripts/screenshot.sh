#!/usr/bin/env bash

set -euo pipefail

dir="$HOME/.screenshots"
mkdir -p "$dir"
file="$dir/$(date +'%Y-%m-%d_%H-%M-%S').png"

case "${1:-}" in
  screen)
    geometry=""
    ;;
  region)
    geometry="$(slurp)" || exit 0
    ;;
  window)
    geometry="$(hyprctl activewindow -j | jq -r 'select(.size != null) | "\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')"
    [ -n "$geometry" ] || exit 0
    ;;
  *)
    echo "Usage: ${0##*/} {screen|region|window}" >&2
    exit 1
    ;;
esac

if [ -n "$geometry" ]; then
  grim -g "$geometry" - | tee "$file" | wl-copy
else
  grim - | tee "$file" | wl-copy
fi
