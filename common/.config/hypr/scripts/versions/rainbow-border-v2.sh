#!/bin/bash
# for rainbow borders animation
# Fixed colors: yellow, green, blue, fuchsia, dark magenta. The yellow
# (baseAD03) and the blue (base0F) come from rainbow.kak in
# common/palettes.nix. The order keeps the hue in sequence, and the
# lightness falls evenly from the yellow to the dark magenta. Each middle
# color appears twice, so it gets a band twice as wide as an end color.
colors='"0xffffd34d", "0xff67fb46", "0xff67fb46", "0xff4d6fff", "0xff4d6fff", "0xffe81aee", "0xffe81aee", "0xffa717a7"'

# rainbow colors only for active window
hyprctl eval "hl.config({ general = { col = { active_border = { colors = { $colors }, angle = 360 } } } })"

# rainbow colors for inactive window (uncomment to take effect)
#hyprctl eval "hl.config({ general = { col = { inactive_border = { colors = { $colors }, angle = 270 } } } })"
