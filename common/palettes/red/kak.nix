# The red kakoune theme of hosts/live-usb. common/renders/render-kak-legacy.nix
# reads it.
{
  # The first line of account.kak.
  title = "red: black and red (derived from purple_best / matrix)";

  base00 = "000000"; base01 = "0a0202"; base02 = "3d0a0a"; base03 = "5a0f0f";
  base04 = "8f1111"; base05 = "ff2b2b"; base06 = "ff2b2b"; base07 = "ffc8c8";
  base08 = "ff3b14"; base09 = "cc0000"; base0A = "ff7d7d"; base0B = "ff4d4d";
  base0C = "b11a1a"; base0D = "6b0f0f"; base0E = "ff6666"; base0F = "a81a1a";
  # The primary cursor background, and the text of the cursor at the end of a
  # line.
  baseAD01 = "ff2b2b";
  # The text of selections and cursors.
  baseAD02 = "5a0f0f";

  baseAD03 = "ff3b14"; baseAD04 = "cc0000"; baseAD05 = "ff7e46";
  # The colour that the header comment of account.kak names for baseAD01.
  commentAD01 = "ff2b2b";
}
