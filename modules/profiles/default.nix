{
  pkgs,
  vars,
  ...
}: {
  # Nix
  nix.settings = {
    experimental-features = ["nix-command" "flakes"];
    auto-optimise-store = true;
    trusted-users = ["@wheel"];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Packages
  environment = {
    systemPackages = import ./packages.nix {inherit pkgs;};

    variables = {
      EDITOR = "vim";
      SYSTEMD_EDITOR = "vim";
      VISUAL = "vim";
    };
  };

  # Locale: English UI, German formats
  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };
  };

  # User
  users.users.${vars.user} = {
    description = vars.user;
    hashedPassword = vars.password;
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.fish;
  };

  # Faster eval time
  documentation = {
    nixos.enable = false;
    man.cache.enable = false;
  };

  # Programs
  programs = {
    command-not-found.enable = false;
    fish.enable = true;
    nano.enable = false;
    nh = {
      enable = true;
      flake = "/home/${vars.user}/git/nixos/";
      clean = {
        enable = true;
        extraArgs = "--keep-since 7d";
      };
    };
  };

  # Security
  security.sudo.wheelNeedsPassword = true;

  # Services
  services = {
    journald.settings.Journal.SystemMaxUse = "1G";
    logind.settings.Login = {
      HandlePowerKey = "suspend";
      HandlePowerKeyLongPress = "poweroff";
    };

    # I/O schedulers per device type
    udev.extraRules = ''
      # NVMe SSDs: kyber, tuned for low latency and high parallelism
      ACTION=="add|change", KERNEL=="nvme?n?", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="kyber"

      # SATA SSDs and HDDs: bfq, tuned for desktop responsiveness
      ACTION=="add|change", KERNEL=="sd*", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="bfq"
      ACTION=="add|change", KERNEL=="sd*", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
    '';
  };

  # Disable coredumps
  systemd.coredump.enable = false;

  # Kernel tweaks for responsiveness
  boot.kernel.sysctl = {
    "vm.swappiness" = 10; # prefer zram, avoid SSD wear
    "vm.dirty_background_ratio" = 5; # write-back latency
    "vm.dirty_ratio" = 20;
  };

  system.stateVersion = "24.05";
}
