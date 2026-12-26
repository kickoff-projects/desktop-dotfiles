# home-manager module.
# The kakoune colour theme, from common/palettes/rainbow/kak.nix.
# common/home.nix and hosts/server/setup.nix import this module. An account
# replaces the theme with lib.mkForce, as users/nansus-work/home.nix does.
{ lib, ... }:

let
  palette = import ../../../common/palettes/rainbow/kak.nix;
  renderKak = import ../../../common/renders/render-kak.nix;
in
{
  xdg.configFile."kak/colors/account.kak".text = lib.mkDefault (renderKak { p = palette; });
}
