{vars, ...}: {
  # Desktop (X11/Wayland keymap)
  services.xserver = {
    enable = true;
    xkb = {
      layout = "de";
      variant = "nodeadkeys";
    };
  };

  # Automatic timezone
  services.automatic-timezoned.enable = true;

  # Sound: PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Larger quantum to avoid crackling
    extraConfig.pipewire."98-crackling-fix"."context.properties" = {
      "default.clock.quantum" = 1024;
      "default.clock.min-quantum" = 1024;
      "default.clock.max-quantum" = 8192;
    };
  };

  # Networking
  networking.networkmanager.enable = true;
  users.users.${vars.user}.extraGroups = ["networkmanager"];

  # Process scheduling
  services.system76-scheduler = {
    enable = true;
    useStockConfig = true;
  };

  # Bluetooth: enabled, but powered off at boot
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings = {
      General = {
        # Show battery charge of connected devices on supported adapters
        Experimental = true;
        # Other devices can connect faster, at the cost of power consumption
        FastConnectable = true;
      };
      Policy.AutoEnable = true; # Enable all controllers when found
    };
  };

  # Kill applications on OOM, before the desktop locks up
  services.earlyoom = {
    enable = true;
    enableNotifications = true;
    freeMemThreshold = 20;
    extraArgs = [
      # Avoid killing important system and desktop processes
      "--avoid"
      "^(systemd|kernel|init|dbus|NetworkManager|pipewire)$"
      "--avoid"
      "^(gnome-shell|wayland|niri|dms)$"
      "--avoid"
      "^(gdm|sddm|lightdm|greetd)$"
      # Prefer killing these first
      "--prefer"
      "^(chrome|chromium|firefox|librewolf|electron)$"
      "--prefer"
      "^(java|node|python|ruby)$"
    ];
  };

  # Home Manager
  home-manager.users.${vars.user} = import ../../home/profiles/desktop-minimal.nix;
}
