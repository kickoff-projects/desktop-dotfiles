-- terminal, fileManager, menu, mainMod and configs are globals from
-- hyprland.lua.


-- -------- Master settings --------------------

-- hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
-- hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
-- hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("rollprev"))
-- hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("rollnext"))
-- hl.bind("ALT + J", hl.dsp.layout("swapnext"))
-- hl.bind("ALT + K", hl.dsp.layout("swapprev"))
-- hl.bind(mainMod .. " + I", hl.dsp.layout("addmaster"))
-- hl.bind(mainMod .. " + O", hl.dsp.layout("removemaster"))
-- hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.layout("swapwithmaster"))
-- hl.bind(mainMod .. " + SHIFT + M", hl.dsp.layout("swapwithmaster"))
-- hl.bind(mainMod .. " + TAB", hl.dsp.layout("focusmaster"))
-- hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("mfact +0.18"))
-- hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("mfact -0.18"))
-- hl.bind(mainMod .. " + H", hl.dsp.layout("mfact +0.03"))
-- hl.bind(mainMod .. " + L", hl.dsp.layout("mfact -0.03"))
-- hl.bind("ALT + CTRL + H", hl.dsp.window.resize({ x = 0, y = -60, relative = true }), { repeating = true })
-- hl.bind("ALT + CTRL + L", hl.dsp.window.resize({ x = 0, y = 60, relative = true }), { repeating = true })


-- -------- Dwindle settings  ------------------

-- Focus movement
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- move window tree
hl.bind("ALT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind("ALT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind("ALT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind("ALT + J", hl.dsp.window.swap({ direction = "down" }))

-- cycle windows
hl.bind(mainMod .. " + TAB", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + A", hl.dsp.window.cycle_next({ next = false }))

-- RESIZE
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = -70, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x = 70, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x = 0, y = 70, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x = 0, y = -70, relative = true }), { repeating = true })

-- switch layout
-- hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd([[hyprctl eval 'hl.config({ general = { layout = "master" } })']]))
-- hl.bind(mainMod .. " + F2", hl.dsp.exec_cmd([[hyprctl eval 'hl.config({ general = { layout = "dwindle" } })']]))

-- change the split orientation
hl.bind("ALT + TAB", hl.dsp.layout("togglesplit"))

-- -------- General applications --------------

-- hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd([[hyprctl dispatch 'hl.dsp.layout("preselect d")' && ]] .. terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind("CTRL + SHIFT + 0", hl.dsp.exit())

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("zen"))
hl.bind("CTRL + SHIFT + F", hl.dsp.exec_cmd("zen --private-window"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord --disable-gpu"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("code"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("steam"))

hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("protonvpn-app"))
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd("protonvpn disconnect"))
-- main servers
hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd("protonvpn connect --country NL"))
hl.bind(mainMod .. " + F2", hl.dsp.exec_cmd("protonvpn connect --country FI"))
hl.bind(mainMod .. " + F3", hl.dsp.exec_cmd("protonvpn connect --country SE"))
hl.bind(mainMod .. " + F4", hl.dsp.exec_cmd("protonvpn connect"))
-- random servers
hl.bind(mainMod .. " + F5", hl.dsp.exec_cmd("protonvpn connect --country RO"))
hl.bind(mainMod .. " + F6", hl.dsp.exec_cmd("protonvpn connect --country PL"))
hl.bind(mainMod .. " + F7", hl.dsp.exec_cmd("protonvpn connect --country NO"))
hl.bind(mainMod .. " + F8", hl.dsp.exec_cmd("protonvpn connect --country MY"))

hl.bind(mainMod .. " + F9", hl.dsp.exec_cmd("protonvpn connect --country US"))
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd("protonvpn connect --country CL"))
hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd("protonvpn connect --country HN"))
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("protonvpn connect --country MC"))


-- "gently persuade naughty applications to behave"
hl.bind("CTRL + F1", hl.dsp.exec_cmd("pkill -9 -f 'opt/[D]iscord'"))
hl.bind("CTRL + F2", hl.dsp.exec_cmd("pkill -i steam"))
hl.bind("CTRL + F3", hl.dsp.exec_cmd("pkill -i protonvpn-app"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(terminal .. " btop"))

-- -------- Fullscreen ------------------------

-- True fullscreen. It shows no waybar, no gaps and no border. Use it for a
-- game and for video.
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
-- Maximize. The window fills the free area. waybar and the gaps stay.
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.fullscreen({ mode = "maximized" }))
-- Fake fullscreen. Hyprland tells the client that it is fullscreen, and the
-- window stays tiled. Use it for a game that adds black bars or changes the
-- screen resolution in true fullscreen.
hl.bind(mainMod .. " + CTRL + M", hl.dsp.window.fullscreen_state({ internal = 2, client = 2 }))

-- Game mode. It removes the rounding, the gaps, the blur, the shadows and
-- the animations. Use it for a game in a window and for a borderless game.
-- A fullscreen game is already alone and uses no compositing, so it needs no
-- game mode.
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("bash " .. configs .. "/scripts/gamemode.sh"))

-- SUPER+CTRL+V goes directly to a floating window. SUPER+CTRL+SHIFT+V goes
-- back to the tiled layout. The user needs no search through the
-- workspaces. Example: protonvpn-app floats itself, and no windowrule can
-- tile it.
hl.bind(mainMod .. " + CTRL + V", hl.dsp.focus({ window = "floating" }))
hl.bind(mainMod .. " + CTRL + SHIFT + V", hl.dsp.focus({ window = "tiled" }))

-- -------- Workspaces ------------------------

-- mainMod + 1..9 and 0 go to workspaces 1..10. With SHIFT, the active
-- window moves there.
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- -------- Mouse settings -------------------

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- -------- Volume Settings -----------------

local el = { locked = true, repeating = true }

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), el)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), el)
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), el)

-- The F row, for a keyboard without media keys. The G410 has no micmute
-- key.
hl.bind("F9", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), el)
hl.bind("F10", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), el)
hl.bind("F11", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("F12", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), el)

-- SHIFT on the same row controls the microphone, and not the speakers.
hl.bind("SHIFT + F10", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%-"), el)
hl.bind("SHIFT + F11", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SOURCE@ 5%+"), el)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- -------- Brightness Settings -------------
-- Laptop
hl.bind("F6", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%+"), { repeating = true })
hl.bind("F5", hl.dsp.exec_cmd("brightnessctl -d intel_backlight s 5%-"), { repeating = true })

-- Desktop
hl.bind("F6", hl.dsp.exec_cmd("ddcutil --bus 8 --noverify setvcp 10 + 10"), { repeating = true })
hl.bind("F5", hl.dsp.exec_cmd("ddcutil --bus 8 --noverify setvcp 10 - 10"), { repeating = true })

-- -------- Screenshto utility -------------

-- hl.bind("CTRL + SHIFT + X", hl.dsp.exec_cmd("grimblast --notify copysave area"))
hl.bind("CTRL + SHIFT + X", hl.dsp.exec_cmd("hyprshot -zm region -o ~/Pictures"))
hl.bind("CTRL + SHIFT + A", hl.dsp.exec_cmd("hyprshot -zm region --clipboard-only"))
hl.bind("CTRL + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m window"))

-- -------- NumLock -----------------------
hl.bind("Num_Lock", hl.dsp.no_op())
