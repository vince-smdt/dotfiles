#!/usr/bin/env bash
# Redraws the bar every second, and refreshes its components when one changes.
# To add a component: write a function that prints its text, call it in refresh,
# and add a listener if none of the existing ones cover it.
source ~/.config/sway/scripts/battery_threshold.sh

aqua="#83c092"
green="#a7c080"
red="#e67e80"
blue="#7fbbb3"
purple="#d699b6"
yellow="#dbbc7f"

mic() {
    if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; then
        echo "MIC: <span color='$red'>Muted</span> | "
    else
        echo "MIC: <span color='$green'>Not Muted</span> | "
    fi
}

# Wi-Fi reception in percent: -100 dBm is 0%, -50 dBm and above is 100%
wifi_signal() {
    local station
    station=$(busctl tree --list net.connman.iwd 2>/dev/null | grep -m 1 -E '^/net/connman/iwd/[0-9]+/[0-9]+$')
    [[ -n $station ]] || return
    busctl --json=short call net.connman.iwd "$station" net.connman.iwd.StationDiagnostic GetDiagnostics 2>/dev/null |
        jq -r '.data[0] | (.AverageRSSI // .RSSI // empty).data | [[(. + 100) * 2, 0] | max, 100] | min'
}

network() {
    local name signal color=$green
    # First connected interface, Ethernet before Wi-Fi. Wi-Fi names are escaped for the bar
    name=$(networkctl --json=short list 2>/dev/null | jq -r '
        [.Interfaces[] | select(.OperationalState == "routable" and .Kind == null)]
        | (map(select(.Type == "ether")) + map(select(.Type == "wlan")))[0] // empty
        | if .Type == "ether" then "Ethernet" else .SSID // "Wi-Fi" end
        | gsub("[\\\\[:cntrl:]]"; "") | @html')
    if [[ -z $name ]]; then
        name="Disconnected" color=$red
    elif [[ $name != Ethernet ]]; then
        signal=$(wifi_signal)
        name+=${signal:+ ($signal%)}
    fi
    echo "NET: <span color='$color'>$name</span> | "
}

battery() {
    local capacity state color=$green
    capacity=$(cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n 1)
    [[ -n $capacity ]] || return
    state=$(cat /sys/class/power_supply/BAT*/status 2>/dev/null | head -n 1)
    ((capacity < medium_battery)) && color=$yellow
    ((capacity <= low_battery)) && color=$red
    echo "BAT: <span color='$color'>$capacity%${state:+ ($state)}</span> | "
}

power() {
    local profile color=$aqua
    # Prints: s "power-saver". Much faster than powerprofilesctl
    profile=$(busctl get-property org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles \
        org.freedesktop.UPower.PowerProfiles ActiveProfile 2>/dev/null | cut -d '"' -f 2)
    [[ -n $profile ]] || return
    case "$profile" in
        power-saver) color=$blue ;;
        balanced) color=$purple ;;
        performance) color=$yellow ;;
    esac
    profile=${profile//-/ }
    echo "PWR: <span color='$color'>${profile^}</span> | "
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
    before_time="$(mic)$(network)$(battery)$(power)"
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
    busctl call org.freedesktop.UPower /org/freedesktop/UPower org.freedesktop.DBus.Peer Ping & # UPower only starts on demand, and sends no battery signals until then
    dbus-monitor --system \
        "type='signal',path_namespace='/org/freedesktop/UPower'" \
        "type='signal',path_namespace='/org/freedesktop/network1'" &                 # battery, power, network
    while sleep 10; do echo; done &                                                  # Wi-Fi signal, missed events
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
