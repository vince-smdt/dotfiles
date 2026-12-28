#!/usr/bin/env bash
set -euo pipefail

source=@DEFAULT_AUDIO_SOURCE@
sounds=~/.config/sway/sounds

wpctl set-mute "$source" toggle

sound=mic-unmute
[[ $(wpctl get-volume "$source") == *MUTED* ]] && sound=mic-mute

exec pw-play --volume 0.6 "$sounds/$sound.wav"
