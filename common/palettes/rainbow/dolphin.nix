# The dolphin colours. common/renders/render-dolphin.nix reads them.
{
  # The background of the window, the toolbar and the menu bar.
  window = "000000";
  # The background of the file view, the Places and Folders panels and text fields.
  base = "000000";
  # The background of every second row in the Details view mode.
  altBase = "000000";     #141019
  # The background of buttons.
  button = "000000";      #141019

  mid = "661bfd";       #50c878
  # The fill of a selected row, and the ring around the current row. The
  # file view and the Folders panel draw the fill at 32% opacity. The Places
  # panel and the file dialogs of dolphin read an 8 digit value as AARRGGBB,
  # and the first two digits set the opacity of the fill. It is also the
  # used-space bar of a drive in the Places panel.
  highlight = "661bfd";
  # The outline of a focused text field, button or check box.
  focusDecoration = "ff6bd6";
  # The outline of a text field, button or check box under the mouse pointer.
  hoverDecoration = "d900ff";

  activeText = "ff6bd6";
  # The background of tooltips.
  tooltipBase = "000000";
  # The file names in the file view, and the labels of the Places and Folders
  # panels. The row under the mouse pointer gets this colour at 6% opacity.
  text = "50c878";
  # The text of the window and the status bar.
  windowText = "50c878";
  # The text of the toolbar and the menu bar.
  headerText = "661bfd";
  # The text of buttons.
  buttonText = "a8d4f2";
  # The placeholder text of an empty text field, such as the filter bar. The
  # rest of the file name that type-ahead search shows. The grey hint text in
  # the dolphin settings.
  disabledText = "7d7691";
  # The text of tooltips.
  tooltipText = "f7e9a0";
  # The text of a selected row in the Places panel and the file dialogs of
  # dolphin. White reads 6.7:1 on the highlight. Black reads 3.1:1.
  highlightText = "ffffff";
  # The text of links in labels and dialogs.
  link = "9ddfe8";

  linkVisited = "c3b9f2";
  # The used-space bar of a nearly full drive in the Places panel, the close
  # button of a panel title bar, and typed text that matches no file name.
  # Dolphin also mixes it into the background of the filter bar when its
  # pattern is not valid, of the admin mode bar and of a failed checksum.
  negative = "ff5c70";

  neutral = "ffd23f";
  # Dolphin mixes it into the background of the checksum field when the
  # checksums match.
  positive = "a8e0b8";

  # The share of the window text colour that Breeze mixes into the window
  # background to draw frame outlines. The Breeze default is 0.2.
  frameContrast = "0.35";
  # How far disabled text fades toward its background. The KDE default is 0.65.
  disabledFade = "0.5";
}
