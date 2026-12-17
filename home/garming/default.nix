_: {
  imports = [
    ../../programs/user
  ];

  config.modules.programs = {
    dev = {
      emulator = {
        default = "ghostty";
        ghostty.enable = true;
      };
      git = {
        git = {
          enable = true;
          userName = "garming";
          userEmail = "garming.@something.com";
        };
        git-extras.enable = true;
      };
      shell = {
        bash.enable = true;
        zsh = {
          enable = true;
          theme = "blue-bureau";
        };
      };
    };

    window-manager.sway = {
      enable = true;
      enable-laptop-display = false;
    };
    preferences.fonts = {
      name = "GoogleSansCode Nerd Font";
      size = 17;
    };

    entertainment.gaming.enable = true;
    vpn.openvpn.enable = false;
    office-suite.flameshot.enable = true;
  };
}
