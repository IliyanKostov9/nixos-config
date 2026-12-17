{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.go;
in {
  options.modules.programs.dev.langs.go = {enable = mkEnableOption "go";};

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      go
      delve
    ];
  };
}
