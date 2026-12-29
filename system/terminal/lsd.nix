# home-manager module.
# The lsd colours for user and group names, the permission column, and file and
# folder sizes.
# users/nansus/home.nix and users/server/home.nix import this module. The
# server account replaces the colours with red shades.
{ ... }:

{
  programs.lsd = {
    enable = true;
    # system/terminal/zsh.nix installs lsd and sets its aliases.
    package = null;
    enableZshIntegration = false;
    # A slightly brighter shade of the cat body, logo colour 1 (#300125) in
    # common/.config/fastfetch/config.jsonc.
    colors.user = "#6b0a54";
    # A slightly brighter shade of the cat ears, logo colour 5 (#1c0a47) in
    # common/.config/fastfetch/config.jsonc.
    colors.group = "#3d1f8f";
    # The letters of the permission column: r, w and x.
    colors.permission.read = "#4dd0e1";
    colors.permission.write = "#ffb300";
    colors.permission.exec = "#00e676";
    # The setuid, setgid and sticky letters: s, S, t and T.
    colors.permission.exec-sticky = "#ff4fd8";
    # Each "-" in the permission column. The history suggestion colour of
    # common/.config/oh-my-zsh/custom/themes/zsh_theme.
    colors.permission.no-access = "#6b5b95";
    # The cpu_start, cpu_mid and cpu_end colours of
    # common/.config/btop/themes/account.theme.
    colors.size = {
      # B and KB.
      small = "#00e676";
      # MB.
      medium = "#b84dff";
      # GB and larger.
      large = "#ff2447";
    };
  };
}
