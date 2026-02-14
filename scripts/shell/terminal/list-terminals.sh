#!/usr/bin/env bash

TERMINALS=(
  alacritty
  kitty
  foot
  footclient
  wezterm
  konsole
  gnome-terminal
  xfce4-terminal
  tilix
  xterm
  urxvt
  st
)

for term in "${TERMINALS[@]}"; do
  command -v "$term" >/dev/null 2>&1 && echo "$term"
done
