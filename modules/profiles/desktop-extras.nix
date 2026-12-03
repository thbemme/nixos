{
  pkgs,
  vars,
  ...
}: {
  # Desktop applications
  environment.systemPackages = with pkgs; [
    _64gram
    cryptomator
    ffmpeg-full
    gedit
    gimp3-with-plugins
    handbrake
    hunspell
    hunspellDicts.de_DE
    hunspellDicts.en_US
    krita
    libreoffice-stable
    lm_sensors
    loupe
    lyx
    nextcloud-client
    papers
    pika-backup
    remmina
    stellarium
    tenacity
    texliveBasic
    tor-browser
    transmission_4-gtk
  ];

  # AppImage support
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Home Manager
  home-manager.users.${vars.user} = import ../../home/profiles/desktop-extras.nix;
}
