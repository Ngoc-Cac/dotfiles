#!/bin/sh
# currently unused, but was a solution to the weird unfocused lock screen issue

hyprctl dispatch 'hl.dsp.dpms({ action = "enable" })'

pos=$(hyprctl cursorpos) || exit 0
x=${pos%,*}
y=${pos#*,}
hyprctl dispatch "hl.dsp.cursor.move({x=$((x - 1)),y=$((y + 1))})"
