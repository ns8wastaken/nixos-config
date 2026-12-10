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

    # Misc
    enable_audio_bell yes
    allow_remote_control yes

    # Shaders
    custom_shaders cursor-trail-motion-blur
    custom_shaders screen-shake-random

    shell ${fishBin}
  ''
