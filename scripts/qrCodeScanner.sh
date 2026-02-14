#!/usr/bin/env bash
# Select screen region, save to temp file
FILE="$(mktemp /tmp/qrscan-XXXX.png)"
grim -g "$(slurp)" "$FILE"
# Decode QR from image
TEXT=$(ZXingReader "$FILE" | sed -n 's/^Text:[[:space:]]*"\(.*\)"/\1/p')
# Copy to clipboard (wl-clipboard)
echo -n "$TEXT" | wl-copy
# Print to CLI instead of sending notification
echo $TEXT
rm "$FILE"
