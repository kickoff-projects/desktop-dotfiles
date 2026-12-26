{ config, lib, pkgs, inputs, hostDir, expectedHostName, ... }:

# Home-manager settings that every account on desktop and laptop shares.
# homeFor in flake.nix joins this file with users/<name>/home.nix.
let
  configFilesOf = import ./config-files.nix { inherit lib; };
in
{
  # One module per program, shared by every account. An account module comes
  # from users/<name>/home.nix.
  imports = [
    ../system/apps/dolphin.nix
    ../system/apps/discord.nix
    ../system/apps/spotify.nix
    ../system/apps/freecad.nix
    ../system/apps/libreoffice.nix
    ../system/apps/browser/zen.nix

    ../system/desktop/theme.nix
    ../system/desktop/media-keys.nix
    ../system/desktop/rofi/home.nix
    ../system/desktop/hyprlock/home.nix

    ../system/terminal/btop.nix
    ../system/terminal/network-tools.nix
    ../system/terminal/kakoune/home.nix
    ../system/terminal/foot/home.nix

    ../system/dev/qemu.nix
    ../system/dev/git/home.nix
    ../system/dev/direnv.nix
  ];

  # Please read the comment before changing.
  home.stateVersion = "24.11";

  # This test stops a switch to the "<user>@<host>" target of another machine.
  # It compares /etc/hostname with the host of the target. It runs before
  # writeBoundary, so a wrong target changes no file.
  home.activation.checkHostName =
    lib.hm.dag.entryBefore [ "writeBoundary" ] ''
      actualHostName=$(cat /etc/hostname 2>/dev/null || true)
      if [ "$actualHostName" != "${expectedHostName}" ]; then
        echo "This home-manager configuration is for \"${expectedHostName}\", but this machine's /etc/hostname is \"$actualHostName\". Switch to the matching \"<user>@<host>\" flake target for this machine instead." >&2
        exit 1
      fi
    '';

  # The three file layers: common/.config, then hostDir/.config, then
  # users/<name>/.config. For the same path, the layer on the right wins. A
  # real file in a layer also replaces a generated entry of a system/ module.
  xdg.configFile =
       configFilesOf ./.config
    // configFilesOf (hostDir + "/.config")
    // configFilesOf (../users + "/${config.home.username}/.config");

  programs.home-manager.enable = true;
}
