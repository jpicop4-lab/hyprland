#!/usr/bin/env sh

# Rutas de directorios universales (Compatibles con tu usuario emilio)
wallpaper_dir="$HOME/Pictures/main"
cache_img="$HOME/.cache/current_wallpaper.png"
rofi_img="$HOME/.config/rofi/images/rofi_wallpaper.png"

# Lista de las imágenes en el directorio
wallpapers=($(find "$wallpaper_dir" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" -o -name "*.webp" \)))

# Total de imágenes
total_wallpapers=${#wallpapers[@]}

# Verificar si el directorio existe o está vacío
if [ "$total_wallpapers" -eq 0 ]; then
    echo "Error: No se encontraron imágenes en $wallpaper_dir"
    exit 1
fi

# Recorrer las imágenes si hay más de una
if [ "$total_wallpapers" -gt 1 ]; then
    last_wallpaper_file="$HOME/.cache/last_wallpaper_index"
    if [ -f "$last_wallpaper_file" ]; then
        last_wallpaper=$(cat "$last_wallpaper_file")
    else
        last_wallpaper=-1
    fi

    next_wallpaper=$(( (last_wallpaper + 1) % total_wallpapers ))
    echo "$next_wallpaper" > "$last_wallpaper_file"
else
    next_wallpaper=0
fi

# Seleccionar la siguiente imagen
wallpaper="${wallpapers[$next_wallpaper]}"

# Aplicar la imagen de fondo usando el motor nativo de HyDE (awww)
echo ":: Aplicando wallpaper con awww :: $wallpaper"
awww "$wallpaper" &

# Crear directorios si no existen para evitar fallos de copia
mkdir -p "$(dirname "$cache_img")"
mkdir -p "$(dirname "$rofi_img")"

# Guardar la imagen seleccionada en caché para tus menús
cp "$wallpaper" "$cache_img"
cp "$wallpaper" "$rofi_img"