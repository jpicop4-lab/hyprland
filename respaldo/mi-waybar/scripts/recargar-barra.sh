#!/usr/bin/env sh
# Matar el proceso real de forma directa
killall waybar-original || true
pkill -f waybar || true

# Darle un milisegundo de respiro y arrancar tu barra limpia
sleep 0.2
nohup /usr/bin/waybar >/dev/null 2>&1 &