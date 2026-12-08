{pkgs, ... }:

{
  #Enable Hyprland
  programs.hyprland = {
     enable = true;
     xwayland.enable = true;
     # hl.animation refuses a speed above 100 (10 s). This patch raises the
     # limit to 1000, so borderangle in Animations.lua can use 360 (36 s per
     # turn). The patch builds Hyprland locally, without the binary cache.
     # --replace-fail stops the build if a new Hyprland changes this line.
     package = pkgs.hyprland.overrideAttrs (old: {
       postPatch = (old.postPatch or "") + ''
         substituteInPlace src/config/lua/bindings/LuaBindingsConfigRules.cpp \
           --replace-fail "speedParser(0.F, 0.F, 100.F)" "speedParser(0.F, 0.F, 1000.F)"
       '';
     });

  };

environment.systemPackages = with pkgs; [
     # Hyprland related software
     # that I tend to utilize as
     # "base" for hyprland system
     # always, choose yourself ig
#     kitty
     waybar
     hyprpaper
#     wpaperd
#     mpvpaper
     swaybg
     awww
     nerdfetch
     rofi
     brightnessctl
     fastfetch
     wallust
  ];
  
}
