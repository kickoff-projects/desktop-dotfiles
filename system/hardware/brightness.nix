# NixOS module.
# brightnessctl for the backlight keys. common/system.nix imports this module.
{ pkgs, ... }:

{
  environment.systemPackages = [ pkgs.brightnessctl ];
}
