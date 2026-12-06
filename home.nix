{ config, pkgs, user, ... }:

{
  home.username = user;
  home.homeDirectory = "/home/${user}";
  home.stateVersion = "24.11";

  # Programas para el día a día
  home.packages = with pkgs; [
    firefox          # Navegador web
    kitty            # Terminal con aceleración GPU
    wofi             # Lanzador de aplicaciones
    waybar           # Barra de estado
    mako             # Demonio de notificaciones
    swww             # Fondo de pantalla
    xfce.thunar      # Gestor de archivos gráfico
    grim             # Capturas de pantalla en Wayland
    slurp            # Selección de área para capturas
    wl-clipboard     # Portapapeles en Wayland
    brightnessctl    # Control de brillo (laptops)
    btop             # Monitor de recursos
    mpv              # Reproductor multimedia
    imv              # Visor de imágenes
  ];

  # Configuración base de Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
      "$terminal" = "kitty";
      "$menu" = "wofi --show drun";
      "$fileManager" = "thunar";

      monitor = ",preferred,auto,1";

      exec-once = [
        "waybar"
        "mako"
        "nm-applet --indicator"
        "blueman-applet"
      ];

      input = {
        kb_layout = "latam";
        follow_mouse = 1;
        touchpad.natural_scroll = true;
      };

      general = {
        gaps_in = 5;
        gaps_out = 10;
        border_size = 2;
        layout = "dwindle";
      };

      decoration = {
        rounding = 8;
      };

      # Atajos de teclado esenciales
      bind = [
        "$mod, Return, exec, $terminal"
        "$mod, D, exec, $menu"
        "$mod, E, exec, $fileManager"
        "$mod, Q, killactive"
        "$mod, M, exit"
        "$mod, F, fullscreen"
        "$mod, V, togglefloating"
        ", Print, exec, grim -g \"$(slurp)\" - | wl-copy"

        # Mover foco entre ventanas
        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"

        # Cambiar de escritorio (workspaces 1-5)
        "$mod, 1, workspace, 1"
        "$mod, 2, workspace, 2"
        "$mod, 3, workspace, 3"
        "$mod, 4, workspace, 4"
        "$mod, 5, workspace, 5"

        # Mover ventana a escritorio
        "$mod SHIFT, 1, movetoworkspace, 1"
        "$mod SHIFT, 2, movetoworkspace, 2"
        "$mod SHIFT, 3, movetoworkspace, 3"
        "$mod SHIFT, 4, movetoworkspace, 4"
        "$mod SHIFT, 5, movetoworkspace, 5"
      ];

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
    };
  };

  programs.home-manager.enable = true;
}
