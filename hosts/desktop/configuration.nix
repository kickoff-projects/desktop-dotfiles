{ config, pkgs, lib, inputs, ... }:

{

# The desktop machine. common/system.nix holds the shared modules. The
# lenovo-legion-t526amr5 module of nixos-hardware sets the nvidia driver, and
# flake.nix imports it.
# Commented are usually convenient to have in some situations
imports =
    [
      # ---- Hardware ----
      ./hardware.nix

      # ---- Shared base, see common/system.nix ----
      ../../common/system.nix

      # ---- Programs (this host only) ----
      ../../system/base/graceful_boot.nix
      ../../system/base/locale/Finnish_locale.nix
      #../../system/base/locale/Netherlands_locale.nix
      #../../system/terminal/terminator.nix
      # Steam Remote Play and game transfers on the LAN.
      #../../system/games/steam-lan.nix

      # ---- hardware (this host only) ----
      # TLP is for the laptop battery. This machine has no battery.
      #../../system/hardware/power.nix
      #../../system/hardware/roccat.nix
      # DDC/CI brightness for the monitor on DP-3.
      ../../system/hardware/ddc.nix

      # ---- Security ----
      #../../system/security/sshd.nix
     ];

  # Define hostname
  networking.hostName = "Desktop";

}
