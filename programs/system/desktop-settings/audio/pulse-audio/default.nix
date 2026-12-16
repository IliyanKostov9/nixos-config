{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.desktop-settings.audio.pulse-audio;
in {
  options.modules.programs.desktop-settings.audio.pulse-audio = {enable = mkEnableOption "pulse-audio";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      pavucontrol
      pamixer
    ];
  };
}
