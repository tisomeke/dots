#!/usr/bin/env bash
set -euo pipefail

export PATH="${PATH:-/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin}"

MODE="${1:-screen}"
EXTENSION="${SCREENSHOT_EXT:-webp}"
SHOW_POINTER="${SHOW_POINTER:-false}"
COPY_PATH="${COPY_PATH:-1}"

if command -v xdg-user-dir >/dev/null 2>&1; then
    PICTURES_DIR="$(xdg-user-dir PICTURES)"
else
    PICTURES_DIR="${HOME:-/tmp}/Pictures"
fi

BASE_DIR="${SCREENSHOT_DIR:-$PICTURES_DIR/screenshots}"
SUB_DIR="$(date +%Y-%m)"
TARGET_DIR="$BASE_DIR/$SUB_DIR"

mkdir -p "$TARGET_DIR"

LAST_N="$(
    find "$TARGET_DIR" -maxdepth 1 -type f -printf '%f\n' \
        | awk -F. '/^[0-9]+\.[^.]+$/ { if ($1 + 0 > max) max = $1 + 0 } END { print max + 0 }'
)"
NEXT_N="$((LAST_N + 1))"
FILE_PATH="$TARGET_DIR/$NEXT_N.$EXTENSION"

if [[ -z "${NIRI_SOCKET:-}" ]]; then
    echo "Error: NIRI_SOCKET is not set. Run inside a Niri session." >&2
    exit 1
fi

if ! command -v niri >/dev/null 2>&1; then
    echo "Error: 'niri' binary not found in PATH." >&2
    exit 1
fi

case "$MODE" in
    screen)
        niri msg action screenshot-screen --path "$FILE_PATH"
        ;;
    window)
        niri msg action screenshot-window --path "$FILE_PATH"
        ;;
    area)
        niri msg action screenshot --show-pointer "$SHOW_POINTER" --path "$FILE_PATH"
        ;;
    *)
        echo "Usage: $(basename "$0") [screen|window|area]" >&2
        exit 2
        ;;
esac

if [[ -f "$FILE_PATH" ]]; then
    printf '%s\n' "$FILE_PATH"
    if [[ "$COPY_PATH" == "1" ]] && command -v wl-copy >/dev/null 2>&1; then
        printf '%s' "$FILE_PATH" | wl-copy
    fi
fi
