# NixOS module.
# Steam with 32-bit graphics. It opens no firewall ports.
# common/system.nix imports this module.
{ pkgs, ... }:

{
  #environment.systemPackages = with pkgs; [ steam mangohud protonup-qt lutris bottles heroic ];

  programs = {
       steam = {
          # This module opens no firewall ports. Online play uses outgoing
          # connections only. steam-lan.nix opens the LAN ports.
          enable = true;
       };
   };

  # Additional 32bit graphics driver
  hardware.graphics.enable32Bit = true;

}
