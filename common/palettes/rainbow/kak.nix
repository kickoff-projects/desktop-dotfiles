# The rainbow kakoune theme. common/renders/render-kak.nix reads it.
# Each value is RRGGBB without '#'. The number after a value is its
# contrast ratio on the black background. Brightness follows importance.
# Orange marks cursors, selections, the chosen menu item, the status line and
# the nix ';'. No other syntax face uses it.
{
  # The first line of account.kak.
  title = "rainbow-spectrum";

  # Tier 1, the code you change.
  # Default: Rust variables, ';', ',', '.' and brackets (18.8).
  # The foreground of the nansus waybar.
  text = "f2f2f7";
  # Function names, headers, status line values and warnings (16.6). The
  # builtin face uses it with italic. The hypr yellow.
  function = "ffe600";
  # Nix attribute names, shell variables and links (15.5). The waybar disk cyan.
  variable = "00f5ff";

  # Tier 2, structure.
  # Strings, code spans and the insert mode tag (12.6). The btop green.
  string = "00e676";
  # Types, mut, ref, const, '&' and the text of info boxes (10.2).
  type = "c7a4ff";
  # Numbers, booleans, self, Some, None, Ok, Err and chars (9.3). The hypr blue.
  value = "52b4ff";
  # Operators, a grey white below the variables (7.4).
  operator = "9896b4";

  # Tier 3, the frame.
  # The path before '::' and the menu items (7.3). The waybar memory blue.
  module = "0a9dff";
  # Keywords, titles and the prompt (6.3).
  keyword = "ff2fb0";
  # Macros, '::', '?', attributes, lifetimes and TODO (5.5). The waybar cpu violet.
  meta = "b84dff";
  # The normal mode tag, the modeline separators, the cursor line number and
  # the menu info (5.1). The fastfetch AUDIO colour.
  frame = "875fff";

  # Tier 4, the background.
  # Comments, documentation and line numbers (2.7). A grey violet near the
  # btop div_line hue.
  comment = "524e75";
  # Buffer padding, wrapped line numbers and whitespace (1.5).
  faint = "2a2840";

  # Nix interpolation, '${}'. Work in progress for later. Only commented lines
  # in common/renders/render-kak.nix use these. Nix still reads those lines,
  # so these values must stay.
  # The '${' and '}' (10.8). A light bubblegum pink, brighter than the code
  # inside.
  interp = "ff99d4";
  # The code between '${' and '}' (6.8). The text of the waybar GPU module
  # and the active workspace, shade(#FB008F, 1.3).
  interpInside = "ff47b0";
  # The code between '${' and '}' in the commented variant of
  # render-kak.nix (6.1). An electric purple.
  interpName = "ee0cff";

  # The kakoune UI.
  # The menu background and the end-of-line cursor, which is invisible.
  background = "000000";
  # The primary selection and cursor, the chosen menu item, the status line
  # and the nix ';' (10.6). The CSS colour orange.
  cursor = "ffa500";
  # Secondary selections and cursors (5.6).
  cursorSecondary = "c27000";
  # The cursor in the prompt (15.8). The waybar volume green.
  promptCursor = "00ff9c";
  # The Error background, the count of 2 or more selections (5.6). The waybar red.
  error = "ff2447";
  # The text on the Error background.
  errorText = "ffffff";
}
