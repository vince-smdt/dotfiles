#!/usr/bin/env bash
source ~/.config/sway/scripts/battery_threshold.sh

aqua="#83c092"
green="#a7c080"
red="#e67e80"

echo '{"version": 1}'
echo '['

# TODO: update not every x seconds but on callback/update from certain components?
while true; do
    layout=$(swaymsg -t get_inputs | jq -r 'first(.[] | select(.type == "keyboard") | .xkb_active_layout_name) // ""')
    case "$layout" in
        English*) layout="EN" ;;
        French*) layout="FR" ;;
    esac
    layout="<span color='$aqua'>$layout</span>"

    mic_status="Mic: $(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo "<span color='$red'>Muted</span>" || echo "<span color='$green'>Not Muted</span>") | "

    battery=""
    capacity=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n 1)
    if [[ -n $capacity ]]; then
        color=$green
        ((capacity <= low_battery)) && color=$red
        battery="Battery: <span color='$color'>$capacity%</span> | "
    fi

    # Prints: s "balanced". Much faster than powerprofilesctl
    power_mode=""
    profile=$(busctl get-property org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles \
        org.freedesktop.UPower.PowerProfiles ActiveProfile 2>/dev/null | cut -d '"' -f 2)
    case "$profile" in
        power-saver) profile="Power saver" ;;
        balanced) profile="Balanced" ;;
        performance) profile="Performance" ;;
    esac
    [[ -n $profile ]] && power_mode="Power: <span color='$aqua'>$profile</span> | "

    datetime="$(date +'%Y-%m-%d %H:%M:%S') | "

    status="$mic_status$battery$power_mode$datetime$layout "

    echo "[{\"full_text\": \"$status\", \"markup\": \"pango\"}],"
    sleep 0.25
done
