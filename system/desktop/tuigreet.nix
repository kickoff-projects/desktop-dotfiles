# NixOS module.
# The tuigreet login screen on greetd, with colours from
# common/palettes/rainbow/regreet.nix.
# common/system.nix and hosts/server import this module. hosts/server
# replaces console.colors with a red list.
{ lib, pkgs, ... }:

let
  p = import ../../common/palettes/rainbow/regreet.nix;

  # The console colour of each part of the screen. "black" and "magenta" get
  # their hex values from console.colors. tuigreet draws a button as black text
  # on the button colour, so a black button is not visible.
  theme = lib.concatStringsSep ";" [
    "container=black"
    "text=magenta"
    "prompt=magenta"
    "input=magenta"
    "action=magenta"
    "border=black"
    "title=magenta"
    "button=magenta"
  ];
in
{
  services.greetd = {
    enable = true;
    # Connect greetd to tty1 and keep systemd status lines off the login screen.
    useTextGreeter = true;
    # "--remember" fills in the last user name. "--asterisks" shows one "*" for
    # each password character. "--width" is the width of the centred login box.
    # The text starts at the left edge of the box, so a narrow box puts the text
    # near the middle of the screen.
    settings.default_session.command =
      "${lib.getExe pkgs.tuigreet} --remember --asterisks --width 32 --theme ${lib.escapeShellArg theme}";
  };

  # Colours 0 to 15 of every text console. The console shows bold text in the
  # bright colour, 8 places higher. Blue and magenta thus occur in both rows.
  console.colors = [
    p.background "aa0000" "00aa00" "aa5500" p.border p.foreground "00aaaa" "aaaaaa"
    "555555" "ff5555" "55ff55" "ffff55" p.border p.foreground "55ffff" "ffffff"
  ];
}
