# home-manager module.
# The zen browser, for $mainMod+F and CTRL+SHIFT+F in the shared
# Keybinds.lua. common/home.nix and hosts/server/setup.nix import this module.
{ pkgs, inputs, ... }:

{
  home.packages = [
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
