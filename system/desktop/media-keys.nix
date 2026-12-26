# home-manager module.
# playerctl for the XF86Audio binds in the laptop MediaKeys.lua.
# common/home.nix and hosts/server/setup.nix import this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.playerctl ];
}
