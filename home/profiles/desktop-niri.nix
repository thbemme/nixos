{ pkgs, ... }: {
  imports = [
    ../apps/dms
    ../apps/mpv.nix
    ../apps/niri
    ../apps/rmpc.nix
    ../apps/yazi.nix
  ];

  home.packages = with pkgs; [
    brightnessctl
    kdePackages.qt6ct
    libqalculate
    organicmaps
    nautilus
    playerctl
    pwvucontrol
    qalculate-gtk
    simple-scan
    xwayland-satellite
  ];

  home.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    GDK_BACKEND = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
    MOZ_WEBRENDER = "1";
    NIXOS_OZONE_WL = "1";
    OZONE_PLATFORM = "wayland";
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt5ct";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    SDL_VIDEODRIVER = "wayland";
    XDG_CURRENT_DESKTOP = "niri";
    XDG_SESSION_TYPE = "wayland";
  };

  services = {
    easyeffects.enable = true;
    gnome-keyring.enable = true;
    udiskie.enable = true;
  };
}
