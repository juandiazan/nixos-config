#!/usr/bin/env bash

dir="$(dirname "$0")"

choice=$(
  printf '%b\n' \
    "Apps\0icon\x1fapplications-all" \
    "Projects\0icon\x1fnvim" \
    "Configs\0icon\x1fpreferences-system" \
    "Restart services\0icon\x1fsystem-restart" \
    "Power\0icon\x1fsystem-shutdown" |
    rofi -dmenu -show-icons -p "Main menu" -theme main-menu
)

case "$choice" in
Apps) exec bash "$dir/../rofi/launcher.sh" ;;
Projects) exec bash "$dir/projects-menu.sh" ;;
Configs) exec bash "$dir/config-menu.sh" ;;
"Restart services") exec bash "$dir/restart-services-menu.sh" ;;
Power) exec bash "$dir/shutdown-menu.sh" ;;
esac
