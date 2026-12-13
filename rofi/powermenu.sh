#!/bin/bash

choice=$(printf "  Logout\n  Shutdown\n  Reboot\n  Suspend" | rofi -dmenu -i -p "Session")

case "$choice" in
    *Logout)   command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()' ;;
    *Shutdown) systemctl poweroff ;;
    *Reboot)   systemctl reboot ;;
    *Suspend)  systemctl suspend ;;
esac
