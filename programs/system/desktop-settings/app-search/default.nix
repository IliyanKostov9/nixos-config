{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.desktop-settings.app-search;
in {
  options.modules.programs.desktop-settings.app-search = {enable = mkEnableOption "app-search";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      xfce.xfce4-appfinder
    ];
  };
}
