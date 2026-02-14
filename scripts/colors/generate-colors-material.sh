#!/bin/bash

SHELL_NAME="caylx-v2"

CONFIG_FILE="$HOME/.config/$SHELL_NAME/config.json"
SCRIPT_DIR="$HOME/.config/quickshell/$SHELL_NAME/scripts"
COLOR_SCRIPT_DIR="$HOME/.config/quickshell/$SHELL_NAME/scripts/colors"
WALLPAPER=$(cat ~/.local/state/$SHELL_NAME/wallpaper.txt)
SCHEMA_BASE_JSON="$COLOR_SCRIPT_DIR/terminal/schema-base.json"
MODE=$(jq -r '.mode' "$CONFIG_FILE")
SCHEME=$(jq -r '."color-scheme"' "$CONFIG_FILE")
HARMONY=$(jq -r '.harmony' "$CONFIG_FILE")
OUTPUT_FILE="$HOME/.local/state/$SHELL_NAME/material_colors.scss"

# Change to the script directory before running Python
cd "$COLOR_SCRIPT_DIR"

python convert_colors_material.py \
  --path "$WALLPAPER" \
  --mode "$MODE" \
  --scheme "$SCHEME" \
  --termscheme $SCHEMA_BASE_JSON \
  --harmony "$HARMONY" \
  --blend_bg_fg > $OUTPUT_FILE
