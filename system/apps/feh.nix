# home-manager module.
# The feh image viewer, with a black background. users/nansus/home.nix and
# users/server/home.nix import this module.
{ ... }:

{
  programs.feh = {
    enable = true;
    # The feh package starts with --theme=feh, so this theme always applies.
    # The background also shows behind transparent parts of an image.
    themes.feh = [ "--image-bg" "black" ];
  };
}
