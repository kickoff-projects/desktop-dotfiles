# home-manager module.
# The hyprlock lock screen, with colours from common/palettes/rainbow/hyprlock.nix,
# and hypridle, which locks the screen before suspend and hibernate.
# common/home.nix imports this module.
{ lib, ... }:

let
  p = import ../../../common/palettes/rainbow/hyprlock.nix;
in
{
  programs.hyprlock = {
    enable = true;
    settings = lib.mkDefault {
      general.hide_cursor = true;

      background = [
        { color = "rgb(${p.background})"; }
      ];

      label = [
        {
          text = "$TIME";
          color = "rgb(${p.foreground})";
          font_size = 64;
          position = "0, 120";
          halign = "center";
          valign = "center";
        }
      ];

      input-field = [
        {
          size = "300, 50";
          outline_thickness = 2;
          outer_color = "rgb(${p.border})";
          inner_color = "rgb(${p.background})";
          font_color = "rgb(${p.foreground})";
          check_color = "rgb(${p.foreground})";
          fail_color = "rgb(${p.fail})";
          placeholder_text = "";
          position = "0, 0";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  # No idle timer. loginctl lock-session runs lock_cmd. pidof stops a second
  # hyprlock when the screen is already locked.
  services.hypridle = {
    enable = true;
    settings.general = {
      lock_cmd = "pidof hyprlock || hyprlock";
      before_sleep_cmd = "loginctl lock-session";
    };
  };
}
