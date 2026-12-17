{
  pkgs,
  config,
  ...
}: let
  terminal = config.modules.programs.dev.emulator.default;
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
      font = "${config.modules.programs.preferences.fonts.name}NerdFontMono-Regular";
      location = "center";
      terminal = "${pkgs.${terminal}}/bin/${terminal}";
      show-icons = false;
      modi = "drun,run";
    };
  };
}
