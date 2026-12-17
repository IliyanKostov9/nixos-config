{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.office-suite.drawio;
in {
  options.modules.programs.office-suite.drawio = {enable = mkEnableOption "drawio";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.drawio
    ];
  };
}
