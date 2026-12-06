{
  pkgs,
  confName,
}: let
  fishBin = "${pkgs.fish}/bin/fish";
  ayuTheme = "${pkgs.kitty-themes}/share/kitty-themes/themes/ayu.conf";
in
  pkgs.writeText confName ''
    include ${ayuTheme}

    # fish autocomplete color
    color8 #909090

    # background #1a1a1a
    background #0f0f0f

    # Font configuration
    # font_family   PxPlus IBM VGA 9x16
    # font_family   CQ Mono
    # font_family   Annotation Mono
    # font_family   AdwaitaMono Nerd Font
    # font_family   APL386 Unicode Mono
    # font_family   Iosevka NF
    # font_family   0xProto
    # font_family   Monofur
    # font_family   Rec Mono Casual
    font_size     11

    # modify_font cell_width 110%
    modify_font cell_height 120%

    touch_scroll_multiplier 3.0

    # # ======= Nerd Font Symbols =======
    #
    # # Pomicons
    # symbol_map U+E000-U+E00A Symbols Nerd Font
    #
    # # Powerline
    # symbol_map U+E0A0-U+E0A2,U+E0B0-U+E0B3 Symbols Nerd Font
    #
    # # Powerline Extra
    # symbol_map U+E0A3,U+E0B4-U+E0C8,U+E0CA,U+E0CC-U+E0D7 Symbols Nerd Font
    #
    # # Seti-UI + Custom
    # symbol_map U+E5FA-U+E6BB Symbols Nerd Font
    #
    # # Devicons
    # symbol_map U+E700-U+E958 Symbols Nerd Font
    #
    # # Font Awesome
    # symbol_map U+ED00-U+EDFF,U+EE0C-U+EFCE,U+F000-U+F2FF Symbols Nerd Font
    #
    # # Font Awesome Extension
    # symbol_map U+E200-U+E2A9 Symbols Nerd Font
    #
    # # Octicons
    # symbol_map U+F400-U+F533,U+2665,U+26A1 Symbols Nerd Font
    #
    # # Font Logos
    # symbol_map U+F300-U+F384 Symbols Nerd Font
    #
    # # IEC Power Symbols
    # symbol_map U+23FB-U+23FE,U+2B58 Symbols Nerd Font
    #
    # # Material Design Icons
    # symbol_map U+F0001-U+F1AF0 Symbols Nerd Font
    #
    # # Weather Icons
    # symbol_map U+E300-U+E3E3 Symbols Nerd Font
    #
    # # Codicons
    # symbol_map U+EA60-U+EC84 Symbols Nerd Font
    #
    # # Progress Indicators
    # symbol_map U+EE00-U+EE0B Symbols Nerd Font
    #
    # # Heavy Angle Brackets
    # symbol_map U+276C-U+2771 Symbols Nerd Font
    #
    # # Miscellaneous
    # symbol_map U+21B5,U+25B8,U+2605,U+2630,U+2632,U+2714 Symbols Nerd Font
    #
    #
    # # ======= Noto Color Emoji =======
    #
    # # Supplementary emoji and pictographs.
    # # Leave common BMP symbols to normal font fallback.
    # symbol_map U+1F000-U+1FAFF Noto Color Emoji
    #
    #
    # # ======= Noto Sans Mono CJK =======
    #
    # # Chinese: Unified Ideographs + Extension A
    # symbol_map U+3400-U+4DBF,U+4E00-U+9FFF Noto Sans Mono CJK SC
    #
    # # Chinese: Extensions B-H
    # symbol_map U+20000-U+2A6DF,U+2A700-U+2B73F,U+2B740-U+2B81F,U+2B820-U+2CEAF,U+2CEB0-U+2EBEF,U+30000-U+3134F,U+31350-U+323AF Noto Sans Mono CJK SC
    #
    # # Chinese: Extensions I-J
    # symbol_map U+2EBF0-U+2EE5F,U+323B0-U+3347F Noto Sans Mono CJK SC
    #
    # # Chinese: Compatibility Ideographs
    # symbol_map U+F900-U+FAFF,U+2F800-U+2FA1F Noto Sans Mono CJK SC
    #
    # # Chinese: Punctuation and Symbols
    # symbol_map U+3000-U+303F Noto Sans Mono CJK SC
    #
    # # Japanese: Hiragana and Katakana
    # symbol_map U+3040-U+309F,U+30A0-U+30FF Noto Sans Mono CJK JP
    #
    # # Japanese: Katakana Phonetic Extensions
    # symbol_map U+31F0-U+31FF Noto Sans Mono CJK JP
    #
    # # Japanese: Halfwidth and Fullwidth Forms
    # symbol_map U+FF00-U+FFEF Noto Sans Mono CJK JP

    # Window padding (in pixels)
    window_padding_width 10

    # Opacity
    background_opacity 0.8

    # Cursor settings
    # cursor_shape block
    cursor_shape beam
    cursor_blink_interval 0
    shell_integration no-cursor
    cursor_trail 1
    custom_shaders cursor-trail-motion-blur
    # cursor_trail_start_threshold 2

    # Scrollback settings
    scrollback_lines 10000
    scrollback_pager less

    # Key mappings
    map ctrl+shift+enter new_window
    map ctrl+shift+t     new_tab
    map ctrl+shift+w     close_tab
    map ctrl+shift+right next_tab
    map ctrl+shift+left  previous_tab

    # Performance tweaks
    enable_audio_bell yes
    allow_remote_control yes

    custom_shaders screen-shake-random

    shell ${fishBin}
  ''
