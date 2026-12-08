# home-manager module.
# The python3 interpreter. users/nansus-work/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.python3 ];
}
