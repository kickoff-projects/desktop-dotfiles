# NixOS module.
# Hardware graphics acceleration.
# common/system.nix and hosts/server import this module.
{ pkgs, ... }:

{
  # OpenGL
  hardware.graphics.enable = true;

  # Additional 32bit graphics driver can be found
  # in system/games/steam.nix for games mostly

}
