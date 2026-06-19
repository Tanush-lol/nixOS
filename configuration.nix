{ config, pkgs, lib, ... }:

{
imports = [
 ./hardware-configuration.nix
];

  # Graphics & Video Drivers (NVIDIA + AMD Hybrid)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    prime = {
      offload.enable = true;
      amdgpuBusId = "PCI:4:0:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # Display and Desktop Managers
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
 programs.hyprland = {
    enable = true;
    withUWSM = true; # Universal Wayland Session Manager handles systemd integration nicely
    xwayland.enable = true; # Keep it true if you have legacy apps, false for pure Wayland
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # Audio (Pipewire)
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Input & Touchpad
  services.libinput.enable = true;

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Security & Sudo
  security.sudo.enable = true;
  security.sudo.wheelNeedsPassword = true;

  # Flatpak & Nix-LD
  services.flatpak.enable = true;
  programs.nix-ld.enable = true;

  # Steam Configuration
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Unfree Package Settings
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ 
    "steam" 
    "steam-original" 
    "steam-unwrapped" 
    "steam-run" 
  ];   

  # User Account
  users.users.tanush = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ]; 
    packages = with pkgs; [
      tree
      git
      brave
      telegram-desktop
      chromium
    ];
  };
  networking.networkmanager.enable = true;
# Bootloader configuration for UEFI
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # System Packages
  environment.systemPackages = with pkgs; [
    # Core Utilities / CLI
    vim-full
    neovim
    htop
    btop
    acpi
    v4l-utils
    wl-clipboard
    xclip
    brightnessctl
    playerctl
    
    # Hyprland / Wayland Ecosystem
    waybar
    kitty
    rofi
    dunst
    hyprpaper
    hyprlock
    grim
    slurp
    networkmanagerapplet
    swappy
    swayosd
    
    # Audio GUI/CLI
    pavucontrol
    pulsemixer
    bluetuith
    pamixer
    
    # Development Tools
    gcc
    cmake
    clang-tools
    go
    bun
    nodejs
    gemini-cli

    # Applications
    discord
    spotify
  ];

  programs.firefox.enable = true;

  # State Version
  system.stateVersion = "25.11"; 
}
