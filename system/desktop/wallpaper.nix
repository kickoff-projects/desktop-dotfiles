# NixOS module.
# Wallpaper daemons and the wallust colour tool. common/system.nix imports
# this module.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    hyprpaper
    swaybg
    awww
    wallust
  ];
}
