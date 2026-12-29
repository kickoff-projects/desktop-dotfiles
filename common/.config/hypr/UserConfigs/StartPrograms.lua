-- Autostart necessary processes. These run once, when Hyprland starts.
hl.on("hyprland.start", function()
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd(terminal .. " & " .. terminal)
    -- Set the speakers to 0% and mute the microphone.
    -- The loop waits up to 10 seconds for WirePlumber to start.
    hl.exec_cmd("timeout 10 sh -c 'until wpctl set-volume @DEFAULT_AUDIO_SINK@ 0 && wpctl set-mute @DEFAULT_AUDIO_SOURCE@ 1; do sleep 0.5; done'")
end)
