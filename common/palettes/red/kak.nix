# The red kakoune theme of hosts/server and hosts/live-usb.
# common/renders/render-kak.nix reads it.
# Each value is RRGGBB without '#'. The number after a value is its
# contrast ratio on the black background.
# The text console of the live image shows each colour as one of its 16
# colours. Text, strings, types and keywords stay different there.
{
  # The first line of account.kak.
  title = "red";

  # Default text (14.3). The foreground of red/foot.nix.
  text = "ffc8c8";
  # Function names, headers and status line values (8.3).
  function = "ff7e46";
  # Nix attribute names, shell variables and links (10.8).
  variable = "ff9eb5";

  # Strings, code spans and the insert mode tag (7.6). The green of
  # red/foot.nix.
  string = "4caf50";
  # Types and the text of info boxes (10.6).
  type = "ffa07a";
  # Numbers, booleans and chars (8.5).
  value = "ff7d7d";
  # Operators (7.5).
  operator = "bf8f8f";

  # The path before '::' and the menu items (7.3).
  module = "ff6666";
  # Keywords, titles and the prompt (5.6). The main red of the server waybar.
  keyword = "ff2b2b";
  # Macros and attributes (7.1).
  meta = "ff5c8a";
  # The normal mode tag, the modeline separators and the cursor line number
  # (5.0).
  frame = "e53935";

  # Comments, documentation and line numbers (3.2).
  comment = "8a4a4a";
  # Buffer padding, wrapped line numbers and whitespace (1.8). The text console
  # shows this value as colour 8, its dim colour.
  faint = "552c2c";

  # Only commented lines in common/renders/render-kak.nix use these three. Nix
  # still reads those lines, so the values must stay.
  interp = "ffb0b0";
  interpInside = "ff6666";
  interpName = "ff3b14";

  # The menu background and the end-of-line cursor, which is invisible.
  background = "000000";
  # The primary selection and cursor, the chosen menu item, the status line
  # and the nix ';' (5.9).
  cursor = "ff3b14";
  # Secondary selections and cursors (4.7).
  cursorSecondary = "d04a2a";
  # The cursor in the prompt (17.0).
  promptCursor = "ffe0e0";
  # The Error background and the count of 2 or more selections (5.6).
  error = "ff2b2b";
  # The text on the Error background.
  errorText = "000000";
  # Diagnostic warnings (17.2). The yellow of red/foot.nix.
  warning = "ffeb3b";

  # The faces rainbow1 to rainbow7 of common/.config/kak/kakrc. They colour
  # the characters of '${NAME}'.
  rainbow = [ "ff92a3" "ffb38a" "ff7d7d" "ffc8c8" "ff6666" "ff9eb5" "ff7e46" ];
}
