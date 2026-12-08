{ config, pkgs, lib, inputs, ... }:

{

# ./docs/HARDWARE-NOTES.md holds the hardware notes for this host. It also holds
# the open on-device checks and the plan for hibernate and HybridSleep.
# Read that file before you change this file, system/hardware/power.nix or
# system/hardware/nvidia_prime_power.nix.

# Commented are usually convenient to have in some situations
imports =
    [
      # ---- Hardware ----
      ./hardware.nix

      # ---- Shared base, see common/system.nix ----
      ../../common/system.nix

      # ---- Programs (this host only) ----
      ../../system/base/locale/Finnish_locale.nix
      #../../system/base/locale/Netherlands_locale.nix
      #../../system/terminal/terminator.nix

      # ---- hardware (this host only) ----
      ../../system/hardware/power.nix
      ../../system/hardware/nvidia_prime_power.nix
      #../../system/hardware/roccat.nix
      ../../system/hardware/fwupd.nix
      ../../system/hardware/lenovo_legion.nix

      # ---- Security ----
      #../../system/security/sshd.nix

      # proxy
      #../../system/security/mitmproxy_cert.nix
     ];

  # Define hostname
  networking.hostName = "NanSuS-Laptop";

}
