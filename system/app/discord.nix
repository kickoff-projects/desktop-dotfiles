{ pkgs, inputs, ... }:

let
  # Discord on nixos-unstable (1.0.171) fails with
  # "Cannot find module 'discord_desktop_core'". The release branch works.
  # shortcut: Discord comes from nixos-26.11, move it back to pkgs when
  # nixos-unstable contains nixpkgs PR 596428.
  pkgs-stable = import inputs.nixpkgs-stable {
    inherit (pkgs) system;
    config.allowUnfree = true;     # legacyPackages refuses unfree
  };
in
{
  # Discord for every account. common/home.nix imports this module.
  home.packages = [ pkgs-stable.discord ];
}
