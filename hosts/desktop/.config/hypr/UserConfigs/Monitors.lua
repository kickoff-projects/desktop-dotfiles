-- See https://wiki.hypr.land/configuring/core/monitors/
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- The main screen. The ASUS VG34V gives 3440 by 1440 pixels across 34.5
-- inches, which is near 109 ppi. The scale therefore stays at 1, like the
-- laptop. The laptop panel is near 188 ppi. Read the pixel sizes in
-- .config/waybar/style.css for the match between the bar and this screen.
--
-- One hl.monitor call holds every key of this output: the mode, the
-- position, the scale, the colour management and the sdr keys.
hl.monitor({
    output = "DP-3",
    mode = "3440x1440@165",
    position = "0x0",
    scale = 1,
    -- bitdepth = 10,
    -- The value auto. The preset rests at srgb, and it changes to HDR for
    -- fullscreen HDR content only. srgb also allows brightness control
    -- through ddcutil. The monitor refuses that control while it is in HDR.
    -- See common/.config/hypr/scripts/brightness.sh.
    cm = "auto",
    -- The sdr keys below apply while the output is in HDR only.
    sdrbrightness = 0.85,
    sdrsaturation = 1.4,
    -- SDR black. The default is 0.2 nits.
    sdr_min_luminance = 10,
    -- SDR white. The default is 80 nits.
    sdr_max_luminance = 60,
})

-- The other connectors on the RTX 3070. No cable is in them now, and these
-- lines apply only after a user connects one. hosts/laptop uses the same
-- lines for its external outputs.
-- hl.monitor({ output = "DP-1", mode = "preferred", position = "auto", scale = 1 })
-- hl.monitor({ output = "DP-3", mode = "preferred", position = "auto", scale = 1 })
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1 })

-- Assign the workspaces. The laptop holds workspace 1 on its own panel in
-- the same way.
-- hl.workspace_rule({ workspace = "1", monitor = "DP-2" })

-- Earlier multi monitor setup, kept for when the other screens come back
-- hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@144", position = "0x0", scale = 1, transform = 1 })
-- hl.monitor({ output = "DP-1", mode = "1920x1080@144", position = "4880x250", scale = 1, transform = 3 })
-- hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1" })
-- hl.workspace_rule({ workspace = "3", monitor = "DP-1" })

-- Assign fifth worspace for games
-- and lock it to be the main monitor
-- hl.workspace_rule({ workspace = "5", monitor = "DP-2" })

-- Mirrored monitors (never forget Fontys 2026 prp presentation :holding_back_tears:)
-- https://wiki.hypr.land/0.41.2/Configuring/Monitors/
-- hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "auto", scale = 1, mirror = "DP-2" })

-- F5 and F6 set the brightness of DP-3 over DDC/CI. flock -n skips a key
-- repeat while an earlier DDC call runs. brightness.sh uses the same lock.
hl.bind("F6", hl.dsp.exec_cmd("flock -n ${XDG_RUNTIME_DIR:-/tmp}/brightness.lock ddcutil --bus 8 --noverify setvcp 10 + 10"), { repeating = true })
hl.bind("F5", hl.dsp.exec_cmd("flock -n ${XDG_RUNTIME_DIR:-/tmp}/brightness.lock ddcutil --bus 8 --noverify setvcp 10 - 10"), { repeating = true })
