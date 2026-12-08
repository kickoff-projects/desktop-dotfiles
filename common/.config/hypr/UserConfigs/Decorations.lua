-- Decoration Settings

-- Hyprland Wiki Links
-- Animation - https://wiki.hypr.land/configuring/core/animations/
-- Decoration - https://wiki.hypr.land/configuring/core/config-options/

-- The colours of each account come from
-- common/.config/hypr/UserConfigs/palette.lua, or from the palette.lua of
-- a host layer or user layer. The path holds no account name, so every
-- account gets a palette.
local c = require("UserConfigs.palette")

hl.config({
    general = {
        border_size = 1,
        gaps_in = 0,
        gaps_out = 1,

        -- col = {
        --     active_border = c.color12,
        --     inactive_border = c.color10,
        -- },
    },

    decoration = {
        rounding = 12,

        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,

        border_part_of_window = true,

        dim_inactive = true,
        dim_strength = 0.2,
        dim_special = 0.8,

        shadow = {
            enabled = true,
            range = 3,
            render_power = 4,

            -- color = c.color12,
            color_inactive = c.color12,
        },

        -- blur = {
        --     enabled = true,
        --     -- Hyprland's defaults, and its dual-Kawase blur costs 2 render passes per
        --     -- blurred region per repaint at passes = 1. size is the sample distance
        --     -- inside one level, passes is how many times the backdrop is halved and
        --     -- re-grown, so the reach is about size x 2^passes: roughly 16 px here.
        --     size = 0,
        --     passes = 1,
        --     ignore_opacity = true,
        --     new_optimizations = true,
        --     special = true,
        --     popups = true,
        -- },
    },

    -- group = {
    --     col = { border_active = c.color15 },
    --     groupbar = {
    --         col = { active = c.color0 },
    --     },
    -- },
})
