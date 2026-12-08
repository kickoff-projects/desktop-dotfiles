#!/bin/bash
# for rainbow borders animation
# Fixed colors from the desktop waybar (users/nansus/.config/waybar/colors.css):
# tray @color9, volume @color2, memory @color4, cpu @color13, gpu @color16.
# The order keeps the hue in sequence: orange, green, blue, violet, magenta.
# Each middle color appears twice, so it gets a band twice as wide as an end
# color.
colors='"0xffff9500", "0xff00ff9c", "0xff00ff9c", "0xff0a9dff", "0xff0a9dff", "0xffb84dff", "0xffb84dff", "0xfffb008f"'

# rainbow colors only for active window
hyprctl eval "hl.config({ general = { col = { active_border = { colors = { $colors }, angle = 360 } } } })"

# rainbow colors for inactive window (uncomment to take effect)
#hyprctl eval "hl.config({ general = { col = { inactive_border = { colors = { $colors }, angle = 270 } } } })"
