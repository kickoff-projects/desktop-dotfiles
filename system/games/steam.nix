# NixOS module.
# Steam with 32-bit graphics. It opens no firewall ports.
# common/system.nix imports this module.
{ pkgs, ... }:

{
  #environment.systemPackages = with pkgs; [ steam mangohud protonup-qt lutris bottles heroic ];

  programs = {
       steam = {
          enable = true;
       };
   };

  # Additional 32bit graphics driver
  hardware.graphics.enable32Bit = true;

}
