# This makes a full kakoune colorscheme from a kak palette in
# common/palettes/. The set-face body below is the same for every theme.
# Only the title and the hex values change.
{ p }:
''
# ${p.title}

### Human readable colors for the scheme ###
#base00 = rgb:${p.base00}   (background - very dark purple)
#base01 = rgb:${p.base01}   (darker background variant)
#base02 = rgb:${p.base02}   (selection/bg layers)
#base03 = rgb:${p.base03}   (comments / subtle text)

#base04 = rgb:${p.base04}   (muted foreground)
#base05 = rgb:${p.base05}   (main text)
#base06 = rgb:${p.base06}   (lighter text)
#base07 = rgb:${p.base07}   (highlighted text)

#base08 = rgb:${p.base08}   (cyan accent)
#base09 = rgb:${p.base09}   (magenta accent)
#base0A = rgb:${p.base0A}   (purple accent)
#base0B = rgb:${p.base0B}   (green)
#base0C = rgb:${p.base0C}   (deep magenta)
#base0D = rgb:${p.base0D}   (dark purple)
#base0E = rgb:${p.base0E}   (desaturated blue)
#base0F = rgb:${p.base0F}   (blue accent)

## Adittional ##
# baseAD01 = rgb:${p.commentAD01}  (bright blue) 

# palette

declare-option str base00 'rgb:${p.base00}'
declare-option str base01 'rgb:${p.base01}'
declare-option str base02 'rgb:${p.base02}'
declare-option str base03 'rgb:${p.base03}'
declare-option str base04 'rgb:${p.base04}'   #873582
declare-option str base05 'rgb:${p.base05}'
declare-option str base06 'rgb:${p.base06}'
declare-option str base07 'rgb:${p.base07}'
declare-option str base08 'rgb:${p.base08}'
declare-option str base09 'rgb:${p.base09}'
declare-option str base0A 'rgb:${p.base0A}'
declare-option str base0B 'rgb:${p.base0B}'
declare-option str base0C 'rgb:${p.base0C}'
declare-option str base0D 'rgb:${p.base0D}'
declare-option str base0E 'rgb:${p.base0E}'
declare-option str base0F 'rgb:${p.base0F}'

# additionals
declare-option str baseAD01 'rgb:${p.baseAD01}' # Blue (cursor) 
declare-option str baseAD02 'rgb:${p.baseAD02}' # Pink (selection) 
declare-option str baseAD03 'rgb:${p.baseAD03}' # Yellow 
declare-option str baseAD04 'rgb:${p.baseAD04}' # incert mode pink 
declare-option str baseAD05 'rgb:${p.baseAD05}' # bright green 
declare-option str baseAD06 'rgb:${p.baseAD06}' # bright orange
declare-option str baseAD07 'rgb:${p.baseAD07}' # white
declare-option str baseAD08 'rgb:${p.baseAD08}' # black
declare-option str baseAD09 'rgb:${p.baseAD09}' # emerald
declare-option str baseAD10 'rgb:${p.baseAD10}' # pastel red
declare-option str baseAD11 'rgb:${p.baseAD11}' # base0C complementary pink
declare-option str baseAD12 'rgb:${p.baseAD12}' # Brightest green
declare-option str baseAD13 'rgb:${p.baseAD13}' # other shade of blue
declare-option str baseAD14 'rgb:${p.baseAD14}' # complementary to orange(AD07)
declare-option str baseAD15 'rgb:${p.baseAD15}' # more vibrant magenta
declare-option str baseAD16 'rgb:${p.baseAD16}' # base8 complementary red
declare-option str baseAD17 'rgb:${p.baseAD17}' # Cursor red indicator
# neon red
declare-option str baseAD18 'rgb:${p.baseAD18}'




# code

