-- For window rules and layerrules
-- See https://wiki.hypr.land/configuring/core/rules/ for more

-- tags - add apps under appropriate tag to use the same settings
-- browser tags
hl.window_rule({ match = { class = "([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "([Gg]oogle-chrome(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(chrome-.+-Default)$" }, tag = "+browser" }) -- Chrome PWAs
hl.window_rule({ match = { class = "^([Cc]hromium)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable))$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(Brave-browser(-beta|-dev|-unstable)?)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^([Tt]horium-browser|[Cc]achy-browser)$" }, tag = "+browser" })
hl.window_rule({ match = { class = "^(zen-alpha|zen)$" }, tag = "+browser" })

-- IM tags
hl.window_rule({ match = { class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$" }, tag = "+im" })

-- game tags
hl.window_rule({ match = { class = "^(gamescope)$" }, tag = "+games" })
hl.window_rule({ match = { class = [[^(steam_app_\d+)$]] }, tag = "+games" })

-- gamestore tags
hl.window_rule({ match = { class = "^([Ss]team)$" }, tag = "+gamestore" })

-- file-manager tags
hl.window_rule({ match = { class = "^([Tt]hunar)$" }, tag = "+file-manager" })

-- settings tags
hl.window_rule({ match = { class = "^(nm-connection-editor|qt5ct|qt6ct)$" }, tag = "+settings" })

-- move to workspace
-- hl.window_rule({ match = { tag = "browser*" }, workspace = "2" })
-- hl.window_rule({ match = { class = "^([Tt]hunar)$" }, workspace = "3" })
hl.window_rule({ match = { tag = "gamestore*" }, workspace = "5" })
hl.window_rule({ match = { tag = "im*" }, workspace = "7" })
hl.window_rule({ match = { tag = "games*" }, workspace = "8" })

-- Borders

-- Disable border for inactive window
hl.window_rule({ match = { focus = false }, border_size = 0 })

-- FLOAT
--
-- The default is tile. The rule "float = false, class .*" below tiles every
-- window. A rule lower in the file wins, so each float exception goes BELOW
-- that rule.
-- Geometry needs its own rules. The rules "center", "size", "move" and "pin"
-- apply to a floating window only.
--
-- Neither rule reaches a client that floats itself. Hyprland has no rule
-- that overrides a float from the client. proton.vpn.app.gtk floats itself,
-- so it stays floating with the Proton rule below and without it.
--
-- Other likely float candidates, ready to paste below the "center" rule
-- further down, the last rule a float or geometry exception has to beat:
--
--   -- polkit / sudo password prompts: modal, and tiling one shuffles the layout
--   hl.window_rule({ match = { title = "^(Authentication Required)$" }, float = true })
--
--   -- GTK/Qt file choosers: awkwardly small at a tiled size
--   hl.window_rule({ match = { initial_title = "(Open Files)" }, float = true, size = "70% 60%" })
--
--   -- Picture-in-Picture: pin and keep_aspect_ratio further down this file take
--   -- effect only once it floats
--   hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, float = true, move = "72% 7%", size = "25% 25%" })
hl.window_rule({ match = { class = ".*" }, float = false })

-- The Proton applications float. This rule matches proton.vpn.app.gtk. It
-- also matches the "Proton <name>" class of the other Proton applications.
hl.window_rule({ match = { class = "^[Pp]roton.*" }, float = true })

-- Every floating window opens centered. The value true keeps the window clear
-- of the monitor reserved area, such as the waybar strip. The rule also
-- reaches a tiled window, where it does nothing. A per-window "center" or
-- "move" rule must stay below this rule to win.
hl.window_rule({ match = { class = ".*" }, center = true })

-- OPACITY
hl.window_rule({ match = { tag = "browser*" }, opacity = "0.9 0.7" })
hl.window_rule({ match = { tag = "im*" }, opacity = "0.94 0.86" })
hl.window_rule({ match = { tag = "file-manager*" }, opacity = "0.9 0.8" })
hl.window_rule({ match = { tag = "settings*" }, opacity = "0.8 0.7" })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, opacity = "0.95 0.75" })

-- GAMES
-- No compositing effects on a game window. The tags are above: gamescope and
-- steam_app_<id>.
-- These rules hold no tearing rule. Hardware cursors are on, because
-- cursor:no_hardware_cursors is false. "hyprctl monitors" then keeps
-- "hw cursor" in tearingBlockedBy. allow_tearing with an "immediate" rule
-- therefore reads as active and does nothing. misc:vrr = 2 already controls
-- the frame pacing.
hl.window_rule({ match = { tag = "games*" }, no_blur = true })
hl.window_rule({ match = { tag = "games*" }, no_shadow = true })
hl.window_rule({ match = { tag = "games*" }, rounding = 0 })
hl.window_rule({ match = { tag = "games*" }, no_anim = true })
hl.window_rule({ match = { tag = "games*" }, no_dim = true })
-- Games open windowed, not fullscreen. SUPER+M, SUPER+SHIFT+M and
-- SUPER+CTRL+M (Keybinds.lua) switch a game to true, fake or dual-screen
-- fullscreen by hand.
hl.window_rule({ match = { tag = "games*" }, fullscreen = false })

-- PINNING
-- Picture-in-Picture. The rules pin and keep_aspect_ratio work only while
-- the window floats. Read the float rule in the FLOAT comment above.
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, pin = true })
hl.window_rule({ match = { title = "^(Picture-in-Picture)$" }, keep_aspect_ratio = true })

-- hl.window_rule({ match = { fullscreen = true }, border_color = "rgb(EE4B55) rgb(880808)" })
-- hl.window_rule({ match = { float = true }, border_color = "rgb(282737) rgb(1E1D2D)" })
-- hl.window_rule({ match = { pin = true }, opacity = "0.8 0.8" })

-- LAYER RULES
hl.layer_rule({ match = { namespace = "rofi" }, blur = true })
hl.layer_rule({ match = { namespace = "rofi" }, ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
hl.layer_rule({ match = { namespace = "notifications" }, ignore_alpha = 0 })
