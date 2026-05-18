#!/usr/bin/env bash

# Use 'command -v' to find wal wherever it is installed
WAL_BIN=$(command -v wal)

if [[ -z "$1" ]]; then
    echo "Usage: wal-set.sh /path/to/image.jpg"
    exit 1
fi

# 1. Run pywal
if $WAL_BIN --cols16 lighten -e -i "$1"; then
    # 2. Create permanent backup directory
    mkdir -p "$HOME/.local/share/wal"

    # 3. Copy files
    cp -rf "$HOME/.cache/wal/"* "$HOME/.local/share/wal/"

    # 4. Save wallpaper path
    echo "$1" > "$HOME/.local/share/wal/last_wallpaper"
    
    # 5. Apply to current session immediately
    cat "$HOME/.local/share/wal/sequences"
    
    echo "Wallpaper and colors updated!"
else
    echo "Error: pywal failed to process the image."
    exit 1
fi
