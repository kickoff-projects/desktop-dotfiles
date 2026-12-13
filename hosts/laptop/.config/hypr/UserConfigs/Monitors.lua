-- See https://wiki.hypr.land/configuring/core/monitors/
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- The main screen. One hl.monitor call holds every key of this output: the
-- mode, the position, the scale, the colour management and the sdr keys.
-- This matches the HDR scheme of hosts/desktop.
hl.monitor({
    output = "eDP-1",
    mode = "2560x1600@165",
    position = "0x0",
    scale = 1,
    -- bitdepth = 10,
    -- The value auto. The preset rests at srgb, and it changes to HDR for
    -- fullscreen HDR content only.
    cm = "auto",
    -- The sdr keys below apply while the output is in HDR only.
    sdrbrightness = 1.2,
    sdrsaturation = 0.9,
    -- SDR black goes to 0 nits. The default is 0.2 nits, and that value looks
    -- grey.
    sdr_min_luminance = 0,
    -- SDR white. The default is 80 nits. This panel is the 500-nit HDR400 IPS
    -- option of the 16ITHg6 chassis. Tune this value by eye between 150 and
    -- 250 nits.
    sdr_max_luminance = 200,
})

-- Lenovo portable screen
hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "DP-4", mode = "preferred", position = "auto", scale = 1 })

-- ASUS ultrawide at home
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })



-- Assign workspaces
hl.workspace_rule({ workspace = "1", monitor = "eDP-1" })



-- Mirrored monitors (never forget Fontys 2026 prp presentation :holding_back_tears:)
-- https://wiki.hypr.land/0.41.2/Configuring/Monitors/

-- The brightness keys of the panel. brightnessctl writes to intel_backlight.
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%-"), { repeating = true })
