# home-manager module.
# The zen settings: extensions, layout, theme, search engine and keybinds.
# zen.nix imports this module, so every account with zen gets it.
#
# Close zen before a switch. The buttons, the theme and the keybinds are
# written into the profile, and an open zen blocks this.
{ ... }:

let
  # slug is the name of the extension in its addons.mozilla.org address.
  # normal_installed installs the extension, and the user can disable it.
  extension = slug: {
    installation_mode = "normal_installed";
    private_browsing = true;
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
  };

  # The values that all three theme colors share. floating lets you move each
  # dot in the color picker alone. Zen uses the lightness of the first color
  # for the color picker, and 100 is full brightness.
  themeColor = color: color // {
    algorithm = "floating";
    type = "explicit-lightness";
    lightness = 20;
  };
in
{
  programs.zen-browser = {
    # Each name is the ID of the extension.
    policies.ExtensionSettings = {
      "uBlock0@raymondhill.net" = extension "ublock-origin";
      "jid1-MnnxcxisBPnSXQ@jetpack" = extension "privacy-badger17";
      "addon@darkreader.org" = extension "darkreader";
      "sponsorBlocker@ajay.app" = extension "sponsorblock";
    };

    # ~/.config/zen/default
    profiles.default = {
      # Zen reads these values again at each start.
      settings = {
        "zen.tabs.vertical.right-side" = true;
        "zen.view.compact.enable-at-startup" = true;
        "zen.view.use-single-toolbar" = true;
        "zen.view.sidebar-expanded" = true;
        # 0 is dark, 1 is light and 2 follows the system.
        "zen.view.window.scheme" = 0;
        # The same values as above, for websites.
        "layout.css.prefers-color-scheme.content-override" = 0;
        # Alt and a click open a link in a glance window.
        "zen.glance.activation-modifiers" = "alt";
        "zen.welcome-screen.seen" = true;
        "browser.translations.automaticallyPopup" = false;
      };

      # nav-bar is the toolbar with the URL bar. The order here is the order
      # on the toolbar.
      extensionButtons."nav-bar" = [
        "uBlock0@raymondhill.net"
        "jid1-MnnxcxisBPnSXQ@jetpack"
        "addon@darkreader.org"
        "sponsorBlocker@ajay.app"
      ];

      # Zen names its first space "Space". The module finds that space by this
      # name. Another name makes a second space.
      spaces."  :3".theme = {
        # The maximum of zen.
        opacity = 0.7;
        texture = 0.0;
        # The module colors of users/nansus/.config/waybar/colors.css.
        # position is the place of the dot in the color picker of zen.
        colors = map themeColor [
          # GPU, #fb008f.
          { red = 251; green = 0; blue = 143; position = { x = 175; y = 170; }; primary = true; }
          # CPU, #b84dff.
          { red = 184; green = 77; blue = 255; position = { x = 178; y = 116; }; primary = false; }
          # Memory, #0a9dff. It fades in toward the bottom of the window.
          { red = 10; green = 157; blue = 255; position = { x = 165; y = 169; }; primary = false; }
        ];
      };

      search = {
        # DuckDuckGo.
        default = "ddg";
        privateDefault = "ddg";
        # Zen writes its own search file, and this option replaces it.
        force = true;
      };

      # The default keybinds of zen 1.28b, except Alt+N, Alt+G, Alt+X, Alt+C and
      # Alt+A. Change a line to change a key.
      # accel is Ctrl. key is a character, and keycode is a named key.
      # Add disabled = true to turn a key off. If you delete a line, zen keeps
      # the last value of that key. The commented lines have no default key.
      #
      # Hyprland and sway take these keys before zen gets them: Alt+L,
      # Ctrl+Shift+F, Ctrl+Shift+X, Ctrl+Shift+A and Ctrl+Shift+S.
      keyboardShortcuts = [
        # Compact mode and sidebars.
        { id = "zen-compact-mode-toggle"; key = "S"; modifiers = { accel = true; }; }
        { id = "zen-compact-mode-show-sidebar"; key = "S"; modifiers = { accel = true; alt = true; }; }
        # { id = "zen-toggle-sidebar"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "zen-library-toggle"; key = "L"; modifiers = { alt = true; shift = true; }; }
        { id = "toggleSidebarKb"; key = "Z"; modifiers = { control = true; alt = true; }; }
        { id = "viewGenaiChatSidebarKb"; key = "X"; modifiers = { accel = true; alt = true; }; }

        # Spaces.
        { id = "zen-workspace-switch-1"; key = "1"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-2"; key = "2"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-3"; key = "3"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-4"; key = "4"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-5"; key = "5"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-6"; key = "6"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-7"; key = "7"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-8"; key = "8"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-9"; key = "9"; modifiers = { alt = true; }; }
        { id = "zen-workspace-switch-10"; key = "0"; modifiers = { alt = true; }; }
        { id = "zen-workspace-forward"; keycode = "VK_RIGHT"; modifiers = { accel = true; alt = true; }; }
        { id = "zen-workspace-backward"; keycode = "VK_LEFT"; modifiers = { accel = true; alt = true; }; }
        # { id = "zen-workspace-create"; key = ""; modifiers = { accel = true; alt = true; }; }

        # Split view and glance.
        { id = "zen-split-view-grid"; key = "G"; modifiers = { accel = true; alt = true; }; }
        { id = "zen-split-view-vertical"; key = "V"; modifiers = { accel = true; alt = true; }; }
        { id = "zen-split-view-horizontal"; key = "H"; modifiers = { accel = true; alt = true; }; }
        { id = "zen-split-view-unsplit"; key = "U"; modifiers = { accel = true; alt = true; }; }
        { id = "zen-new-empty-split-view"; key = "*"; modifiers = { accel = true; shift = true; }; }
        { id = "zen-glance-expand"; key = "O"; modifiers = { accel = true; }; }

        # Tabs. The first nine space keys above use the same keys as the tab
        # numbers here.
        { id = "key_newNavigatorTab"; key = "T"; modifiers = { accel = true; }; }
        { id = "key_close"; key = "W"; modifiers = { accel = true; }; }
        { id = "key_restoreLastClosedTabOrWindowOrSession"; key = "T"; modifiers = { accel = true; shift = true; }; }
        # { id = "key_undoCloseTab"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "zen-close-all-unpinned-tabs"; key = "K"; modifiers = { accel = true; shift = true; }; }
        { id = "zen-toggle-pin-tab"; key = "D"; modifiers = { accel = true; shift = true; }; }
        # { id = "zen-pinned-tab-reset-shortcut"; key = ""; modifiers = { accel = true; alt = true; }; }
        # { id = "zen-duplicate-tab"; key = ""; modifiers = { accel = true; alt = true; }; }
        # { id = "zen-rename-tab"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "key_showAllTabs"; keycode = "VK_TAB"; modifiers = { control = true; shift = true; }; }
        { id = "key_searchTabs"; key = "G"; modifiers = { alt = true; }; }
        { id = "key_toggleMute"; key = "M"; modifiers = { control = true; }; }
        { id = "key_selectTab1"; key = "1"; modifiers = { alt = true; }; }
        { id = "key_selectTab2"; key = "2"; modifiers = { alt = true; }; }
        { id = "key_selectTab3"; key = "3"; modifiers = { alt = true; }; }
        { id = "key_selectTab4"; key = "4"; modifiers = { alt = true; }; }
        { id = "key_selectTab5"; key = "5"; modifiers = { alt = true; }; }
        { id = "key_selectTab6"; key = "6"; modifiers = { alt = true; }; }
        { id = "key_selectTab7"; key = "7"; modifiers = { alt = true; }; }
        { id = "key_selectTab8"; key = "8"; modifiers = { alt = true; }; }
        { id = "key_selectLastTab"; key = "9"; modifiers = { alt = true; }; }

        # Windows.
        { id = "key_newNavigator"; key = "N"; modifiers = { accel = true; }; }
        { id = "key_privatebrowsing"; key = "P"; modifiers = { accel = true; shift = true; }; }
        { id = "zen-new-unsynced-window"; key = "N"; modifiers = { accel = true; shift = true; }; }
        { id = "zen-new-little-window"; key = "N"; modifiers = { alt = true; }; }
        { id = "key_closeWindow"; key = "W"; modifiers = { accel = true; shift = true; }; }
        # { id = "key_undoCloseWindow"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "key_enterFullScreen"; keycode = "VK_F11"; }
        { id = "key_exitFullScreen"; keycode = "VK_F11"; }
        { id = "key_quitApplication"; key = "Q"; modifiers = { accel = true; }; }

        # URL bar and search bar.
        { id = "focusURLBar"; key = "L"; modifiers = { accel = true; }; }
        { id = "focusURLBar2"; key = "D"; modifiers = { alt = true; }; }
        { id = "key_search"; key = "K"; modifiers = { accel = true; }; }
        { id = "key_search2"; key = "J"; modifiers = { accel = true; }; }
        { id = "zen-copy-url"; key = "C"; modifiers = { accel = true; shift = true; }; }
        { id = "zen-copy-url-markdown"; key = "C"; modifiers = { accel = true; alt = true; shift = true; }; }

        # Navigation.
        { id = "goBackKb"; keycode = "VK_LEFT"; modifiers = { alt = true; }; }
        { id = "goBackKb2"; key = "["; modifiers = { accel = true; }; }
        { id = "goForwardKb"; keycode = "VK_RIGHT"; modifiers = { alt = true; }; }
        { id = "goForwardKb2"; key = "]"; modifiers = { accel = true; }; }
        { id = "goHome"; keycode = "VK_HOME"; modifiers = { alt = true; }; }
        { id = "key_reload"; key = "R"; modifiers = { accel = true; }; }
        { id = "key_reload2"; keycode = "VK_F5"; }
        { id = "key_reload_skip_cache"; key = "R"; modifiers = { accel = true; shift = true; }; }
        { id = "key_reload_skip_cache2"; keycode = "VK_F5"; modifiers = { accel = true; }; }
        # { id = "key_stop"; key = ""; modifiers = { accel = true; alt = true; }; }

        # Text search in the page.
        { id = "key_find"; key = "F"; modifiers = { accel = true; }; }
        { id = "key_findAgain"; key = "G"; modifiers = { accel = true; }; }
        { id = "key_findAgain2"; keycode = "VK_F3"; }
        { id = "key_findPrevious"; key = "G"; modifiers = { accel = true; shift = true; }; }
        { id = "key_findPrevious2"; keycode = "VK_F3"; modifiers = { shift = true; }; }

        # Page view and page tools.
        { id = "key_fullZoomEnlarge"; key = "+"; modifiers = { accel = true; }; }
        { id = "key_fullZoomReduce"; key = "-"; modifiers = { accel = true; }; }
        { id = "key_fullZoomReset"; key = "0"; modifiers = { accel = true; }; }
        { id = "key_toggleReaderMode"; key = "R"; modifiers = { accel = true; alt = true; }; }
        { id = "key_togglePictureInPicture"; key = "]"; modifiers = { accel = true; shift = true; }; }
        { id = "key_switchTextDirection"; key = "X"; modifiers = { alt = true; }; }
        { id = "key_screenshot"; key = "C"; modifiers = { alt = true; }; }
        { id = "key_viewSource"; key = "U"; modifiers = { accel = true; }; }
        { id = "key_viewInfo"; key = "I"; modifiers = { accel = true; }; }

        # Bookmarks and history.
        { id = "addBookmarkAsKb"; key = "D"; modifiers = { accel = true; }; }
        # { id = "bookmarkAllTabsKb"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "manBookmarkKb"; key = "O"; modifiers = { accel = true; shift = true; }; }
        { id = "viewBookmarksSidebarKb"; key = "B"; modifiers = { accel = true; }; }
        { id = "viewBookmarksToolbarKb"; key = "B"; modifiers = { accel = true; shift = true; }; }
        { id = "key_gotoHistory"; key = "H"; modifiers = { accel = true; }; }
        { id = "showAllHistoryKb"; key = "H"; modifiers = { accel = true; shift = true; }; }
        # Opens the window that deletes history and cookies.
        { id = "key_sanitize"; keycode = "VK_DELETE"; modifiers = { accel = true; shift = true; }; }

        # Files, settings and browser tools.
        # { id = "openFileKb"; key = ""; modifiers = { accel = true; alt = true; }; }
        { id = "key_savePage"; key = "S"; modifiers = { accel = true; alt = true; shift = true; }; }
        { id = "printKb"; key = "P"; modifiers = { accel = true; }; }
        { id = "key_delete"; keycode = "VK_DELETE"; }
        { id = "key_openDownloads"; key = "Y"; modifiers = { accel = true; shift = true; }; }
        { id = "key_openAddons"; key = "A"; modifiers = { alt = true; }; }
        { id = "key_preferences"; key = ","; modifiers = { accel = true; }; }
        { id = "key_aboutProcesses"; keycode = "VK_ESCAPE"; modifiers = { shift = true; }; }
      ];
    };
  };
}
