{
  pkgs,
  config,
  ...
}: let
  terminal = config.modules.dev.emulator.default;
in {
  imports = [
    ./i3wm
    ./qtile
    ./sway
  ];

  # Select theme:  "rofi-theme-selector";
  programs.rofi = {
    enable = true;
    theme = "dmenu";
    settings = {
      font = "${config.modules.preferences.fonts.name}NerdFontMono-Regular";
      location = "center";
      terminal = "${pkgs.${terminal}}/bin/${terminal}";
      show-icons = false;
      modi = "drun,run";
    };
  };
}
