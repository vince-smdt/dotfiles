#!/usr/bin/env bash
red="#e67e80"
green="#a7c080"

echo '{"version": 1}'
echo '['

while true; do
    mic_status=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && echo "<span color='$red'>Muted</span>" || echo "<span color='$green'>Not Muted</span>")
    datetime=$(date +'%Y-%m-%d %H:%M:%S')

    echo "[{\"full_text\": \"Mic: $mic_status | $datetime\", \"markup\": \"pango\"}],"
    sleep 0.25
done
