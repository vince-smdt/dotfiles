#!/usr/bin/env bash
# Usage: volume.sh up <percent> | down <percent> | mute
set -euo pipefail

sink=@DEFAULT_AUDIO_SINK@

usage() {
    echo "Usage: ${0##*/} up <percent> | down <percent> | mute" >&2
    exit 1
}

action=${1:-}
step=${2:-}

case $action in
    up | down) [[ $step =~ ^[0-9]+$ ]] || usage ;;
esac

case $action in
    up) wpctl set-volume -l 1.0 "$sink" "$step%+" ;;
    down) wpctl set-volume "$sink" "$step%-" ;;
    mute) wpctl set-mute "$sink" toggle ;;
    *) usage ;;
esac

sink_state=$(wpctl get-volume "$sink")
volume_percent=$(awk '{ printf "%.0f", $2 * 100 }' <<< "$sink_state")

label="Volume $volume_percent%"
[[ $sink_state == *MUTED* ]] && label="Volume muted"

notify-send -a volume \
    -h string:x-canonical-private-synchronous:volume \
    -h "int:value:$volume_percent" \
    "$label"
