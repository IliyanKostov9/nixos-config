{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.dbms.sqlite;
in {
  options.modules.programs.dev.dbms.sqlite = {enable = mkEnableOption "sqlite";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.sqlite
    ];
  };
}
