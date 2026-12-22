{
  inputs,
  lib,
  modulesPath,
  ...
}:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    inputs.nixos-hardware.nixosModules.common-cpu-amd
    inputs.nixos-hardware.nixosModules.common-pc
    inputs.nixos-hardware.nixosModules.common-pc-laptop
    inputs.nixos-hardware.nixosModules.common-pc-ssd
  ];

  # Boot configuration
  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "ahci"
        "usb_storage"
        "sd_mod"
      ];
      kernelModules = [ ];
      luks.devices."rootfs" = {
        device = "/dev/disk/by-partlabel/root";
        bypassWorkqueues = true; # Improve SSD performance
        allowDiscards = true; # Enable fstrim (note: potential info leak)
      };
    };
    kernelModules = [ "kvm-amd" ];
    extraModulePackages = [ ];
    resumeDevice = "/dev/disk/by-label/rootfs";
    kernelParams = [ "resume_offset=4809977" ]; # btrfs inspect-internal map-swapfile -r /var/lib/swapfile
  };

  # Filesystem configuration
  fileSystems = {
    "/" = {
      label = "rootfs";
      fsType = "btrfs";
      options = [
        "subvol=root"
        "compress=zstd"
        "noatime"
      ];
    };
    "/home" = {
      label = "rootfs";
      fsType = "btrfs";
      options = [
        "subvol=home"
        "compress=zstd"
        "noatime"
      ];
    };
    "/nix" = {
      label = "rootfs";
      fsType = "btrfs";
      options = [
        "subvol=nix"
        "compress=zstd"
        "noatime"
      ];
    };
    "/boot" = {
      label = "boot";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };
  };

  # Swap configuration for hibernation
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024; # 16 GiB swap file
    }
  ];

  systemd.sleep.settings.Sleep = {
    # deep sleep is not supported sadly
    MemorySleepMode = "s2idle";
  };

  # Networking
  networking.useDHCP = lib.mkDefault true;

  # Platform
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  # Hardware-specific settings
  hardware.amdgpu.opencl.enable = true;
}
