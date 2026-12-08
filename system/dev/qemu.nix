# home-manager module.
# QEMU for every account. common/home.nix and hosts/server/setup.nix import this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.qemu ];
}
