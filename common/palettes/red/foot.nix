# The red terminal colours of hosts/server and hosts/live-usb.
# common/renders/render-foot-colors.nix reads them for foot. The text consoles
# of both hosts use the console list.
# Green and yellow stay green and yellow, because they mark success and
# warnings. The numbers are contrast ratios on the black background.
rec {
  cursor = "000000 ff2b2b";
  # Foreground 14.3.
  background = "000000"; foreground = "ffc8c8";
  # Regular slots 0 to 7: 1.2, 5.6, 7.6, 17.2, 7.3, 6.4, 8.5, 7.5.
  regular0 = "3d0a0a"; regular1 = "ff2b2b"; regular2 = "4caf50"; regular3 = "ffeb3b";
  regular4 = "ff6666"; regular5 = "ff4d4d"; regular6 = "ff7d7d"; regular7 = "bf8f8f";
  # Bright slots 0 to 7: 4.1, 6.6, 12.6, 14.9, 9.3, 5.9, 12.1, 17.0.
  bright0 = "a05a5a"; bright1 = "ff5252"; bright2 = "00e676"; bright3 = "ffd54f";
  bright4 = "ff8a8a"; bright5 = "ff3b14"; bright6 = "ffb0b0"; bright7 = "ffe0e0";

  # The value of console.colors, colours 0 to 15. Colour 0 is the background of
  # the text console, so it is black and not regular0.
  console = [
    background regular1 regular2 regular3 regular4 regular5 regular6 regular7
    bright0 bright1 bright2 bright3 bright4 bright5 bright6 bright7
  ];
}
