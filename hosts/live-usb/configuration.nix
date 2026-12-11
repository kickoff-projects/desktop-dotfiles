{ lib, pkgs, ... }:

{
  # The programs of the live environment. This image has no hyprland and no
  # waybar.
  imports = [
    ../../system/live-usb/tools.nix
    ../../system/live-usb/live-usb-dotfiles.nix
    ../../system/base/networking.nix
    ../../system/terminal/kakoune/nixos.nix
    ../../system/terminal/foot/nixos.nix
    ../../system/terminal/zsh.nix
    ../../system/terminal/fastfetch.nix
    ../../system/security/proton-vpn/nixos.nix
  ];

  # ISO / USB image settings
  isoImage = {
    volumeID = lib.mkForce "nixos-live";
    makeEfiBootable = true;
    makeUsbBootable = true;
    squashfsCompression = "lz4";
  };
  image.fileName = lib.mkForce "nixos-live.iso";

  networking.hostName = "hassus";

  services.gvfs.enable = false;

  time.timeZone = "Europe/Berlin";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.root.password = "";
  users.defaultUserShell = pkgs.zsh;

  system.stateVersion = "24.11";
}
