# NixOS module.
# The GDM display manager and login screen.
# common/system.nix and hosts/server import this module.
{pkgs, ...}:

{

  # You may change gnome lockscreen to something else, but think of it as the
  # same type of effect as with the The Garden of Earthly delights, bland exterior
  # to contrast the colorful interior.

  # Enable gnome based lockscreen
  services.displayManager = {
     enable = true;
     gdm.enable = true;

  };

}
