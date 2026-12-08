# NixOS module.
# Bluetooth, blueman and bluez-alsa.
# common/system.nix imports this module.
{ pkgs, ... }:

{
  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  environment.systemPackages = with pkgs; [
    bluez-alsa
  ];


}


