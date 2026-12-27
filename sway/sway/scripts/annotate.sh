#!/usr/bin/env bash
set -euo pipefail

types=$(wl-paste --list-types 2>/dev/null || true)

if ! grep -q '^image/' <<<"$types"; then
    notify-send -a satty -c warning "Can't open satty" "No image in clipboard"
    exit 1
fi

if ! ~/.local/bin/satty --from-clipboard; then
    notify-send -a satty -c warning "Satty failed" "Couldn't open the clipboard image"
    exit 1
fi
