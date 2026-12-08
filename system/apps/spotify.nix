# home-manager module.
# Spotify for every account on desktop and laptop. common/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.spotify ];
}
