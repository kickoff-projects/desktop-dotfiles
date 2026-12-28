# home-manager module.
# The starlit theme: waybar, rofi, btop, fastfetch, hyprland, wallpaper and
# kakoune. No layer imports this module. To use the theme, import this file in
# users/<user>/home.nix.
{ lib, ... }:

let
  configFilesOf = import ../../config-files.nix { inherit lib; };
  palette = import ../../palettes/neon_rainbow/kak.nix;
  renderKak = import ../../renders/render-kak-legacy.nix;
in
{
  # mkForce makes each theme file win over the .config layers and the
  # generated files.
  xdg.configFile = lib.mapAttrs (_: lib.mkForce) (configFilesOf ./.config) // {
    # The lines after the template replace some of its faces, because the last
    # set-face line wins in Kakoune.
    "kak/colors/account.kak".text = lib.mkForce (renderKak { p = palette; } + ''
      # A magenta cursor and a yellow selection.
      set-face global PrimaryCursor "%opt{base00},%opt{baseAD02}+b"
      set-face global PrimaryCursorEol "%opt{base00},%opt{baseAD02}"
      set-face global LineNumberCursor "%opt{baseAD02},%opt{base00}+b"
      # The secondary cursors use violet, so they look different from the
      # primary cursor.
      set-face global SecondaryCursor "%opt{base00},%opt{base0E}"
      set-face global SecondaryCursorEol "%opt{base00},%opt{base0E}"
      # The secondary selection has a dark background, so you can tell the two
      # selections apart.
      set-face global PrimarySelection "%opt{base0A}"
      set-face global SecondarySelection "%opt{base0A},%opt{base02}"
      # common/.config/kak/kakrc uses these faces. render-kak-legacy.nix does
      # not set them. base0E is violet, base09 is orange and base08 is red.
      set-face global kak_mode_info "%opt{base0E}+i"
      set-face global violet "%opt{base0E}"
      set-face global row_color "%opt{base09}"
      set-face global nix_interp "%opt{base08}"
      # modelinefmt uses this face for the count of 2 or more selections.
      set-face global cursors_count_multi "%opt{base08}"
    '');
  };
}
