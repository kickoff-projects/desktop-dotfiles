# home-manager module.
# The rofi theme, with a black background, from common/palettes/rainbow/rofi.nix.
# common/home.nix and hosts/server/setup.nix import this module. A real
# rofi/account.rasi in a .config layer replaces it. hosts/server and
# users/nansus-work both keep one.
{ lib, ... }:

let
  palette = import ../../../common/palettes/rainbow/rofi.nix;
  renderRofi = import ../../../common/renders/render-rofi.nix;
in
{
  xdg.configFile."rofi/account.rasi".text = lib.mkDefault (renderRofi { p = palette; });
}
