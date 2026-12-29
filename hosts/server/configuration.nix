{ config, pkgs, lib, inputs, ... }:

# The server takes nothing from common/system.nix. It imports single modules
# from system/.
{
  imports =
    [
      # ---- Hardware ----
      ./hardware.nix

      # ---- Base ----
      ../../system/base/boot.nix
      ../../system/base/unfree_software.nix
      ../../system/base/fonts.nix
      ../../system/base/networking.nix
      ../../system/base/pipewire.nix
      ../../system/base/system-tools.nix
      ../../system/base/journald.nix
      ../../system/base/users/server.nix
      ../../system/base/locale/Finnish_locale.nix

      # ---- Desktop ----
      # Runs sway, not hyprland - a headless/minimal box, no blur, shadows or
      # window animations by design. See .config/sway/{config,colors}.
      ../../system/desktop/sway.nix
      ../../system/desktop/waybar.nix
      ../../system/desktop/rofi/nixos.nix
      ../../system/desktop/tuigreet.nix
      #../../system/desktop/regreet.nix
      ../../system/desktop/nm-applet.nix

      # ---- Terminal ----
      ../../system/terminal/kakoune/nixos.nix
      ../../system/terminal/foot/nixos.nix
      ../../system/terminal/zsh.nix

      # ---- Dev ----
      ../../system/dev/git/nixos.nix

      # ---- Apps ----
      ../../system/apps/thunar.nix
      ../../system/apps/browser/firefox.nix
      ../../system/apps/image.nix

      # ---- hardware ----
      ../../system/hardware/opengl.nix
      ../../system/hardware/nvidia_proprietary.nix

      # ---- Security ----
      ../../system/security/automount.nix
      ../../system/security/firewall.nix
      ../../system/security/openvpn.nix
      ../../system/security/tailscale.nix
      ../../system/security/proton-vpn/nixos.nix
      #../../system/security/sshd.nix
     ];

  # Enable experimental features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Did you read the comment?
  system.stateVersion = "24.11";

  # Define hostname
  networking.hostName = "NixOS-Server";

  # The red colours of the text consoles and of the tuigreet login screen.
  # mkForce replaces the list of system/desktop/tuigreet.nix. Without it, Nix
  # joins both lists.
  console.colors = lib.mkForce (import ../../common/palettes/red/foot.nix).console;

}
