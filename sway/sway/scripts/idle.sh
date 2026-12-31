#!/usr/bin/env bash
screen_off_if_locked_after() {
# Lock, turn the screen off and suspend when idle.

# All values are in seconds without any input
screen_off_after_lock=30

pc_lock_after=$((10 * 60))

laptop_lock_after=$((5 * 60))
laptop_lock_after_power_saver=$((2 * 60))
laptop_suspend_after=$((15 * 60)) # only on battery
laptop_suspend_after_power_saver=$((5 * 60)) # only on battery

# Conditions, checked when a timer fires
locked='pgrep -x swaylock >/dev/null'
power_saver='[ "$(powerprofilesctl get)" = power-saver ]'
on_battery='grep -q Discharging /sys/class/power_supply/BAT*/status'

timers=()

# Usage: lock_after <seconds> [condition]
lock_after() {
    timers+=(timeout "$1" "${2:-true} && swaylock -f")
    screen_off_if_locked_after $(($1 + screen_off_after_lock))
}

# Usage: screen_off_if_locked_after <seconds>
screen_off_if_locked_after() {
    timers+=(timeout "$1" "$locked && swaymsg 'output * power off'" resume "swaymsg 'output * power on'")
}

# Usage: suspend_after <seconds> [condition]
suspend_after() {
    timers+=(timeout "$1" "$on_battery && ${2:-true} && systemctl suspend")
}

screen_off_if_locked_after "$screen_off_after_lock" # when locked by hand

if compgen -G "/sys/class/power_supply/BAT*" >/dev/null; then
    lock_after "$laptop_lock_after"
    lock_after "$laptop_lock_after_power_saver" "$power_saver"
    suspend_after "$laptop_suspend_after"
    suspend_after "$laptop_suspend_after_power_saver" "$power_saver"
else
    lock_after "$pc_lock_after"
fi

pkill -x swayidle # replace the running one when sway reloads
exec swayidle -w "${timers[@]}" before-sleep 'swaylock -f'
