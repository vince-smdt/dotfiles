#!/usr/bin/env bash
aqua="#83c092"
green="#a7c080"
red="#e67e80"

echo '{"version": 1}'
echo '['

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
        ((capacity <= 20)) && color=$red
        battery="Battery: <span color='$color'>$capacity%</span> | "
    fi

    datetime="$(date +'%Y-%m-%d %H:%M:%S') | "

    status="$mic_status$battery$datetime$layout "

    echo "[{\"full_text\": \"$status\", \"markup\": \"pango\"}],"
    sleep 0.25
done
