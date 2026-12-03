{
  pkgs,
  vars,
  ...
}: {
  # Security auditing and penetration testing
  environment.systemPackages = with pkgs; [
    # Network discovery
    nmap
    subfinder

    # Web security
    gobuster
    nikto
    # wapiti

    # System auditing
    lynis
    ssh-audit
  ];

  # Network packet analysis
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  # Allow packet capture without running Wireshark as root
  users.users.${vars.user}.extraGroups = [
    "wireshark"
  ];
}
