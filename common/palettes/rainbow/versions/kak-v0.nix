# The rainbow kakoune theme. common/renders/render-kak.nix reads it.
{
  # The first line of account.kak. It keeps its trailing space.
  title = "base16-mellow-purple ";

  base00 = "000000"; base01 = "1a092d"; base02 = "331354"; base03 = "320f55";
  base04 = "564285"; base05 = "9e9ed6"; base06 = "9ed6b4"; base07 = "f8c0ff";
  base08 = "00d9e9"; base09 = "aa00a3"; base0A = "955ae7"; base0B = "05cb0d";
  base0C = "b900b1"; base0D = "00e1cd"; base0E = "8991bb"; base0F = "4d6fff";
  baseAD01 = "5191cc"; baseAD02 = "fb008f"; baseAD03 = "ffd34d";
  baseAD04 = "c31684"; baseAD05 = "7eff46";
  # Selections, cursors, the status line, search matches, commas and row_color.
  baseAD06 = "ffa500";
  # The text of the Error face.
  baseAD07 = "ffffff";
  # The cursor at the end of a line, and the menu background.
  baseAD08 = "000000";

  baseAD09 = "50c878";
  # The Error background, DiagnosticError and cursors_count_multi.
  baseAD10 = "ff4a2e";

  baseAD11 = "cb05c3"; baseAD12 = "26ff00";
  # The menu text and MenuInfo.
  baseAD13 = "0c85ff";
  # The StatusCursor face.
  baseAD14 = "00ffa5";
  # The meta and builtin faces.
  baseAD15 = "f800ee";

  baseAD16 = "e91000"; baseAD17 = "cc0000";
  # The nix_interp face.
  baseAD18 = "ff47b0";
  # The colour that the header comment of account.kak names for baseAD01.
  commentAD01 = "3d85c6";
}
