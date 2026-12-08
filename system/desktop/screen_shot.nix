# NixOS module.
# Screenshot and colour-picker tools for hyprland. common/system.nix imports
# this module. The binds live in common/.config/hypr/UserConfigs/Keybinds.lua.
{pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    grimblast
    hyprshot
    hyprpicker
  ];
}
