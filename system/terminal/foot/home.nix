# home-manager module.
# The foot colours, from common/palettes/rainbow/foot.nix. Each host
# foot.ini includes this file. common/home.nix and hosts/server/setup.nix
# import this module. An account can replace the colours with lib.mkForce.
{ lib, ... }:

let
  palette = import ../../../common/palettes/rainbow/foot.nix;
  renderFootColors = import ../../../common/renders/render-foot-colors.nix;
in
{
  xdg.configFile."foot/colors.ini".text = lib.mkDefault (renderFootColors { p = palette; });
}
