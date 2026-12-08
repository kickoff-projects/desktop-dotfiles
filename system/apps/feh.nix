# home-manager module.
# The feh image viewer. users/nansus/home.nix and users/server/home.nix import
# this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.feh ];
}
