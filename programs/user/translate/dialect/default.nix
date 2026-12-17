{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.translate.dialect;
in {
  options.modules.programs.translate.dialect = {enable = mkEnableOption "dialect";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.dialect
    ];
  };
}
