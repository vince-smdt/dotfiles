#!/usr/bin/env bash
# Switch to power saver when the battery gets low, and back once plugged in.
# Does nothing if there's no battery.
set -uo pipefail

source ~/.config/sway/scripts/battery_threshold.sh

battery=$(compgen -G "/sys/class/power_supply/BAT*" | head -n 1)
[[ -n $battery ]] || exit 0

# Usage: notify <title> <profile>
notify() {
    local label=${2//-/ }
    notify-send -a low-battery -c warning "$1" "Power mode: ${label^}"
}

handled=false # only switch once per discharge, so the mode can still be changed by hand
previous=""

# Stop when sway exits
while swaymsg -t get_version &>/dev/null; do
    capacity=$(cat "$battery/capacity" 2>/dev/null)
    state=$(cat "$battery/status" 2>/dev/null)

    if [[ $state == Discharging ]]; then
        if [[ $handled == false && -n $capacity ]] && ((capacity <= low_battery)); then
            handled=true
            current=$(powerprofilesctl get)
            if [[ $current != power-saver ]]; then
                powerprofilesctl set power-saver && previous=$current
            fi
            notify "Battery low: $capacity%" "$(powerprofilesctl get)"
        fi
    elif [[ -n $state ]]; then
        # Restore the old mode, unless it was changed by hand in the meantime
        if [[ -n $previous && $(powerprofilesctl get) == power-saver ]]; then
            powerprofilesctl set "$previous"
            notify "Charger connected" "$previous"
        fi
        handled=false
        previous=""
    fi

    sleep 30
done
