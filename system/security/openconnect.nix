# home-manager module.
# The openconnect VPN client. users/nansus/home.nix and
# users/nansus-work/home.nix import this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.openconnect ];
}