set-face global value "%opt{base09}"
set-face global type "%opt{base08}"
set-face global variable "%opt{base08}"
set-face global module "%opt{base0D}"
set-face global function "%opt{base0D}"
set-face global identifier "%opt{base08}"
set-face global string "%opt{base0B}"
set-face global error "%opt{base08}"
set-face global keyword "%opt{base0F}+i"  #base0E
set-face global operator "%opt{base05}"
set-face global attribute "%opt{base09}"
set-face global bracket "%opt{base05}+b"
set-face global arguement "%opt{base09}"
set-face global comma "%opt{baseAD06}"    #"%opt{base05}"
set-face global constant "%opt{base09}+b"
# python.kak and prql.kak put '##' in a 'documentation' region and '#' in
# a 'comment' region, and c-family, rust, java, zig and nim map their '///'
# and '/**' doc comments to 'documentation' too. Both faces use base04 so
# every comment form renders in one color.
set-face global comment "%opt{base04}+i"
set-face global documentation "%opt{base04}+i"
set-face global docstring "%opt{base03}+i"
set-face global docstring "%opt{base0A}"
set-face global meta "%opt{baseAD15}"
set-face global builtin "%opt{baseAD15}"

set-face global nix_interp "%opt{baseAD18}"

# text

set-face global title "%opt{base0E}"
set-face global header "%opt{base0D}"
set-face global bold "%opt{base0E}"
set-face global italic "%opt{base0E}"
set-face global mono "%opt{base0B}"
set-face global block "%opt{base0D}"
set-face global link "%opt{base0B}"
set-face global bullet "%opt{base0B}"
set-face global list "%opt{base05}"

# kakoune UI

set-face global Default "%opt{base05}"
set-face global PrimarySelection "%opt{baseAD06}"
set-face global SecondarySelection "%opt{baseAD06}"
set-face global PrimaryCursor "%opt{baseAD06}"
set-face global SecondaryCursor "%opt{baseAD06}"
set-face global PrimaryCursorEol "%opt{baseAD08},%opt{baseAD08}"
set-face global SecondaryCursorEol "%opt{baseAD08},%opt{baseAD08}"
set-face global LineNumbers "%opt{base0A}"
set-face global LineNumberCursor "%opt{base0A}"
set-face global LineNumbersWrapped "%opt{base04},%opt{base00}+i"
set-face global MenuForeground "%opt{base0A}"
set-face global MenuBackground "%opt{baseAD13},%opt{baseAD08}"
set-face global MenuInfo "%opt{baseAD13}"
set-face global Information "%opt{base0A}"
set-face global Error "%opt{baseAD07},%opt{baseAD10}"
set-face global DiagnosticError "%opt{baseAD10}"
set-face global DiagnosticWarning "%opt{base0A}"
set-face global StatusLine "%opt{baseAD06}"
set-face global StatusLineMode "%opt{base0B}+i"      #%opt{base0A},%opt{baseAD03},  %opt{base01},%opt{baseAD05}
set-face global StatusLineInfo "%opt{baseAD06}"
set-face global StatusLineValue "%opt{baseAD06}"
set-face global StatusCursor "%opt{baseAD14}"
set-face global Prompt "%opt{base0F}"
set-face global MatchingChar "%opt{base06}"
set-face global Whitespace "%opt{base01},%opt{base00}+f"
set-face global WrapMarker Whitespace
set-face global BufferPadding "%opt{base04},%opt{base00}"
set-face global Search "%opt{baseAD06}"

# Unique/Important info colors
#set-face global kak_mode_info "%opt{base0B}+i"
set-face global kak_mode_info "%opt{base0A}+i"
set-face global row_color "%opt{baseAD06}"
set-face global violet "%opt{base0A}"
# modelinefmt uses this face for the count of 2 or more selections.
set-face global cursors_count_multi "%opt{baseAD10}"

# LSP

