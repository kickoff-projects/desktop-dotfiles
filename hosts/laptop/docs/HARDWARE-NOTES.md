# Laptop hardware notes

Lenovo Legion 16ITHg6. Read this before changing anything under `hosts/laptop/`,
`system/hardware/power.nix` or `system/hardware/nvidia_prime_power.nix`.

Everything here was worked out by evaluating `nixosConfigurations.laptop` from the
**desktop**, not by running it on the laptop. The open items below are open precisely
because they cannot be settled without the machine in hand.

## Open: hibernate test

`boot.resumeDevice` is the `device` of `swapDevices` in `hosts/laptop/hardware.nix`. Swap
must stay at least as large as RAM. `services.upower.criticalPowerAction` stays
`"PowerOff"` in `system/hardware/power.nix`. Hibernate is a manual choice: `ALT + Escape`
enters the `sleep` submap (`hosts/laptop/.config/hypr/UserConfigs/SleepKeys.lua`), then
`L` locks, `S` suspends, `H` hibernates, `E` exits Hyprland and `Escape` leaves the submap.

Test on the laptop after a switch, in the default boot entry and again in `battery-saver`:

1. `echo test_resume > /sys/power/disk`, then `systemctl hibernate`. This writes the image
   and reads it back at once, with no power off.
2. `echo platform > /sys/power/disk`, then `systemctl hibernate` with a program open that
   runs on the dGPU. Confirm the session returns. With nvidia in the picture this is the
   step that fails. `hardware.nvidia.powerManagement.enable = true`
   (`system/hardware/nvidia_prime_power.nix`) preserves VRAM across it.
3. `dynamicBoost` is on in the default entry and off in `battery-saver`. One result does
   not cover the other entry.

## Open: on-device checks never run

Each of these was asserted from eval only and needs confirming on the machine. Fix the
config, not this file, when one of them comes back wrong.

- `cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status` - should read `suspended`
  at idle. If it never does, `hardware.nvidia.powerManagement.finegrained` is not taking
  effect, or something is holding the dGPU awake.
- `cat /sys/bus/pci/devices/0000:01:00.0/power/autosuspend_delay_ms` - waybar's
  `custom/nvidia` poll interval (`hosts/laptop/.config/waybar/config.jsonc`, currently
  10s) must stay **above** this, or the poll resets the autosuspend timer and keeps the
  dGPU awake by itself.
- `nvidia-smi` process list - if Hyprland itself appears as a client, the compositor is
  rendering on the dGPU. Pin it to the iGPU with
  `AQ_DRM_DEVICES=/dev/dri/by-path/pci-0000:00:02.0-card` in
  `hosts/laptop/.config/hypr/UserConfigs/ENV-Variables.lua`.
- `systemctl status nvidia-powerd` - `dynamicBoost.enable` is on in the default entry; the
  daemon fails to start where the firmware does not support it, which is harmless but
  means the setting is doing nothing. The `battery-saver` entry turns it off, so the
  daemon is inactive there.
- `dmesg | grep -i legion` - `legion_laptop` is force-loaded via `boot.kernelModules`; it
  refuses to load on a chassis it does not recognise.
- `cat /sys/firmware/acpi/platform_profile_choices` - TLP's `PLATFORM_PROFILE_ON_AC/BAT`
  need this node. It reads `low-power balanced performance custom`.
  `/sys/class/platform-profile/platform-profile-0/name` reads `lenovo-legion`, so the
  out-of-tree `legion_laptop` module provides it.
- `tlp-stat -b` - `STOP_CHARGE_THRESH_BAT0 = 1` selects the Long_Life charge type, the
  only limit that `ideapad_laptop` offers. Confirm that the battery stops at the firmware
  limit.
- `tlp-stat -p` - confirms the EPP that actually landed.
  `CPU_ENERGY_PERF_POLICY_ON_BAT` was `"balance"`, which is not one of the five strings
  `intel_pstate` accepts; it is now `balance_power`.
- `ls /sys/class/backlight` - waybar's `backlight` module is pinned to `intel_backlight`.
  A different node name there means the module renders nothing.

## Known-inert, deliberately left alone

nixos-hardware's `lenovo-legion-16ithg6` sets two things that do nothing on this machine.
Neither is worth overriding - neutralising an upstream no-op is more code for no effect.

- `services.xserver.dpi = 189` - the whole xserver module is `mkIf cfg.enable` and
  `services.xserver.enable` is `false` here (Wayland).
- `common/hidpi.nix`'s console font - gated on kernel < 6.8, and this host runs a
  newer kernel, where the kernel picks a 16x32 console font itself.

## Cost of the battery-saver boot entry

`hardware.nvidia.primeBatterySaverSpecialisation = true` adds a second systemd-boot entry
with the dGPU blacklisted. Measured by comparing derivations: `kernel` and `modulesTree`
are shared with the default config, `etc` and `initialRamdisk` are not. So each generation
roots one extra initrd plus a second `etc`, and `nix-collect-garbage` frees that much less.
Measure after switching with
`nix path-info -Sh /run/current-system /run/current-system/specialisation/battery-saver`.

That entry only boots because the four nvidia-primary variables are absent from this host's
`ENV-Variables.lua`: with `GBM_BACKEND=nvidia-drm` exported, Hyprland cannot start on a
boot where nvidia is blacklisted. Those two decisions belong together.
