#!/bin/bash
# for rainbow borders animation

function random_hex() {
    random_hex=("0xff$(openssl rand -hex 3)")
    echo $random_hex
}

# Prints a Lua list of 10 random colours, for col.active_border.
function random_colors() {
    for _ in 1 2 3 4 5 6 7 8 9 10; do printf '"%s", ' "$(random_hex)"; done
}

# rainbow colors only for active window
hyprctl eval "hl.config({ general = { col = { active_border = { colors = { $(random_colors) }, angle = 360 } } } })"

# rainbow colors for inactive window (uncomment to take effect)
#hyprctl eval "hl.config({ general = { col = { inactive_border = { colors = { $(random_colors) }, angle = 270 } } } })"
