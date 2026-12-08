# home-manager module.
# Small command-line tools with no config. Every users/<name>/home.nix
# imports this module.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    unzip
  ];
}
