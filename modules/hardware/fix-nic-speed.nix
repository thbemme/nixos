{ pkgs, ... }: {
  services.udev.extraRules = ''
    SUBSYSTEM=="net", ACTION=="add", KERNEL=="enp37s0", \
      RUN+="${pkgs.ethtool}/bin/ethtool -s $name speed 1000 duplex full autoneg on"
  '';
}
