# Waybar custom module: minutes to empty or to the charge target, with no
# hour column. The battery module cannot do this: its format-time splits
# hours from minutes and has no total-minutes argument, so {M} is the 0-59
# remainder.
#
# Usage: awk -v bat=<battery folder> -v ac=<charger folder> -f <this file>
# Both folders are in /sys/class/power_supply.
#
# Never read the uevent file of the battery here. Waybar watches that file
# and updates the battery module on each read. That update starts this script
# again, so the two then run in an endless loop.
#
# The capacity and the icon stay in the battery module beside this one. This
# script prints JSON for waybar. The class is the same class that the battery
# module gets, and style.css uses it to give both modules one look.
# Empty output hides a custom module. That occurs only without a battery.

# Returns the first line of a file, or an empty string without the file.
function val(f,    x) { getline x < f; return x }

BEGIN {
  s = val(bat "/status")
  if (s == "") exit
  cap = val(bat "/capacity") + 0
  online = val(ac "/online") + 0
  # Microwatts and microwatt-hours.
  p = val(bat "/power_now") + 0
  left = val(bat "/energy_now") + 0

  # These are the status rules of the battery module in waybar 0.16.0. A
  # battery that drains on the charger is plugged there too.
  if (s == "Unknown") c = cap == 100 ? "full" : online ? "plugged" : "discharging"
  else if (online && (s == "Discharging" || s == "Not charging")) c = "plugged"
  else if (cap == 100 && s == "Charging") c = "full"
  else { c = tolower(s); sub(/ /, "-", c) }

  to = "Empty in "
  if (c == "charging") {
    # The active charge type is in brackets. Long_Life stops the charge at
    # 80%. The kernel does not publish that level, so 0.8 is a fixed number.
    long = val(bat "/charge_types") ~ /\[Long_Life\]/
    left = val(bat "/energy_full") * (long ? 0.8 : 1) - left
    if (left < 0) left = 0
    to = long ? "80% in " : "Full in "
  }

  if (c == "full") { text = "full"; tip = "Full" }
  else if (c == "plugged" && s != "Discharging") { text = "held"; tip = "Held, not charging" }
  # power_now is 0 for a few seconds after a plug change.
  else if (p == 0) { text = "-- min"; tip = "No estimate" }
  else {
    m = int(left / p * 60)
    text = m " min"
    tip = to int(m / 60) " h " m % 60 " min"
  }

  printf "{\"text\":\"%s\",\"class\":\"%s\",\"tooltip\":\"%s\"}\n", text, c, tip
}
