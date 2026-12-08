# home-manager module.
# The kakoune colour theme, from the rainbow palette of common/palettes.nix.
# common/home.nix and hosts/server/setup.nix import this module. An account
# replaces the theme with lib.mkForce, as users/nansus-work/home.nix does.
{ lib, ... }:

let
  palettes = import ../../../common/palettes.nix;
  renderKak = import ../../../common/lib/render-kak.nix;
in
{
  xdg.configFile."kak/colors/account.kak".text = lib.mkDefault (renderKak { p = palettes.rainbow.kak; });
}
