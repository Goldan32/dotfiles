#!/usr/bin/env bash

set -euo pipefail

NOTIFIER="dunstify"
STEP="5%"
NOTIFY_ID=9999

notify() {
  "$NOTIFIER" -r "$NOTIFY_ID" -h "int:value:$1" "Brightness"
}

case "${1:-}" in
  up)   brightnessctl set "+$STEP" >/dev/null ;;
  down) brightnessctl set "$STEP-" >/dev/null ;;
  *)
    echo "Usage: ${0##*/} {up|down}" >&2
    exit 1
    ;;
esac

percent="$(brightnessctl -m | cut -d, -f4 | tr -d '%')"
notify "$percent"
