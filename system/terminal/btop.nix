# home-manager module.
# btop with the gpu0 box, and the first copy of its config.
# common/home.nix and hosts/server/setup.nix import this module.
{ lib, pkgs, ... }:

{
  # cudaSupport adds only the autoAddDriverRunpath hook of nixpkgs. It
  # adds no CUDA package. The hook puts /run/opengl-driver/lib on the
  # runpath of btop. btop can then open libnvidia-ml.so.1 and fill the
  # gpu0 box.
  home.packages = [ (pkgs.btop.override { cudaSupport = true; }) ];

  # btop writes its own config file at exit, so that file cannot live in
  # the read-only /nix/store copy of .config. This script copies
  # btop.conf.in on the first run. It copies the file again when the
  # current btop.conf names a color_theme that does not exist. Without the
  # second copy, btop keeps its built-in default theme and prints nothing.
  # A bare theme name is a name that btop finds in ~/.config/btop/themes,
  # so this script looks there. Only a missing theme starts a new copy.
  home.activation.seedBtopConfig =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      btopConfIn="$HOME/.config/btop/btop.conf.in"
      btopConf="$HOME/.config/btop/btop.conf"
      if [ -f "$btopConfIn" ]; then
        existingTheme=$(sed -n 's/^color_theme[[:space:]]*=[[:space:]]*"\(.*\)"/\1/p' "$btopConf" 2>/dev/null)
        expandedTheme="''${existingTheme/#\~/$HOME}"
        case "$expandedTheme" in
          /*) ;;
          Default|TTY) expandedTheme="$btopConfIn" ;;
          *) expandedTheme="$HOME/.config/btop/themes/$expandedTheme" ;;
        esac
        if [ ! -f "$btopConf" ] || { [ -n "$existingTheme" ] && [ ! -f "$expandedTheme" ]; }; then
          run install -m644 "$btopConfIn" "$btopConf"
        fi
      fi
    '';
}
