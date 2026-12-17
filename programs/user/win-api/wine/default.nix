{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.win-api.wine;
in {
  options.modules.programs.win-api.wine = {enable = mkEnableOption "wine";};

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      wineWowPackages.waylandFull
      winetricks
    ];
  };
}
