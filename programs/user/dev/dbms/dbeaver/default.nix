{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.dbms.dbeaver;
in {
  options.modules.programs.dev.dbms.dbeaver = {enable = mkEnableOption "dbeaver";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.dbeaver-bin
    ];
  };
}
