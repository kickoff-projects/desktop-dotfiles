# home-manager module.
# The Minecraft launcher. users/nansus/home.nix imports this module.
{ pkgs, ... }:

{
  home.packages = [ pkgs.prismlauncher ];
}
