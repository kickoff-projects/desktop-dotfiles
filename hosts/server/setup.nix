{ config, lib, pkgs, inputs, hostDir, expectedHostName, ... }:

# The server copy of common/home.nix. homeFor uses this file in place of
# common/home.nix for the server account. The import list leaves out spotify
# and freecad.
let
  configFilesOf = import ../../common/config-files.nix { inherit lib; };

  # The common/.config entries that the server uses. No other hypr/ file
  # reaches the server. The waybar config runs the two hypr/scripts files.
  serverPrefixes = [
    "btop/"
    "kak/"
    "oh-my-zsh/"
    "rofi/"
    "waybar/"
    "nixpkgs/"
    "hypr/scripts/waybar-protonvpn.sh"
    "hypr/scripts/waybar-microphone.sh"
  ];
  commonFiles = lib.filterAttrs
    (key: _: lib.any (prefix: lib.hasPrefix prefix key) serverPrefixes)
    (configFilesOf ../../common/.config);
in
{
  imports = [
    ../../system/apps/dolphin.nix
    ../../system/apps/discord.nix
    ../../system/apps/libreoffice.nix
    ../../system/apps/browser/zen.nix

    ../../system/desktop/theme.nix
    ../../system/desktop/media-keys.nix
    ../../system/desktop/rofi/home.nix

    ../../system/terminal/btop.nix
    ../../system/terminal/network-tools.nix
    ../../system/terminal/kakoune/home.nix
    ../../system/terminal/foot/home.nix

    ../../system/dev/qemu.nix
    ../../system/dev/git/home.nix
    ../../system/dev/direnv.nix
  ];

  # Please read the comment before changing.
  home.stateVersion = "24.11";

  # Stops a switch to a "<user>@<host>" target of another machine. Read the
  # same test in common/home.nix.
  home.activation.checkHostName =
    lib.hm.dag.entryBefore [ "writeBoundary" ] ''
      actualHostName=$(cat /etc/hostname 2>/dev/null || true)
      if [ "$actualHostName" != "${expectedHostName}" ]; then
        echo "This home-manager configuration is for \"${expectedHostName}\", but this machine's /etc/hostname is \"$actualHostName\". Switch to the matching \"<user>@<host>\" flake target for this machine instead." >&2
        exit 1
      fi
    '';

  # The three file layers: the serverPrefixes entries of common/.config, then
  # hosts/server/.config, then users/<name>/.config. For the same path, the
  # layer on the right wins.
  xdg.configFile =
       commonFiles
    // configFilesOf (hostDir + "/.config")
    // configFilesOf (../../users + "/${config.home.username}/.config");

  programs.home-manager.enable = true;
}
