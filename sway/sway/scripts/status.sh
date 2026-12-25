#!/usr/bin/env bash
red="#e67e80"
green="#a7c080"

echo '{"version": 1}'
echo '['

while true; do
    layout=$(swaymsg -t get_inputs | jq -r 'first(.[] | select(.type == "keyboard") | .xkb_active_layout_name) // ""')
    case "$layout" in
        English*) layout="EN" ;;
        French*) layout="FR" ;;
    esac
    mic_status=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo "<span color='$red'>Muted</span>" || echo "<span color='$green'>Not Muted</span>")
    datetime=$(date +'%Y-%m-%d %H:%M:%S')

    status="$layout | Mic: $mic_status | $datetime"

    echo "[{\"full_text\": \"$status\", \"markup\": \"pango\"}],"
    sleep 0.25
done
