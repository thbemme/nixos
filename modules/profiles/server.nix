{
  inputs,
  pkgs,
  useUnstable,
  vars,
  ...
}: {
  # System utilities
  environment.systemPackages = with pkgs; [
    eza
    grc
    htop
    openssl

    # Vim with plugins and custom configuration
    (vim-full.customize {
      name = "vim";

      vimrcConfig = {
        packages.myplugins.start = with vimPlugins; [
          vim-lastplace
        ];

        customRC = ''
          set backspace=indent,eol,start
          set expandtab
          set history=100
          set hlsearch
          set ignorecase
          set smartcase
          set number
          set shiftround
          set shiftwidth=2
          set tabstop=2
          set softtabstop=2
          set autoindent

          syntax on
          filetype plugin indent on

          hi Normal guibg=NONE ctermbg=NONE
        '';
      };
    })
  ];

  # Home Manager
  imports = [inputs.home-manager.nixosModules.home-manager];
  home-manager = {
    extraSpecialArgs = {
      inherit inputs vars useUnstable;
    };

    backupFileExtension = "hm-back";

    users.${vars.user} =
      import ../../home/profiles/server.nix;
  };
}
