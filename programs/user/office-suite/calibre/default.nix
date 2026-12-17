{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.office-suite.calibre;
in {
  options.modules.programs.office-suite.calibre = {enable = mkEnableOption "calibre";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.calibre
    ];
  };
}
