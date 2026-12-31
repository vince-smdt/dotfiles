#!/usr/bin/env bash
# Usage: brightness.sh up <percent> | down <percent>
set -euo pipefail

usage() {
    echo "Usage: ${0##*/} up <percent> | down <percent>" >&2
    exit 1
}

action=${1:-}
step=${2:-}

[[ $step =~ ^[0-9]+$ ]] || usage

case $action in
    up) change="$step%+" ;;
    down) change="$step%-" ;;
    *) usage ;;
esac

state=$(brightnessctl -m -c backlight set "$change")
brightness_percent=$(cut -d, -f4 <<< "$state" | tr -d %)

notify-send -a osd \
    -h string:x-canonical-private-synchronous:brightness \
    -h "int:value:$brightness_percent" \
    "Brightness $brightness_percent%"
