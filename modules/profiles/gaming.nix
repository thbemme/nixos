{
  pkgs,
  pkgs-unstable,
  vars,
  ...
}: {
  # Gaming applications and compatibility tools
  environment.systemPackages =
    (with pkgs; [
      # Launchers / Steam integration
      adwsteamgtk
      heroic
      protonup-qt

      # Windows compatibility
      wineWow64Packages.staging
      winetricks
      cabextract

      # Classic / source-port gaming
      ecwolf
      gzdoom
      scummvm

      # Benchmarking
      furmark
    ])
    ++ (with pkgs-unstable; [
      rusty-path-of-building
    ]);

  programs = {
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    # Automatically applies performance optimizations
    # when supported games request them.
    gamemode.enable = true;

    # Useful for scaling, frame limiting, HDR, etc.
    gamescope = {
      enable = true;
      capSysNice = true;
    };
  };

  # Gaming-related kernel limits
  boot.kernel.sysctl = {
    "vm.max_map_count" = 1048576;
    "fs.file-max" = 524288;
  };

  home-manager.users.${vars.user} =
    import ../../home/profiles/gaming.nix;
}
