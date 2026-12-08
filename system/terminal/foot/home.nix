# home-manager module.
# The foot colours, from the rainbow palette of common/palettes.nix. Each
# host foot.ini includes this file. common/home.nix and
# hosts/server/setup.nix import this module. An account replaces the colours
# with lib.mkForce, as users/nansus/home.nix does.
{ lib, ... }:

let
  palettes = import ../../../common/palettes.nix;
  renderFootColors = import ../../../common/lib/render-foot-colors.nix;
in
{
  xdg.configFile."foot/colors.ini".text = lib.mkDefault (renderFootColors { p = palettes.rainbow.foot; });
}
