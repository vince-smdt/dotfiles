#!/usr/bin/env bash
# Switch to the next power profile
set -euo pipefail

# Not every machine supports performance, so only cycle through what is listed
mapfile -t profiles < <(powerprofilesctl list | sed -nE 's/^[* ] ([a-z-]+):$/\1/p' | tac)
current=$(powerprofilesctl get)

next=${profiles[0]}
for i in "${!profiles[@]}"; do
    if [[ ${profiles[i]} == "$current" ]]; then
        next=${profiles[(i + 1) % ${#profiles[@]}]}
    fi
done

powerprofilesctl set "$next"

case $next in
    power-saver) label="Power saver" ;;
    balanced) label="Balanced" ;;
    performance) label="Performance" ;;
    *) label=$next ;;
esac

notify-send -a osd \
    -h string:x-canonical-private-synchronous:power-profile \
    "Power mode: $label"