set-face global ts_attribute                    "%opt{base0D}"
set-face global ts_comment                      "%opt{base09}+i"
set-face global ts_conceal                      "%opt{base0E}+i"
set-face global ts_constant                     "%opt{base09}"
set-face global ts_constant_builtin_boolean     "%opt{base0C}"
set-face global ts_constant_character           "%opt{base0A}"
set-face global ts_constant_macro               "%opt{base0E}"
set-face global ts_constructor                  "%opt{base0D}"
set-face global ts_diff_plus                    "%opt{base0B}"
set-face global ts_diff_minus                   "%opt{base08}"
set-face global ts_diff_delta                   "%opt{base0D}"
set-face global ts_diff_delta_moved             "%opt{base0E}"
set-face global ts_error                        "%opt{base08}+b"
set-face global ts_function                     "%opt{base0D}"
set-face global ts_function_builtin             "%opt{base0D}+i"
set-face global ts_function_macro               "%opt{base0E}"
set-face global ts_hint                         "%opt{base0D}+b"
set-face global ts_info                         "%opt{base0B}+b"
set-face global ts_keyword                      "%opt{base0E}"
set-face global ts_keyword_conditional          "%opt{base0E}+i"
set-face global ts_keyword_control_conditional  "%opt{base0E}+i"
set-face global ts_keyword_control_directive    "%opt{base0E}+i"
set-face global ts_keyword_control_import       "%opt{base0E}+i"
set-face global ts_keyword_directive            "%opt{base0E}+i"
set-face global ts_label                        "%opt{base0E}+i"
set-face global ts_markup_bold                  "%opt{base09}+b"
set-face global ts_markup_heading               "%opt{base08}"
set-face global ts_markup_heading_1             "%opt{base08}"
set-face global ts_markup_heading_2             "%opt{base0E}"
set-face global ts_markup_heading_3             "%opt{base09}+i"
set-face global ts_markup_heading_4             "%opt{base0A}"
set-face global ts_markup_heading_5             "%opt{base07}"
set-face global ts_markup_heading_6             "%opt{base0C}"
set-face global ts_markup_heading_marker        "%opt{base09}+b"
set-face global ts_markup_italic                "%opt{base07}+i"
set-face global ts_markup_list_checked          "%opt{base0B}"
set-face global ts_markup_list_numbered         "%opt{base0D}+i"
set-face global ts_markup_list_unchecked        "%opt{base0C}"
set-face global ts_markup_list_unnumbered       "%opt{base0E}"
set-face global ts_markup_link_label            "%opt{base0D}"
set-face global ts_markup_link_url              "%opt{base0C}+u"
set-face global ts_markup_link_uri              "%opt{base0C}+u"
set-face global ts_markup_link_text             "%opt{base0D}"
set-face global ts_markup_quote                 "%opt{base04}"
set-face global ts_markup_raw                   "%opt{base0B}"
set-face global ts_markup_strikethrough         "%opt{base04}+s"
set-face global ts_namespace                    "%opt{base0D}+i"
set-face global ts_operator                     "%opt{base0C}"
set-face global ts_property                     "%opt{base0C}"
set-face global ts_punctuation                  "%opt{base04}"
set-face global ts_punctuation_special          "%opt{base0C}"
set-face global ts_special                      "%opt{base0D}"
set-face global ts_spell                        "%opt{base0E}"
set-face global ts_string                       "%opt{base0B}"
set-face global ts_string_regex                 "%opt{base09}"
set-face global ts_string_regexp                "%opt{base09}"
set-face global ts_string_escape                "%opt{base0E}"
set-face global ts_string_special               "%opt{base0D}"
set-face global ts_string_special_path          "%opt{base0B}"
set-face global ts_string_special_symbol        "%opt{base0E}"
set-face global ts_string_symbol                "%opt{base08}"
set-face global ts_tag                          "%opt{base0E}"
set-face global ts_tag_error                    "%opt{base08}"
set-face global ts_text                         "%opt{base05}"
set-face global ts_text_title                   "%opt{base0E}"
set-face global ts_type                         "%opt{base0A}"
set-face global ts_type_enum_variant            "%opt{base03}"
set-face global ts_variable                     "%opt{base05}"
set-face global ts_variable_builtin             "%opt{base08}"
set-face global ts_variable_other_member        "%opt{base0C}"
set-face global ts_variable_parameter           "%opt{base0F}+i"
set-face global ts_warning                      "%opt{base09}+b"
''
