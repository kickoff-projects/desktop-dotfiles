-- Autostart necessary processes. These run once, when Hyprland starts.
hl.on("hyprland.start", function()
    hl.exec_cmd(terminal .. " & " .. terminal)
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
end)
