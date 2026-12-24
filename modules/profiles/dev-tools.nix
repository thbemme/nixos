{
  pkgs,
  pkgs-unstable,
  vars,
  ...
}:
{
  # Development and CLI tools
  environment.systemPackages =
    (with pkgs; [
      # Android development
      android-tools
      scrcpy

      # Nix tooling
      nix-output-monitor
      nix-prefetch-git
      nix-update
      nixpkgs-review

      # Version control and docs
      delta
      gh
      glow

      # Build toolchain
      gnumake
      gperf
      jdk
      libxml2
      lzop
      m4
      ncurses5
      openssl
      perl
      schedtool
      zlib

      # Formatting and linting
      prettier
      rustfmt
      shellcheck
      shfmt

      # System inspection
      moreutils
      procps

      # Misc
      thonny
      unzip
      util-linux
      zip

      # formatters and linters
      deadnix # nix
      nixfmt-rs # nix
      statix # nix
    ])
    ++ (with pkgs-unstable; [
      android-studio
    ]);

  users.users.${vars.user}.extraGroups = [
    "kvm"
    "adbusers"
    "dialout"
  ];

  # Compressed swap in RAM
  zramSwap.memoryPercent = 100;
}
