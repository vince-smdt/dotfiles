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

    mic_status="$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo "<span color='$red'>Mic: Muted</span>" || echo "<span color='$green'>Mic: Not Muted</span>")"
    datetime=$(date +'%Y-%m-%d %H:%M:%S')

    status="$mic_status | $datetime | $layout "

    echo "[{\"full_text\": \"$status\", \"markup\": \"pango\"}],"
    sleep 0.25
done
