# The rainbow foot colours. common/renders/render-foot-colors.nix reads them.
# Each bright slot except bright3 is a lighter form of its regular slot. The numbers are
# contrast ratios on the black background.
{
  cursor = "00ff00 00ffff"; #34b100
  # Foreground 6.1.
  background = "000000"; foreground = "9574f6";
  # Regular slots 0 to 7: 1.6, 5.5, 7.6, 15.1, 6.7, 6.3, 9.1, 11.0.
  regular0 = "2e2e3a"; regular1 = "ff1744"; regular2 = "4caf50"; regular3 = "fdd835";
  regular4 = "2196f3"; regular5 = "e040fb"; regular6 = "00bcd4"; regular7 = "b0bec5";
  # Bright slots 0 to 7: 5.0, 6.6, 12.6, 13.9, 9.7, 9.0, 17.7, 18.8.
  bright0 = "7a7a90"; bright1 = "ff5252"; bright2 = "00e676"; bright3 = "cddc39";
  bright4 = "82b1ff"; bright5 = "ea80fc"; bright6 = "84ffff"; bright7 = "f2f2f7";
}
