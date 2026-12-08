# home-manager module.
# The uv Python package manager. Every users/<name>/home.nix imports this
# module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.uv ];
}
