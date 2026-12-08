-- The curves and the speeds follow the default animation set of Hyprland.
-- The speed unit is the decisecond: 1 is 100 ms.
-- Upstream uses a spring curve for a window. This file uses easeOutQuint
-- in its place.
--
-- Three rules give the natural movement:
--  - A window grows in place. It does not fly in from the edge of the
--    screen, so these lines use popin and not slide.
--  - No window goes past its final size.
--  - A window that closes shrinks to nothing in 50 ms. popin 0% shrinks it
--    to the floor of Hyprland, which is 5 by 5 pixels.
-- The close snapshot holds the border inside its texture. fadeOut is
-- therefore shorter than windowsOut. The alpha value reaches 0 before the
-- box is small enough to look like a speck of border.

hl.config({
    animations = {
        enabled = true,
    },
})

hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},   {0.32, 1}  } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5},  {0.75, 1}  } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0},   {0.1, 1}   } })
hl.curve("liner",        { type = "bezier", points = { {1, 1},      {1, 1}     } })

hl.animation({ leaf = "windows",     enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 0.5,  bezier = "linear",       style = "popin 0%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "border",      enabled = true, speed = 5.39, bezier = "easeOutQuint" })
-- used by rainbow borders and rotating colors. One turn of the gradient takes
-- 36 seconds. A speed above 100 needs the patched Hyprland package in
-- system/base/hyprland.nix.
hl.animation({ leaf = "borderangle", enabled = true, speed = 100,  bezier = "liner",        style = "loop" })

hl.animation({ leaf = "fade",    enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeIn",  enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 0.3,  bezier = "easeOutQuint" })

-- A focus change starts 3 fades together. Decorations.lua sets
-- inactive_opacity to 0.6, dim_inactive with dim_strength 0.2, and a
-- shadow color_inactive. A near-linear 240 ms keeps the change smooth and
-- quick.
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 2.7, bezier = "almostLinear" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 2.7, bezier = "almostLinear" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 2.7, bezier = "almostLinear" })

-- Context menus and tooltips.
hl.animation({ leaf = "fadePopups", enabled = true, speed = 1.8, bezier = "almostLinear" })

-- The layers are waybar, rofi and the notification popups. They fade, and
-- they do not slide, so a launcher does not come in from the edge of the
-- screen.
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })

-- slidefade shows the direction of the workspace change. The plain fade of
-- upstream does not show it. slidefade also has no bounce at the end.
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "slidefade 15%" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
