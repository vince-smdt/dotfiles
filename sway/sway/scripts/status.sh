#!/usr/bin/env bash
# Redraws the bar every second, and refreshes its components when one changes.
# To add a component: write a function that prints its text, call it in refresh,
# and add a listener if none of the existing ones cover it.
source ~/.config/sway/scripts/battery_threshold.sh

aqua="#83c092"
green="#a7c080"
red="#e67e80"

mic() {
    if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; then
        echo "Mic: <span color='$red'>Muted</span> | "
    else
        echo "Mic: <span color='$green'>Not Muted</span> | "
    fi
}

battery() {
    local capacity color=$green
    capacity=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n 1)
    [[ -n $capacity ]] || return
    ((capacity <= low_battery)) && color=$red
    echo "Battery: <span color='$color'>$capacity%</span> | "
}

power() {
    local profile
    # Prints: s "power-saver". Much faster than powerprofilesctl
    profile=$(busctl get-property org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles \
        org.freedesktop.UPower.PowerProfiles ActiveProfile 2>/dev/null | cut -d '"' -f 2)
    [[ -n $profile ]] || return
    profile=${profile//-/ }
    echo "Power: <span color='$aqua'>${profile^}</span> | "
}

layout() {
    local layout
    layout=$(swaymsg -t get_inputs | jq -r 'first(.[] | select(.type == "keyboard") | .xkb_active_layout_name) // ""')
    case "$layout" in
        English*) layout="EN" ;;
        French*) layout="FR" ;;
    esac
    echo "<span color='$aqua'>$layout</span> "
}

refresh() {
    before_time="$(mic)$(battery)$(power)"
    after_time="$(layout)"
}

print_bar() {
    local time
    printf -v time '%(%Y-%m-%d %H:%M:%S)T | ' -1
    echo "[{\"full_text\": \"$before_time$time$after_time\", \"markup\": \"pango\"}],"
}

# Prints something whenever a component may have changed
listen() {
    trap 'kill $(jobs -p) 2>/dev/null; exit' TERM
    swaymsg -m -t subscribe '["input"]' &                                            # layout
    pactl subscribe | grep --line-buffered -E "on (source|server) " &                # mic
    dbus-monitor --system "type='signal',path_namespace='/org/freedesktop/UPower'" & # battery, power
    while sleep 30; do echo; done &                                                  # in case an event is missed
    wait
}

exec {events_fd}< <(listen 2>/dev/null)
trap 'kill $! 2>/dev/null' EXIT

echo '{"version": 1}'
echo '['

while true; do
    refresh
    print_bar

    # Redraw at the start of each second until something changes
    while
        printf -v timeout '0.%06d' $((999999 - 10#${EPOCHREALTIME#*[.,]}))
        ! read -r -t "$timeout" -u "$events_fd"
    do
        print_bar
    done

    # Changes often come in bursts, group them into one refresh
    read -r -d '' -t 0.05 -u "$events_fd"
done
