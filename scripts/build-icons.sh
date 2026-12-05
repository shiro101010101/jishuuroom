#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="$root/Icon/src"
output_dir="$root/public/icons"
renderer=/opt/homebrew/bin/rsvg-convert

mkdir -p "$output_dir"

render() {
  local source="$1" size="$2" output="$3"
  "$renderer" --width "$size" --height "$size" \
    --output "$output_dir/$output" "$source_dir/$source"
}

render icon.svg 192 icon-192.png
render icon.svg 512 icon-512.png
render maskable.svg 512 maskable-512.png
render icon.svg 180 apple-touch-icon.png
render icon.svg 32 favicon-32.png
render icon.svg 48 favicon-48.png
cp "$source_dir/icon.svg" "$output_dir/icon.svg"
