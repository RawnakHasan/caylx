#! /bin/env bash

SHELL_NAME="caylx-v2"
SHELL_SCRIPTS="$HOME/.config/quickshell/$SHELL_NAME/scripts"
SHELL_COLOR_SCRIPTS="$SHELL_SCRIPTS/colors"

$SHELL_COLOR_SCRIPTS/generate-colors-material.sh
$SHELL_COLOR_SCRIPTS/apply-term.sh
$SHELL_COLOR_SCRIPTS/kde_material_you.sh