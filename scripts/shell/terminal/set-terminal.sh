#!/usr/bin/env bash

APP_CONF="$HOME/.config/hypr/core/default-app.conf"
LIST_SCRIPT="$(dirname "$0")/list-terminals.sh"

mapfile -t TERMINALS < <("$LIST_SCRIPT")

if [ ${#TERMINALS[@]} -eq 0 ]; then
  echo "No terminal emulators found."
  exit 1
fi

TERMINAL=$(printf "%s\n" "${TERMINALS[@]}" | fuzzel --dmenu)
[ -z "$TERMINAL" ] && exit 0

# Backup
# cp "$APP_CONF" "$APP_CONF.bak"

# Update or append
if grep -q '^\$terminal=' "$APP_CONF"; then
  sed -i "s|^\$terminal=.*|\$terminal=$TERMINAL|" "$APP_CONF"
else
  echo "\$terminal=$TERMINAL" >> "$APP_CONF"
fi

echo "✔ Default terminal set to $TERMINAL"

