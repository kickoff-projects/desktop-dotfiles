# NixOS module.
# The ReGreet login screen on greetd, with colours from
# common/palettes/rainbow/regreet.nix.
# No layer imports this module. Import this module or tuigreet.nix, not both.
{ lib, pkgs, ... }:

let
  p = import ../../common/palettes/rainbow/regreet.nix;
in
{
  services.displayManager.regreet = {
    enable = true;
    settings.GTK.application_prefer_dark_theme = true;
    # Use the last user and session, and go directly to the password prompt.
    settings.skip_selection = true;

    # The XCursor version of the rose-pine cursor. GTK cannot read hyprcursor files.
    cursorTheme.package = pkgs.rose-pine-cursor;
    cursorTheme.name = "BreezeX-RosePine-Linux";

    font.package = pkgs.nerd-fonts.fira-code;
    font.name = "FiraCode Nerd Font";

    # GTK4 CSS on top of the Adwaita theme.
    # These rules win over every theme rule, also over theme rules with more specific selectors.
    extraCss = lib.mkDefault ''
      window, .background {
        background-color: #${p.background};
        color: #${p.foreground};
      }

      /* The outline of the login box and of the message box. */
      frame {
        border-color: #${p.background};
      }

      /* The theme paints buttons with a gradient image. "none" removes it in all states. */
      entry, button {
        border: none;
        background-color: #${p.background};
        background-image: none;
        box-shadow: 0 0 6px 1px #${p.border};
        color: #${p.foreground};
        outline: none;
      }

      /* The focused field or button gets a larger shadow. */
      entry:focus-within, button:focus-visible {
        box-shadow: 0 0 12px 3px #${p.border};
      }

      /* The eye icon of the password field. */
      entry > image {
        color: #${p.foreground};
      }

      entry > text > selection {
        background-color: #${p.border};
        color: #${p.background};
      }

      /* The lists of the user and session selectors. */
      popover > contents, popover > arrow {
        background-color: #${p.background};
      }

      popover modelbutton:hover, popover modelbutton:selected {
        background-color: #${p.border};
        color: #${p.background};
      }

      infobar > revealer > box {
        border-bottom-color: #${p.background};
        background-color: #${p.background};
      }

      infobar.error > revealer > box {
        background-color: #${p.fail};
        color: #${p.background};
      }
    '';
  };
}
