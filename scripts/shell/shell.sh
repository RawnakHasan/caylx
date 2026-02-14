#!/usr/bin/env bash

# Configuration
SHELL_OPTIONS="$HOME/.config/hypr/shell-options.txt"
SHELL_CONF="$HOME/.config/hypr/core/default-shell.conf"

# Check if shell options file exists
if [ ! -f "$SHELL_OPTIONS" ]; then
  echo "Error: Shell options file not found at $SHELL_OPTIONS"
  exit 1
fi

# Read shell options
mapfile -t SHELLS < "$SHELL_OPTIONS"

# Remove empty lines and trim whitespace
SHELLS=("${SHELLS[@]//[[:space:]]/}")
SHELLS=("${SHELLS[@]##*( )}")
SHELLS=("${SHELLS[@]%%*( )}")

# Filter out empty entries
FILTERED_SHELLS=()
for shell in "${SHELLS[@]}"; do
  [ -n "$shell" ] && FILTERED_SHELLS+=("$shell")
done

if [ ${#FILTERED_SHELLS[@]} -eq 0 ]; then
  echo "No shell options found in $SHELL_OPTIONS"
  exit 1
fi

# Display menu and get selection
SELECTED_SHELL=$(printf "%s\n" "${FILTERED_SHELLS[@]}" | fuzzel --dmenu)

# Exit if no selection
[ -z "$SELECTED_SHELL" ] && exit 0

# Backup existing config
[ -f "$SHELL_CONF" ] && cp "$SHELL_CONF" "$SHELL_CONF.bak"

# Update or create config
if [ -f "$SHELL_CONF" ] && grep -q '^\$shell=' "$SHELL_CONF"; then
  sed -i "s|^\$shell=.*|\$shell=$SELECTED_SHELL|" "$SHELL_CONF"
else
  echo "\$shell=$SELECTED_SHELL" >> "$SHELL_CONF"
fi

killall qs
qs -c $SELECTED_SHELL
echo "✔ Default shell set to $SELECTED_SHELL"
