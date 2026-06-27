#!/usr/bin/env bash

# Ruta unificada a tu nuevo tema independiente
CURRENT_THEME_FILE="$HOME/.config/mi-waybar/theme.css"

if [[ -f "$CURRENT_THEME_FILE" ]]; then
    # Hard-coded con el nombre de tu personalización real
    formatted_theme_name="Catppuccin Macchiato Mod"
else
    formatted_theme_name="Default"
fi

tooltip="Theme: $formatted_theme_name"
tooltip+="\nStyle: Classic"

# Tooltip output para Waybar
echo "{\"tooltip\": \"$tooltip\"}"