# home-manager module.
# playerctl for the 4 XF86Audio binds in the shared Keybinds.lua.
# common/home.nix and hosts/server/setup.nix import this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.playerctl ];
}
