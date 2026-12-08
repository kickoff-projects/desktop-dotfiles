# home-manager module.
# The rofi theme, with a black background, from common/palettes.nix.
# common/home.nix and hosts/server/setup.nix import this module. A real
# rofi/account.rasi in a .config layer replaces it. hosts/server and
# users/nansus-work both keep one.
{ lib, ... }:

let
  palettes = import ../../../common/palettes.nix;
  renderRofi = import ../../../common/lib/render-rofi.nix;
in
{
  xdg.configFile."rofi/account.rasi".text = lib.mkDefault (renderRofi { p = palettes.rainbow.rofi; });
}
