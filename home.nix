{ pkgs, ... }:

{
  home.username = "zero";
  home.homeDirectory = "/home/zero";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  # cursor
  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
    gtk.enable = true;
  };

  # applications
  home.packages = with pkgs; [
    tree
    git
    wget
    neovim
    librewolf
    brave-origin

    pipewire-control-center
    driftmusic
    ayugram-desktop

    fuzzel
    fastfetch

    nautilus

    ty
    nixd
    alejandra
    lua-language-server
    tree-sitter
    gcc

    swaybg
    zapfast
    brightnessctl
    playerctl
    acpi

    android-tools
    file
    qview
    unzip
  ];

  # environment
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    BROWSER = "brave-origin";
  };

  # bash
  programs.bash = {
    enable = true;
    enableCompletion = true;
    enableVteIntegration = true;

    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#omen";
      nedit = "nvim /etc/nixos/";
      ncd = "cd /etc/nixos/";
    };

    initExtra = ''
      PS1='\[\e[38;5;86m\]\u\[\e[37m\]@\[\e[38;5;245m\]\h\[\e[0m\] \[\e[97;2m\]in\[\e[0m\] \[\e[38;5;36;3m\]\W\[\e[0m\] \n\$ '
    '';
  };

  # qt
  qt = {
    enable = true;

    platformTheme = {
      name = "qtct";
    };
    style = {
      name = "kvantum";
      package = pkgs.libsForQt5.qtstyleplugin-kvantum;
    };

    kvantum = {
      enable = true;
      themes = with pkgs ; [
        gruvbox-kvantum
      ];
      settings = {
        General = {
          theme = "Gruvbox-Dark-Brown";
        };
      };
    };

    qt5ctSettings = {
      Appearance = {
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "kvantum";
      };
      Fonts = {
        fixed = "\"Maple Mono NF,12\"";
        general = "\"Iosevka Aile,12\"";
      };
    };

    qt6ctSettings = {
      Appearance = {
        icon_theme = "Papirus-Dark";
        standard_dialogs = "xdgdesktopportal";
        style = "kvantum";
      };
      Fonts = {
        fixed = "\"Maple Mono NF,12\"";
        general = "\"Iosevka Aile,12\"";
      };
    };
  };

  # kitty
  programs.kitty = {
    enable = true;
  
    settings = {
      # Font
      font_family = "Maple Mono NF";
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      font_size = 11.0;
  
      # Bell
      enable_audio_bell = false;
  
      # Cursor
      cursor_shape = "block";
      cursor_trail = 1;
      cursor_trail_start_threshold = 0;
      custom_shaders = "cursor-trail-motion-blur";
      shell_integration = "no-cursor";
  
      # Window
      background_opacity = 0.80;
      window_padding_width = 5;
      confirm_os_window_close = 0;
  
      # Colours
      background = "#181616";
      foreground = "#c5c9c5";
      selection_background = "#223249";
      selection_foreground = "#c5c9c5";
      cursor = "#c8c093";
      cursor_text_color = "#181616";
      url_color = "#8ba4b0";
      active_border_color = "#c8c093";
      inactive_border_color = "#625e5a";
      tab_bar_background = "#0d0c0c";
      active_tab_background = "#393836";
      active_tab_foreground = "#c5c9c5";
      inactive_tab_background = "#0d0c0c";
      inactive_tab_foreground = "#c8c093";
  
      color0 = "#0d0c0c";
      color1 = "#c4746e";
      color2 = "#8a9a7b";
      color3 = "#c4b28a";
      color4 = "#8ba4b0";
      color5 = "#a292a3";
      color6 = "#8ea4a2";
      color7 = "#c8c093";
      color8 = "#a6a69c";
      color9 = "#e46876";
      color10 = "#87a987";
      color11 = "#e6c384";
      color12 = "#7fb4ca";
      color13 = "#938aa9";
      color14 = "#7aa89f";
      color15 = "#c5c9c5";
      color16 = "#b6927b";
      color17 = "#b98d7b";
    };
  };

  # polkit
  services.polkit-gnome.enable = true;
}
