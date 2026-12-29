# home-manager module.
# A dark GTK theme and Qt theme, and the colours of the blueman device list.
# common/home.nix and hosts/server/setup.nix import this module.
{ lib, pkgs, ... }:

let
  # The colours of the blueman device list.
  p = import ../../common/palettes/rainbow/foot.nix;

  # Nix writes this text to both qt5ct.conf and qt6ct.conf below. Qt5
  # applications and Qt6 applications therefore always get the same style.
  qtctConf = ''
    [Appearance]
    style=adwaita-dark
    icon_theme=Papirus-Dark
    standard_dialogs=default
    custom_palette=false
  '';
in
{
  # The option qt.style.package below covers the Qt5 plugin only. Qt6
  # applications need the Qt6 build of the same style. Without it, they
  # use the light Fusion style.
  home.packages = [ pkgs.adwaita-qt6 ];

  # Some applications draw their own window parts: file dialogs,
  # libreoffice, thunar, dolphin and firefox. These options keep them dark.
  # Without the options, they show a light dialog over a dark desktop.
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    # Some applications ask the toolkit for a preference, and do not read
    # the theme name. Most GTK3 and GTK4 applications do this. They need
    # this setting too.
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
    # Every GTK3 application loads this CSS, also waybar. The rules therefore
    # name only the device list of blueman.
    gtk3.extraCss = lib.mkDefault ''
      #ManagerDeviceList {
        background-color: #${p.background};
        color: #${p.bright7};
      }

      #ManagerDeviceList:selected {
        background-color: #${p.regular4};
        color: #${p.background};
      }
    '';
    # GTK4 applications and libadwaita applications ignore a theme name.
    # They read the dark preference from the setting above and from the
    # portal, which is dconf below. There is therefore no theme for
    # gtk4.theme.
    # This line sets the value, so home-manager prints no warning about the
    # default.
    gtk4.theme = null;
  };

  # The same preference over DBus. Some programs ask the xdg settings
  # portal instead: the "follow system theme" option of firefox, and
  # electron applications.
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  # platformTheme is "qtct", and not "gtk3". On desktop and laptop, the
  # file ENV-Variables.lua exports QT_QPA_PLATFORMTHEME=qt6ct for every
  # account. An env line in hyprland wins over the line that home-manager
  # sets. The server has no such file and takes the home-manager line.
  qt = {
    enable = true;
    platformTheme.name = "qtct";
    style = {
      name = "adwaita-dark";
      package = pkgs.adwaita-qt;
    };
  };

  # The qt module of home-manager with platformTheme "qtct" installs
  # qt5ct and qt6ct, and it exports the env vars. It writes no config
  # file, so Qt applications start on the light default of qt6ct.
  # These two files make those applications dark. Both files hold the
  # same qtctConf text, so Qt5 and Qt6 applications keep the same style.
  # These files are read-only from the store. They are not copies like
  # btop.conf, because the only writer is the settings GUI of qt6ct.
  # The style lives here so that nobody edits it by hand.
  xdg.configFile."qt5ct/qt5ct.conf".text = lib.mkDefault qtctConf;
  xdg.configFile."qt6ct/qt6ct.conf".text = lib.mkDefault qtctConf;
}
