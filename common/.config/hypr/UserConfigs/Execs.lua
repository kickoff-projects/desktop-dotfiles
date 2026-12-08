-- Run rainbow borders animation. The script sets the border through hyprctl,
-- so it needs the IPC socket. A top-level hl.exec_cmd runs during the first
-- config parse, before that socket exists. So the script runs on
-- "hyprland.start" and on "config.reloaded". gamemode.sh needs the reload
-- run: its "hyprctl reload" restores the rainbow border.
local rainbow = "bash " .. configs .. "/scripts/rainbow-border.sh"
hl.on("config.reloaded", function() hl.exec_cmd(rainbow) end)

hl.on("hyprland.start", function()
    hl.exec_cmd(rainbow)
    hl.exec_cmd("protonvpn connect")
end)
