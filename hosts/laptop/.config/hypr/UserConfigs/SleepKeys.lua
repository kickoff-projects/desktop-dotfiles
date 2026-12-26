-- Sleep keys of the laptop. ALT + Escape enters the "sleep" submap. In the
-- submap, ALT + L locks, ALT + S suspends, ALT + H hibernates,
-- ALT + P powers off and ALT + E exits Hyprland. Escape or ALT + Escape
-- leaves the submap.
-- hyprland.lua loads this file after MediaKeys.lua.

hl.bind("ALT + Escape", hl.dsp.submap("sleep"))

hl.define_submap("sleep", function()
  -- Each key leaves the submap first, so the submap is not active after resume.
  local function act(dispatcher)
    return function()
      hl.dispatch(hl.dsp.submap("reset"))
      hl.dispatch(dispatcher)
    end
  end

  -- loginctl runs the lock_cmd of hypridle (system/desktop/hyprlock/home.nix).
  hl.bind("ALT + L", act(hl.dsp.exec_cmd("loginctl lock-session")))
  hl.bind("ALT + S", act(hl.dsp.exec_cmd("systemctl suspend")))
  hl.bind("ALT + H", act(hl.dsp.exec_cmd("systemctl hibernate")))
  hl.bind("ALT + P", act(hl.dsp.exec_cmd("systemctl poweroff")))
  hl.bind("ALT + E", act(hl.dsp.exit()))
  hl.bind("Escape", hl.dsp.submap("reset"))
  hl.bind("ALT + Escape", hl.dsp.submap("reset"))
end)
