{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.desktop-settings.magic-mouse;
in {
  options.modules.programs.desktop-settings.magic-mouse = {enable = mkEnableOption "magic-mouse";};

  config = mkIf cfg.enable {
    hardware.uinput.enable = true;
    services.mousetouch = {
      enable = true;
      package = pkgs.mousetouch;
    };
  };
}
