{ ... }:

# The leisure account. It takes common/home.nix and the options below.
# Every surface is pure black. The text, the borders and the graphs carry the
# colour. ./.config holds the waybar and hypr files of this account.
{
  # The modules of this account, on every host. Read common/home.nix for the
  # applications that every account shares.
  imports = [
    ../../system/games/prismlauncher.nix
    ../../system/terminal/cli-tools.nix
    ../../system/terminal/lsd.nix
    ../../system/terminal/vim.nix
    ../../system/dev/uv.nix
    ../../system/dev/claude-code.nix
    ../../system/security/openconnect.nix
    ../../system/apps/feh.nix
  ];
}
