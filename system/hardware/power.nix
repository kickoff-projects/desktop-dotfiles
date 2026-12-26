# NixOS module.
# TLP power settings, upower and a low battery alarm.
# hosts/laptop imports this module. hosts/desktop imports it as a commented line.
{ pkgs, ... }:

{
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      # intel_pstate reads energy_performance_preference. It accepts only
      # these values: performance, balance_performance, default,
      # balance_power, power.
      # Run "tlp-stat -p" to see the value in use.
      CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
      CPU_ENERGY_PERF_POLICY_ON_AC = "balance_performance";
      CPU_DRIVER_OPMODE_ON_AC = "active";
      CPU_DRIVER_OPMODE_ON_BAT = "active";

      WIFI_PWR_ON_AC = "on";
      WIFI_PWR_ON_BAT = "on";
      RUNTIME_PM_ON_AC = "auto";
      RUNTIME_PM_ON_BAT = "auto";

      CPU_MIN_PERF_ON_AC = 10;
      CPU_MAX_PERF_ON_AC = 90;
      CPU_MIN_PERF_ON_BAT = 10;
      CPU_MAX_PERF_ON_BAT = 50;

      CPU_BOOST_ON_AC = 1;
      CPU_BOOST_ON_BAT = 0;
      CPU_HWP_DYN_BOOST_ON_AC = 1;
      CPU_HWP_DYN_BOOST_ON_BAT = 0;

      # ideapad_laptop offers only the charge types Standard (0) and Long_Life (1).
      # Long_Life stops the charge at a limit that the firmware sets.
      STOP_CHARGE_THRESH_BAT0 = 1;

      MEM_SLEEP_ON_AC = "deep";
      MEM_SLEEP_ON_BAT = "deep";

      PLATFORM_PROFILE_ON_AC = "performance";
      PLATFORM_PROFILE_ON_BAT = "low-power";

      INTEL_GPU_MIN_FREQ_ON_AC = 600;
      INTEL_GPU_MIN_FREQ_ON_BAT = 600;
    };
  };

  # upower reports the battery level over DBus and runs the critical action.
  services.upower.enable = true;

  # At the action level the machine hibernates. The kernel writes the RAM
  # image to swap, and the next boot restores it.
  services.upower.criticalPowerAction = "Hibernate";

  # These levels are percentages. Only percentageAction acts on its own: it
  # starts criticalPowerAction. The battery-alarm service below and the battery
  # states in hosts/laptop/.config/waybar/config.jsonc use the same values as
  # the other two levels.
  services.upower.percentageLow = 35;
  services.upower.percentageCritical = 20;
  services.upower.percentageAction = 3;

  # Low battery alarm before upower stops the machine at 3%. It shows
  # "hyprctl notify" over fullscreen windows and plays a warning sound. This
  # configuration has no notification daemon. It is a user unit, because
  # hyprctl needs the user session.
  systemd.user.services.battery-alarm = {
    description = "Warn on low battery, on screen and audibly";
    serviceConfig = {
      Type = "oneshot";
      # hyprctl comes from the system closure, not from any user profile.
      Environment = "PATH=/run/current-system/sw/bin";
      ExecStart = pkgs.writeShellScript "battery-alarm" ''
        bat=/sys/class/power_supply/BAT0
        [ -d "$bat" ] || exit 0

        # This file holds the band that the script announced on this discharge.
        # Each of the 4 bands warns one time. Charging clears the file.
        # A charge above 35% also clears the file.
        state="$XDG_RUNTIME_DIR/battery-alarm.band"

        cap=$(cat "$bat/capacity" 2>/dev/null) || exit 0
        if [ "$(cat "$bat/status" 2>/dev/null)" != Discharging ]; then
          rm -f "$state"
          exit 0
        fi

        # hyprctl notify <icon> <ms> <colour> <message>. Icon 3 is the error
        # glyph. Icon 0 is the warning glyph.
        # Levels 35 and 20 follow percentageLow and percentageCritical above.
        # Level 5 is the last warning before percentageAction, 3%.
        if [ "$cap" -le 5 ]; then
          band=5; icon=3; colour="rgb(ff2447)"; beeps=3
          msg="BATTERY $cap% - hibernates at 3%"
        elif [ "$cap" -le 10 ]; then
          band=10; icon=3; colour="rgb(ff2447)"; beeps=2
          msg="Battery $cap% - plug in now"
        elif [ "$cap" -le 20 ]; then
          band=20; icon=3; colour="rgb(ff2447)"; beeps=1
          msg="Battery $cap%"
        elif [ "$cap" -le 35 ]; then
          band=35; icon=0; colour="rgb(ff9500)"; beeps=0
          msg="Battery $cap%"
        else
          rm -f "$state"
          exit 0
        fi

        # A band lower than the announced band is a new level, and it warns.
        # The announced band stays quiet.
        last=$(cat "$state" 2>/dev/null)
        [ -n "$last" ] || last=100
        [ "$band" -lt "$last" ] || exit 0
        echo "$band" > "$state"

        if [ -n "$HYPRLAND_INSTANCE_SIGNATURE" ] && command -v hyprctl >/dev/null 2>&1; then
          hyprctl notify "$icon" 16000 "$colour" "  $msg" >/dev/null 2>&1 || true
        fi

        i=0
        while [ "$i" -lt "$beeps" ]; do
          ${pkgs.pipewire}/bin/pw-play \
            ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/dialog-warning.oga \
            >/dev/null 2>&1 || true
          i=$((i + 1))
        done
      '';
    };
  };

  # The script warns one time for each band. The 1-minute interval sets only
  # the delay between the charge reaching a band and the warning.
  systemd.user.timers.battery-alarm = {
    description = "Low battery check";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "2min";
      OnUnitActiveSec = "1min";
      AccuracySec = "10s";
    };
  };

}
