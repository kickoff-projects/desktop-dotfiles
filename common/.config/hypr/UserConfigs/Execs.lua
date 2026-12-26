-- Run rainbow borders animation. hyprland.lua loads this file last, so this
-- border wins over every Decorations.lua. Each config load sets it again.
-- The colours come from users/nansus/.config/waybar/colors.css: tray @color9,
-- volume @color2, memory @color4, cpu @color13, gpu @color16. Each middle
-- colour appears twice, so its band is twice as wide as an end colour.
local rainbow = { "0xffff9500", "0xff00ff9c", "0xff00ff9c", "0xff0a9dff", "0xff0a9dff", "0xffb84dff", "0xffb84dff", "0xfffb008f" }
hl.config({ general = { col = { active_border = { colors = rainbow, angle = 360 } } } })

hl.on("hyprland.start", function()
    -- Wait up to 15 minutes (900 seconds) for a network.
    -- Then make at most 5 attempts, 5 seconds apart. Stop at the first success.
    hl.exec_cmd("nm-online -q -t 900; for i in 1 2 3 4 5; do protonvpn connect && break; sleep 5; done")
end)
