{ config, pkgs, lib, inputs, ... }:

# This file holds the NixOS modules and settings that desktop and laptop
# share. The configuration.nix file of each host adds its hardware, its locale
# and its own differences. hosts/server does not import this file.
{
  imports = [
    ../system/base/boot.nix
    ../system/base/unfree_software.nix
    ../system/base/fonts.nix
    ../system/base/networking.nix
    ../system/base/pipewire.nix
    ../system/base/system-tools.nix
    ../system/base/journald.nix
    ../system/base/users/nansus.nix
    ../system/base/users/work_user.nix

    ../system/desktop/hyprland.nix
    ../system/desktop/waybar.nix
    ../system/desktop/rofi/nixos.nix
    ../system/desktop/wallpaper.nix
    ../system/desktop/screen_shot.nix
    ../system/desktop/tuigreet.nix
    #../system/desktop/regreet.nix
    ../system/desktop/hyprlock/nixos.nix
    ../system/desktop/nm-applet.nix
    ../system/desktop/cursor.nix

    ../system/terminal/kakoune/nixos.nix
    ../system/terminal/foot/nixos.nix
    ../system/terminal/zsh.nix
    ../system/terminal/fastfetch.nix

    ../system/dev/git/nixos.nix

    ../system/hardware/opengl.nix
    ../system/hardware/bluetooth.nix
    ../system/hardware/brightness.nix

    ../system/apps/thunar.nix
    ../system/apps/browser/firefox.nix
    ../system/apps/image.nix

    ../system/games/steam.nix
    ../system/games/gamemode.nix

    ../system/security/automount.nix
    ../system/security/firewall.nix
    ../system/security/openvpn.nix
    ../system/security/tailscale.nix
    ../system/security/proton-vpn/nixos.nix
  ];

  # Enable experimental features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Did you read the comment?
  system.stateVersion = "24.11";
}
