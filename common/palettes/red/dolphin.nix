# The red dolphin colours of hosts/server. common/renders/render-dolphin.nix
# reads them. common/palettes/rainbow/dolphin.nix tells where dolphin shows
# each colour.
{
  window = "000000";
  base = "000000";
  altBase = "000000";
  button = "000000";
  mid = "5a0f0f";

  # The fill of a selected row. Black reads 5.6:1 on it.
  highlight = "ff2b2b";
  highlightText = "000000";
  focusDecoration = "ff6666";
  hoverDecoration = "ff3b14";
  activeText = "ff7d7d";

  text = "ffc8c8";
  windowText = "ffc8c8";
  headerText = "ff4d4d";
  buttonText = "ffb0b0";
  disabledText = "a05a5a";
  tooltipBase = "000000";
  tooltipText = "ffe0e0";
  link = "ff8a8a";
  linkVisited = "bf8f8f";

  # Orange, so a nearly full drive looks different from the highlight.
  negative = "ff7e46";
  # Yellow and green mark warnings and success.
  neutral = "ffeb3b";
  positive = "4caf50";

  # The same shares as in the rainbow palette.
  frameContrast = "0.35";
  disabledFade = "0.5";
}
