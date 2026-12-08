{ lib, pkgs, ... }:

# The leisure account. It takes common/home.nix and the options below.
# Every surface is pure black. The text, the borders and the graphs carry the
# colour. ./.config holds the waybar and hypr files of this account.
let
  palettes = import ../../common/palettes.nix;
  renderFootColors = import ../../common/lib/render-foot-colors.nix;
  renderKak = import ../../common/lib/render-kak.nix;
in
{
  # The modules of this account, on every host. Read common/home.nix for the
  # applications that every account shares.
  imports = [
    ../../system/games/prismlauncher.nix
    ../../system/terminal/cli-tools.nix
    ../../system/terminal/vim.nix
    ../../system/dev/uv.nix
    ../../system/dev/claude-code.nix
    ../../system/security/openconnect.nix
    ../../system/apps/feh.nix
  ];

  xdg.configFile."foot/colors.ini".text =
    lib.mkForce (renderFootColors {
      p = palettes.rainbow.foot // { background = "000000"; foreground = "9574f6"; bright7 = "9ed6b4"; };
    });

  xdg.configFile."kak/colors/account.kak".text =
    lib.mkForce (renderKak {
      p = palettes.rainbow.kak // { base00 = "000000"; base05 = "9e9ed6"; base06 = "9ed6b4"; };
    });
}
