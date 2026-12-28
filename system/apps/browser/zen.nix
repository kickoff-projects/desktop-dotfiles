# home-manager module.
# The zen browser, for $mainMod+F and CTRL+SHIFT+F in the shared
# Keybinds.lua. common/home.nix and hosts/server/setup.nix import this module.
{ inputs, ... }:

{
  imports = [
    # The programs.zen-browser options. The command of this package is zen-beta.
    inputs.zen-browser.homeModules.beta
    ./zen-profile.nix
  ];

  programs.zen-browser.enable = true;
}
