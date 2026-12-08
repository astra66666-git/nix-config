{ config, pkgs, ... }:

{
  # Hardware configuration
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Build limitatin
  nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
  };

  # Nix build optimization and Flakes
  nix.settings = {
    max-jobs = 2;
    cores = 3;
    auto-optimise-store = true;

    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Zram config
  zramSwap = {
        enable = true;
        algorithm = "lz4";
        memoryPercent = 50;
  };

  # Hostname
  networking.hostName = "nixos-astra";

  # Networking
  networking.networkmanager.enable = true;

  # Firewall
  networking.nftables.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # GVFS and removable storage
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs.xfce; [
      thunar-archive-plugin
    ];
 };
  services.tumbler.enable = true;

  # Keep LocalSearch/Tracker working under greetd + Niri
  systemd.user.settings.Manager = {
  DefaultEnvironment = "XDG_SESSION_CLASS=user";
  };

  # Use GTK4 OpenGL renderer 
  environment.sessionVariables = {
    GSK_RENDERER = "gl";
  };

  # AMD graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # AMD CPU microcode
  hardware.cpu.amd.updateMicrocode = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Power management
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.pulseaudio.enable = false;

  # Timezone
  time.timeZone = "Asia/Kolkata";

  # Niri Wayland compositor
  programs.niri.enable = true;

  # XDG Desktop Portal for Niri
  xdg.portal = {
  enable = true;
  extraPortals = [
    pkgs.xdg-desktop-portal-gtk
    pkgs.xdg-desktop-portal-gnome
   ];
  };

  # Niri supporting packages + Noctalia
  environment.systemPackages = with pkgs; [
        file-roller
        foot
        xwayland-satellite
        wl-clipboard
        brightnessctl
        noctalia
  ];

  # Greetd login manager
  services.greetd = {
    enable = true;

    settings.default_session = {
      command =
        "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd niri-session";

      user = "greeter";
    };
  };

  # Polkit
  security.polkit.enable = true;

  # User
  users.users.astra = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # AppImage support
  programs.appimage = {
    enable = true;
    binfmt = true;
  };


  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    fira-code
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  # HP printer support
  services.printing = {
    enable = true;
    drivers = [
      pkgs.hplipWithPlugin
    ];
  };

  # Preserve your actual installation state version
  system.stateVersion = "26.11";
}
