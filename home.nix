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
    kitty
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

  # polkit
  services.polkit-gnome.enable = true;
}
