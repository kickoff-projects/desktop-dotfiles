-- Happily surprised how minimalistic this came to be, peaceful. xd

-- Variables that more than one module reads. A Lua local does not reach a
-- file that require() loads, so these are globals. hyprland.lua sets them
-- before the first require(), so every module below can read them.
configs     = os.getenv("HOME") .. "/.config/hypr"
terminal    = "foot"
fileManager = "dolphin"
menu        = "rofi -show drun -show-icons"
mainMod     = "SUPER"

-- Load the modules from UserConfigs/. Hyprland searches the folder of this
-- file, so "UserConfigs.X" is UserConfigs/X.lua. The order is the load
-- order: a later module wins over an earlier one for the same option.
-- ENV-Variables, Settings, Monitors and MediaKeys come from the host layer.
require("UserConfigs.ENV-Variables")
require("UserConfigs.WindowRules")
require("UserConfigs.Decorations")
require("UserConfigs.Animations")
require("UserConfigs.Settings")
require("UserConfigs.Monitors")
require("UserConfigs.Keybinds")
require("UserConfigs.MediaKeys")
require("UserConfigs.SleepKeys")
require("UserConfigs.StartPrograms")
require("UserConfigs.Execs")
