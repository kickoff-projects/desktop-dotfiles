# The neon kakoune theme of users/nansus-work.
# common/renders/render-kak-legacy.nix reads it.
{
  # The first line of account.kak.
  title = "neon-rainbow: black/vibrant spectrum (nansus-work)";

  base00 = "000000"; base01 = "0a0a0a"; base02 = "1a1a1a"; base03 = "6a6a7e";
  base04 = "7a6a9c"; base05 = "f2f2f7"; base06 = "ffffff"; base07 = "ffffff";
  base08 = "ff3b30"; base09 = "ff7a00"; base0A = "ffe600"; base0B = "00ff88";
  base0C = "00e5ff"; base0D = "52b4ff"; base0E = "c7a4ff"; base0F = "ff2fb0";
  baseAD01 = "52b4ff";
  # The primary cursor, also at the end of a line, and the line number of the
  # cursor.
  baseAD02 = "ff2fb0";

  baseAD03 = "ffe600"; baseAD04 = "c7a4ff"; baseAD05 = "00ff88";
  # The colour that the header comment of account.kak names for baseAD01.
  commentAD01 = "52b4ff";
}
