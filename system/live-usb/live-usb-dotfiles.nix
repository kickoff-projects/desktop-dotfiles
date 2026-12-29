# NixOS module.
# The foot, kakoune and fastfetch files of the live image, in /etc, and the
# red colours of its text consoles.
# hosts/live-usb imports this module. The image has no home-manager.
{ ... }:

let
  footPalette = import ../../common/palettes/red/foot.nix;
  kakPalette = import ../../common/palettes/red/kak.nix;
  renderKak = import ../../common/renders/render-kak.nix;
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
  # kakrc is the shared file, like the file of every other account.
  environment.etc."xdg/foot/foot.ini".source = liveConfig + "/foot/foot.ini";
  environment.etc."xdg/foot/colors.ini".text = renderFootColors { p = footPalette; };
  environment.etc."kak/kakrc".source = ../../common/.config/kak/kakrc;
  environment.etc."kak/colors/account.kak".text = renderKak { p = kakPalette; };
  environment.variables.KAKOUNE_CONFIG_DIR = "/etc/kak";

  # The kernel command line sets these colours, so they apply from boot. htop,
  # fastfetch and kakoune take them on a text console.
  console.colors = footPalette.console;
}
