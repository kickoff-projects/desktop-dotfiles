{ lib, ... }:

# The server account. It takes hosts/server/setup.nix and the modules below.
# The palettes in common/palettes/red/ replace the rainbow colours of foot,
# kakoune and dolphin.
let
  renderFootColors = import ../../common/renders/render-foot-colors.nix;
  renderKak = import ../../common/renders/render-kak.nix;
  renderDolphin = import ../../common/renders/render-dolphin.nix;
in
{
  imports = [
    ../../system/terminal/cli-tools.nix
    ../../system/terminal/lsd.nix
    ../../system/dev/uv.nix
    ../../system/dev/claude-code.nix
    ../../system/apps/feh.nix
  ];

  xdg.configFile."foot/colors.ini".text =
    lib.mkForce (renderFootColors { p = import ../../common/palettes/red/foot.nix; });

  xdg.configFile."kak/colors/account.kak".text =
    lib.mkForce (renderKak { p = import ../../common/palettes/red/kak.nix; });

  # The file name stays dolphin-rainbow, because dolphinrc in
  # system/apps/dolphin.nix names that scheme.
  xdg.dataFile."color-schemes/dolphin-rainbow.colors".text =
    lib.mkForce (renderDolphin { p = import ../../common/palettes/red/dolphin.nix; });

  # Red shades for system/terminal/lsd.nix. The write permission is yellow and
  # the execute permission is green, as signals.
  programs.lsd.colors = lib.mkForce {
    user = "#ff6666";
    group = "#bf8f8f";
    permission = {
      read = "#ff7d7d";
      write = "#ffeb3b";
      exec = "#4caf50";
      exec-sticky = "#ff3b14";
      no-access = "#a05a5a";
    };
    # The age of the file: less than an hour, less than a day, and older.
    date = {
      hour-old = "#ffe0e0";
      day-old = "#ffb0b0";
      older = "#bf8f8f";
    };
    size = {
      none = "#a05a5a";
      small = "#ffb0b0";
      medium = "#ff7d7d";
      large = "#ff2b2b";
    };
    tree-edge = "#a05a5a";
  };
}
