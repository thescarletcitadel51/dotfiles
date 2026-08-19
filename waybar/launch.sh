#!/bin/bash


pkill waybar

sleep 0.1

notify-send restarting waybar

waybar

if ! pgrep -f "timer-countdown.sh"; then
	/usr/local/bin/timer-countdown.sh &
fi
