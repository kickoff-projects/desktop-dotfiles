#!/usr/bin/env bash
# Toggles Hyprland's eyecandy off for windowed and borderless games, and
# forces every enabled monitor's colour management preset to HDR. A
# fullscreen game is already "solitary" and skips compositing entirely, so the
# eyecandy part only matters for games that keep a windowed surface. The HDR
# part matters on hosts where Monitors.lua leaves cm at "auto" (HDR only for
# fullscreen HDR surfaces): this keybind forces it on regardless of surface.
#
# Driven by SUPER+G (Keybinds.lua), which calls it with no argument:
#   on | off | toggle   (default: toggle)

set -u

state="${XDG_RUNTIME_DIR:-/tmp}/hypr-gamemode"

case "${1:-toggle}" in
  on)  want=on ;;
  off) want=off ;;
  *)   if [ -e "$state" ]; then want=off; else want=on; fi ;;
esac

if [ "$want" = on ]; then
  hyprctl eval "hl.config({
    animations = { enabled = false },
    decoration = { blur = { enabled = false }, shadow = { enabled = false }, rounding = 0 },
    general = { gaps_in = 0, gaps_out = 0, border_size = 1 },
  })"

  # Re-applies each enabled monitor's own mode, position, scale and SDR
  # brightness, saturation and min/max luminance, with cm forced to hdr and
  # bitdepth forced to 10. hyprctl reload below restores cm, and the 8 bit
  # default, from Monitors.lua on exit.
  hyprctl monitors | awk '
    /^Monitor / { if (name != "" && disabled == "false") print name, mode, pos, scale, sb, ss, smin, smax
                  name=$2; mode=""; pos=""; scale=""; sb=""; ss=""; smin=""; smax=""; disabled="false" }
    /^\t[0-9]+x[0-9]+@[0-9.]+ at [0-9]+x[0-9]+/ { mode=$1; pos=$3 }
    /^\tscale:/        { scale=$2 }
    /^\tsdrBrightness:/ { sb=$2 }
    /^\tsdrSaturation:/ { ss=$2 }
    /^\tsdrMinLuminance:/ { smin=$2 }
    /^\tsdrMaxLuminance:/ { smax=$2 }
    /^\tdisabled:/      { disabled=$2 }
    END { if (name != "" && disabled == "false") print name, mode, pos, scale, sb, ss, smin, smax }
  ' | while read -r name mode pos scale sb ss smin smax; do
    hyprctl eval "hl.monitor({ output = '$name', mode = '$mode', position = '$pos', scale = $scale, cm = 'hdr', bitdepth = 10, sdrbrightness = $sb, sdrsaturation = $ss, sdr_min_luminance = $smin, sdr_max_luminance = $smax })"
  done

  : > "$state"
else
  rm -f "$state"
  # Restores every value above from the config files. Execs.lua runs
  # rainbow-border.sh on "config.reloaded", so a reload also restores
  # the runtime col.active_border.
  hyprctl reload
fi
