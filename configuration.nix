{ config, pkgs, user, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Arranque UEFI
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Red y Bluetooth
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Zona horaria e idioma
  time.timeZone = "America/Mexico_City";
  i18n.defaultLocale = "es_MX.UTF-8";
  console.keyMap = "la-latin1";

  # Flakes y optimización del Nix Store
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };
  nixpkgs.config.allowUnfree = true;

  # Gráficos y aceleración por hardware
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Audio con PipeWire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Gestor de inicio de sesión (SDDM) e Hyprland
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
  };
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Portales XDG (necesarios para compartir pantalla y selectores de archivos)
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  # Usuario principal
  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
  };

  # Fuentes para interfaz e íconos de barra
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    jetbrains-mono
    nerd-fonts.jetbrains-mono
  ];

  # Paquetes esenciales del sistema
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    unzip
    pavucontrol      # Control de volumen gráfico
    networkmanagerapplet
  ];

  system.stateVersion = "26.11"; # Mantén el valor generado en tu instalación
}
