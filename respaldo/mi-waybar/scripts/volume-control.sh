#!/usr/bin/env bash

# Ruta a tus archivos blindados e independientes
MI_WAYBAR_DIR="$HOME/.config/mi-waybar"
CONFIG_FILE="$MI_WAYBAR_DIR/config.jsonc"
STYLE_FILE="$MI_WAYBAR_DIR/style.css"

# Verificar que los archivos existan antes de hacer nada
if [[ ! -f "$CONFIG_FILE" || ! -f "$STYLE_FILE" ]]; then
    echo "Error: No se encontraron los archivos en $MI_WAYBAR_DIR"
    exit 1
fi

echo ":: Reiniciando Mi Waybar de forma segura..."

# Matar cualquier instancia previa de waybar
killall waybar || true
sleep 0.5

# Lanzar tu Waybar independiente en segundo plano sin dejar procesos colgados
nohup waybar --config "$CONFIG_FILE" --style "$STYLE_FILE" >/dev/null 2>&1 &

echo ":: ¡Waybar recargada con éxito!"