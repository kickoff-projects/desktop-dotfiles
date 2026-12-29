# This makes the dolphin-rainbow.colors color scheme of dolphin from the
# dolphin.nix of a palette in common/palettes/.
#
# KColorSchemeManager in dolphin reads UiSettings/ColorScheme from dolphinrc
# at startup. It finds color-schemes/dolphin-rainbow.colors in XDG_DATA_DIRS
# and applies it with qApp->setPalette. That palette replaces the palette that
# the KDE platform theme builds from kdeglobals. KColorScheme objects that
# dolphin makes without a config also read this file.
#
# KConfig reads a colour that starts with "#" through QColor::fromString, so
# an 8 digit value is #AARRGGBB. That is the byte order of the dolphin
# palette, and these values need no conversion.
{ p }:
''
# Color scheme of dolphin. common/renders/render-dolphin.nix makes this file
# from the dolphin.nix of a palette in common/palettes/.
#
# Colors:Selection/BackgroundNormal below is the one key that paints every
# selection in dolphin. KColorScheme::createApplicationPalette copies it to
# both QPalette::Highlight and QPalette::Accent, and the two painters of
# dolphin each read one of that pair:
#  - the file view and the Folders panel, through
#    KItemListWidget::drawItemStyleOption, fill a selected row with Accent at
#    32% alpha, and stroke the ring of the current row with Accent at 100%
#    alpha when that row is also selected or hovered, or at 80% alpha when it
#    is neither. That ring reaches the current row alone, and only while the
#    window is active and the view holds the keyboard focus. A multiple row
#    selection therefore carries one ring, and a focus in the Places sidebar
#    or the filter bar carries none. The ring colour is the fill colour at
#    lighter(110), so the two stay one hue.
#  - the Places sidebar and the kio file dialogs, through
#    Breeze::Style::drawPanelItemViewItemPrimitive, fill a selected row with
#    Highlight as it stands, and so keep the alpha byte of the 8 digit value.
#    An alpha byte in the palette value therefore reaches this pane alone,
#    because the file view calls setAlphaF with its own numbers.
# A black value in that key therefore removes every selection mark against
# the black base. The General/AccentColor key of a Plasma session reaches
# none of these paths, so this file holds no AccentColor key.

[Colors:Window]
BackgroundNormal=#${p.window}
BackgroundAlternate=#${p.altBase}
ForegroundNormal=#${p.windowText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

# The file view of dolphin. BackgroundNormal here is the surface that the
# user reads as "the background of dolphin".
[Colors:View]
BackgroundNormal=#${p.base}
BackgroundAlternate=#${p.altBase}
ForegroundNormal=#${p.text}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

[Colors:Button]
BackgroundNormal=#${p.button}
BackgroundAlternate=#${p.mid}
ForegroundNormal=#${p.buttonText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

# The selection of dolphin. ForegroundNormal reaches the label of a Places
# sidebar row and of a kio file dialog row. A selected label of the file view
# keeps Colors:View/ForegroundNormal, because
# KStandardItemListWidget::normalTextColorRole returns HighlightedText only
# while the row holds the click highlight of a press.
#
# This group holds no BackgroundAlternate key. createApplicationPalette reads
# the alternate background of Colors:View alone.
[Colors:Selection]
BackgroundNormal=#${p.highlight}
ForegroundNormal=#${p.highlightText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.highlightText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

[Colors:Tooltip]
BackgroundNormal=#${p.tooltipBase}
BackgroundAlternate=#${p.mid}
ForegroundNormal=#${p.tooltipText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

# The toolbar strip above the file view. It takes the window background, so
# the strip matches the rest of the window.
[Colors:Header]
BackgroundNormal=#${p.window}
BackgroundAlternate=#${p.altBase}
ForegroundNormal=#${p.headerText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

[Colors:Complementary]
BackgroundNormal=#${p.window}
BackgroundAlternate=#${p.altBase}
ForegroundNormal=#${p.windowText}
ForegroundInactive=#${p.disabledText}
ForegroundActive=#${p.activeText}
ForegroundLink=#${p.link}
ForegroundVisited=#${p.linkVisited}
ForegroundNegative=#${p.negative}
ForegroundNeutral=#${p.neutral}
ForegroundPositive=#${p.positive}
DecorationFocus=#${p.focusDecoration}
DecorationHover=#${p.hoverDecoration}

# The frame outlines. Breeze mixes this share of the window text colour into
# the window background. It reads the key from this file, because
# KColorSchemeManager sets the scheme path before it sets the palette.
[KDE]
frameContrast=${p.frameContrast}

# The fade of disabled text toward its background.
[ColorEffects:Disabled]
ContrastAmount=${p.disabledFade}

# An unfocused window looks the same as a focused window. The first key turns
# off the dimming. Without the second key, an unfocused window mixes the
# selection colour into the window background.
[ColorEffects:Inactive]
Enable=false
ChangeSelectionColor=false
''
