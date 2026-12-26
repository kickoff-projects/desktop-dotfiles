-- Media keys of the desktop. The keyboard has no media keys, so the F row
-- controls the audio. hyprland.lua loads this file after Keybinds.lua.

-- -------- Volume Settings -----------------

local el = { locked = true, repeating = true }

-- The F row, for a keyboard without media keys. The G410 has no micmute
-- key.
hl.bind("F9", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), el)
hl.bind("F10", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), el)
hl.bind("F11", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), el)
hl.bind("F12", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), el)

-- SHIFT on the same row controls the microphone, and not the speakers.
hl.bind("SHIFT + F10", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SOURCE@ 5%-"), el)
hl.bind("SHIFT + F11", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SOURCE@ 5%+"), el)
