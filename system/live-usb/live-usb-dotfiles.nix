# NixOS module.
# The foot, kakoune and fastfetch files of the live image, in /etc.
# hosts/live-usb imports this module. The image has no home-manager.
{ ... }:

let
  footPalette = import ../../common/palettes/red/foot.nix;
  kakPalette = import ../../common/palettes/red/kak.nix;
  renderKak = import ../../common/renders/render-kak-legacy.nix;
  renderFootColors = import ../../common/renders/render-foot-colors.nix;
  liveConfig = ../../hosts/live-usb/.config;
in
{
  # fastfetch config for the live environment; /etc/xdg is on fastfetch's search path
  environment.etc."xdg/fastfetch/config.jsonc".source = liveConfig + "/fastfetch/config.jsonc";
  environment.etc."xdg/fastfetch/moved_chesire_cat_with_text".source = ../../common/.config/fastfetch/moved_chesire_cat_with_text;

  # A red theme for foot and kakoune. Nix generates both from
  # common/palettes/red/, with the same method as the theme modules in
  # system/terminal/.
  # This image has no home-manager, so environment.etc.text takes the place
  # of mkForce.
  # The kak theme comes from render-kak-legacy.nix. The red kak palette matches
  # that body, and it declares none of the values baseAD06 to baseAD15 that
  # the live render-kak.nix needs.
  # kakrc is the shared file, like the file of every other account.
  environment.etc."xdg/foot/foot.ini".source = liveConfig + "/foot/foot.ini";
  environment.etc."xdg/foot/colors.ini".text = renderFootColors { p = footPalette; };
  environment.etc."kak/kakrc".source = ../../common/.config/kak/kakrc;
  environment.etc."kak/colors/account.kak".text =
    renderKak { p = kakPalette; } + ''
      # The shared kakrc uses these faces in modelinefmt and in its nix
      # highlighter hook. Nix adds them after the frozen body of
      # render-kak-legacy.nix.
      # This palette is red only, so base0A is its light red accent, and not
      # a violet. base09 and base08 are its deep red and its orange red.
      # They take the place of baseAD06 and baseAD10 in the template.
      set-face global kak_mode_info "%opt{base0A}+i"
      set-face global violet "%opt{base0A}"
      set-face global row_color "%opt{base09}"
      set-face global nix_interp "%opt{base08}"
      # modelinefmt uses this face for the count of 2 or more selections.
      set-face global cursors_count_multi "%opt{base08}"
    '';
  environment.variables.KAKOUNE_CONFIG_DIR = "/etc/kak";
}
