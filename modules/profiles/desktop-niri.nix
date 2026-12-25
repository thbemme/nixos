{
  config,
  pkgs,
  vars,
  ...
}:
{
  nix.settings = {
    extra-substituters = [
      "https://nix-cache.duxlabs.dev"
      "https://niri-epireyn.cachix.org"
    ];
    extra-trusted-public-keys = [
      "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
      "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA="
    ];
  };

  # Niri system requirements (compositor configured via home-manager)
  hardware.graphics.enable = true;
  security.polkit.enable = true;

  # Display manager (ly) + Niri session
  services.displayManager = {
    enable = true;
    generic.environment.XDG_CURRENT_DESKTOP = "X-NIXOS-SYSTEMD-AWARE";
    sessionPackages = [ config.home-manager.users.${vars.user}.programs.niri.package ];
    ly = {
      enable = true;
      settings = {
        animation = "matrix";
        auth_fails = 3;
        bigclock = "en";
        clear_password = true;
        default_input = "password";
        cmatrix_fg = "0xC11C84";
      };
    };
  };

  # XWayland for X11 apps on Wayland
  programs = {
    dconf.enable = true;
    xwayland.enable = true;
  };

  # Desktop services
  services = {
    accounts-daemon.enable = true;
    blueman.enable = true;
    gnome.gnome-keyring.enable = true;
    gvfs.enable = true;
    power-profiles-daemon.enable = true;
    upower.enable = true;
  };

  # Portals
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];
    config.common.default = [
      "gtk"
      "gnome"
    ];
  };

  # QT theming + native Wayland for Electron/Ozone apps
  qt.enable = true;
  environment.variables.NIXOS_OZONE_WL = "1";

  systemd.user.services.niri-flake-polkit.enable = false;

  # Home Manager
  home-manager.users.${vars.user} = import ../../home/profiles/desktop-niri.nix;
}
