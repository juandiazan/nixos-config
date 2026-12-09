#!/usr/bin/env bash

repo="$HOME/nixos-config"

option=$(printf " nixos-config\n hyprland\nwaybar\nrofi\n󰄛 kitty\n zsh\n starship\n swaync\n󰇚 fastfetch" |
  rofi -dmenu -p "Edit Config")

[ -z "$option" ] && exit 0

case "$option" in
" nixos-config") target="$repo" ;;
" hyprland") target="$repo/modules/features/de/hyprland" ;;
"waybar") target="$repo/modules/features/de/waybar" ;;
"rofi") target="$repo/modules/features/de/rofi.nix" ;;
"󰄛 kitty") target="$repo/modules/features/programs/kitty.nix" ;;
" zsh") target="$repo/modules/features/shell/zsh.nix" ;;
" starship") target="$repo/modules/features/shell/starship.nix" ;;
" swaync") target="$repo/modules/features/de/swaync" ;;
"󰇚 fastfetch") target="$repo/modules/features/programs/fastfetch" ;;
*) exit 0 ;;
esac

if [ -d "$target" ]; then
  workdir="$target"
  nvim_cmd="nvim ."
else
  workdir="$(dirname "$target")"
  nvim_cmd="nvim \"$target\""
fi

if command -v tmux >/dev/null 2>&1; then
  exec kitty -e tmux new-session -As "$option" -c "$workdir" "$nvim_cmd"
else
  exec kitty -d "$workdir" -e nvim "$target"
fi
