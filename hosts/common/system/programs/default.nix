{pkgs, ...}: {
  fonts.packages = with pkgs.nerd-fonts; [
    googlesanscode
  ];
  fonts.fontconfig.defaultFonts = {
    sansSerif = ["GoogleSansCode Nerd Font Propo"];
    monospace = ["GoogleSansCode Nerd Font Mono"];
  };

  programs = {
    zsh.enable = true;
    gnupg.agent.enable = true;
    # NOTE: GNOME only
    dconf.enable = true;
    firefox.enable = false;
    neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = false;
    };
  };
}
