# home-manager module.
# Dolphin with the Breeze style and its own dolphin-rainbow color scheme from
# common/palettes/rainbow/dolphin.nix, plus the kdeglobals baseline file.
# common/home.nix and hosts/server/setup.nix import this module.
{ lib, pkgs, ... }:

let
  palette = import ../../common/palettes/rainbow/dolphin.nix;
  renderDolphin = import ../../common/renders/render-dolphin.nix;

  # The KDE platform theme and the Breeze style. The platform theme reads the
  # icon theme and the baseline palette from ~/.config/kdeglobals.
  platformTheme = pkgs.kdePackages.plasma-integration;
  style = pkgs.kdePackages.breeze;

  # The KDE file manager with that pair bound to it.
  #
  # QT_QPA_PLATFORMTHEME must be the lower case "kde". That is the one key
  # that kdeplatformtheme.json declares, and the plugin loads under no other
  # spelling. The value reaches dolphin alone, so every other Qt application
  # keeps the qt6ct platform theme of ~/.config/qt6ct/qt6ct.conf.
  #
  # QT_STYLE_OVERRIDE reaches QApplicationPrivate::init before the style hint
  # of a platform theme, so breeze wins for dolphin.
  #
  # QT_PLUGIN_PATH carries both plugins. Qt searches no profile directory for
  # them, so without this prefix neither one loads.
  #
  # The desktop file of dolphin holds "Exec=dolphin %u", a bare name. A launch
  # from a file dialog or from xdg-open therefore also reaches this wrapper.
  dolphin = pkgs.symlinkJoin {
    name = "dolphin-kde";
    paths = [ pkgs.kdePackages.dolphin ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/dolphin \
        --set QT_QPA_PLATFORMTHEME kde \
        --set QT_STYLE_OVERRIDE breeze \
        --prefix QT_PLUGIN_PATH : ${platformTheme}/lib/qt-6/plugins \
        --prefix QT_PLUGIN_PATH : ${style}/lib/qt-6/plugins
    '';
  };
in
{
  # The KDE file manager, for every account. common/home.nix and
  # hosts/server/setup.nix import this module. thunar is the other file
  # manager, in system/apps/thunar.nix.
  #
  # The second package holds the default colour scheme of dolphin. It appears
  # as ~/.nix-profile/etc/xdg/dolphinrc, which is in XDG_CONFIG_DIRS. KConfig
  # reads it as defaults under ~/.config/dolphinrc, so dolphin keeps its own
  # settings file writable. A scheme picked in the "Window Color Scheme" menu
  # goes to ~/.config/dolphinrc and overrides this default.
  home.packages = [
    dolphin
    (pkgs.writeTextDir "etc/xdg/dolphinrc" ''
      [UiSettings]
      ColorScheme=dolphin-rainbow
    '')
  ];

  # The complete colour scheme of dolphin. KColorSchemeManager loads it at
  # startup through UiSettings/ColorScheme of dolphinrc.
  xdg.dataFile."color-schemes/dolphin-rainbow.colors".text =
    lib.mkDefault (renderDolphin { p = palette; });

  # The baseline file of every KDE Frameworks application. It holds no
  # dolphin colours.
  xdg.configFile."kdeglobals".text =
    lib.mkDefault (import ../../common/renders/render-kdeglobals.nix);
}
