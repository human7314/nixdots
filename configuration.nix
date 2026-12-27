{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # bootloader
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine = {
    enable = true;
    secureBoot.enable = true;
    resolution = "1920x1200x32";

    style = {
      wallpapers = [ ./wallpapers/bootloader.png ];
      wallpaperStyle = "stretched";
      graphicalTerminal.font.scale = "1x1";

      interface = {
        branding = "ZERO";
        resolution = "1920x1200";
      };
    };
  };

  # boot
  boot = {
    plymouth = {
      enable = true;
      theme = "bgrt";
    };

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    loader.timeout = 5;
    kernelPackages = pkgs.linuxPackages_latest;
  };

  # unfree packages
  nixpkgs.config.allowUnfree = true;

  # graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "iHD";
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "16";
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    dynamicBoost.enable = true;
  };

  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };

    intelBusId = "PCI:0@0:2:0";
    nvidiaBusId = "PCI:1@0:0:0";
  };

  # networking
  networking = {
    hostName = "omen";
    networkmanager.enable = true;
    nftables.enable = true;
  };

  services.firewalld = {
    enable = true;
    settings.DefaultZone = "drop";
  };

  # time and locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_US.UTF-8";

  # bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # power management
  powerManagement.enable = true;
  services.upower.enable = true;
  services.tlp.enable = true;

  # audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # input
  services.libinput.enable = true;

  # user
  users.users.zero = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  # steam
  programs.steam.enable = true;
  programs.gamemode.enable = true;

  # bash
  programs.bash = {
    enable = true;
    completion.enable = true;
  };

  # system packages
  environment.systemPackages = with pkgs; [
    sbctl
    pciutils
    btop
    efibootmgr
    psmisc

    # Niri XWayland support
    xwayland-satellite

    # GTK themes and icons
    (papirus-icon-theme.override {
      color = "black";
    })

    (colloid-gtk-theme.override {
      themeVariants = [ "grey" ];
      colorVariants = [ "dark" ];
      tweaks = [ "gruvbox" ];
    })

    bibata-cursors
  ];

  # fonts
  fonts = {
    packages = with pkgs; [
      (iosevka-bin.override {
        variant = "Aile";
      })

      maple-mono.NF
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      nerd-fonts.symbols-only
      liberation_ttf
    ];

    fontconfig.defaultFonts = {
      serif = [ "Noto Serif" "Liberation Serif" ];
      sansSerif = [ "Iosevka Aile" "Noto Sans" ];
      monospace = [ "Maple Mono NF" "Liberation Mono" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  # gtk defaults
  programs.dconf = {
    enable = true;

    profiles.user.databases = [
      {
        lockAll = true;
        settings."org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = "Colloid-Grey-Dark-Gruvbox";
          icon-theme = "Papirus-Dark";
          cursor-theme = "Bibata-Modern-Classic";
          font-name = "Iosevka Aile 11";
          monospace-font-name = "Maple Mono NF 11";
        };
      }
    ];
  };

  # qt
  qt = {
    enable = true;
  };

  # polkit
  security.polkit.enable = true;

  # file manager integration
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # wms
  programs.niri = {
    enable = true;
    useNautilus = true;
  };

  # programs.hyprland = {
  #   enable = true;
  #   xwayland.enable = true;
  # };

  # nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "26.11";
}
