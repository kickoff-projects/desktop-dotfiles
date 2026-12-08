# home-manager module.
# The Proton VPN GUI. It uses the keyring that proton-vpn/nixos.nix turns on.
# users/nansus-work/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.proton-vpn ];
}
