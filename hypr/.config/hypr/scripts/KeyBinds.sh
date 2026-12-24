#!/usr/bin/env bash
# Searchable, grouped list of the keybinds Hyprland currently has loaded.

# Close any rofi menu that is already open
pkill rofi

rows=$(mktemp)
hyprctl binds -j | python3 "$HOME/.config/hypr/scripts/KeyBinds.py" > "$rows"

# Half the rows go in each column
lines=$(( $(wc -l < "$rows") / 2 ))

rofi -dmenu -i -markup-rows \
  -config "$HOME/.config/rofi/config-keybinds.rasi" \
  -theme-str 'window { width: 85%; padding: 0px; }' \
  -theme-str 'mainbox { children: [ "inputbar", "listview" ]; padding: 8px; spacing: 6px; }' \
  -theme-str 'inputbar { padding: 4px; margin: 0px; }' \
  -theme-str "listview { columns: 2; lines: $lines; flow: vertical; spacing: 0px; padding: 0px; margin: 0px; scrollbar: false; }" \
  -theme-str 'element { padding: 0px 6px; margin: 0px; spacing: 0px; border: 0px; }' \
  -theme-str 'element-text { font: "monospace 10"; }' \
  < "$rows" > /dev/null

rm "$rows"
