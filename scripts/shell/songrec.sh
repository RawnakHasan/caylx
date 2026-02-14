#!/usr/bin/env bash

# Absolute path to fallback icon
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FALLBACK_ICON="$SCRIPT_DIR/../../assets/Notification Icons/music_note.svg"

# Get running audio monitor
MONITOR=$(pactl list sources short | awk '/RUNNING/ {print $2; exit}')

# Recognize song
SONG=$(songrec recognize -d "$MONITOR")

# Get album art from active player
ART_URL=$(playerctl metadata mpris:artUrl 2>/dev/null)

# Decide which icon to use
if [[ "$ART_URL" == file://* ]]; then
    ART_PATH="${ART_URL#file://}"
    if [[ -f "$ART_PATH" ]]; then
        ICON="$ART_PATH"
    else
        ICON="$FALLBACK_ICON"
    fi
else
    ICON="$FALLBACK_ICON"
fi

# Send notification
if [[ -n "$SONG" ]]; then
    notify-send \
        -a "Calyx" \
        -i "$ICON" \
        "Songrec" "$SONG"
fi

