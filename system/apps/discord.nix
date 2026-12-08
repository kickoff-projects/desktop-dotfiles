# home-manager module.
# Discord for every account. common/home.nix and hosts/server/setup.nix import this module.
{ pkgs, inputs, ... }:

let
  # Discord on nixos-unstable fails with "Cannot find module
  # 'discord_desktop_core'". Discord therefore comes from nixpkgs-stable.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit (pkgs.stdenv.hostPlatform) system;
    # legacyPackages refuses unfree
    config.allowUnfree = true;
  };
in
{
  home.packages = [ pkgs-stable.discord ];
}
