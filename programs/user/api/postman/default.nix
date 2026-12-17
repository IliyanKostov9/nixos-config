{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.api.postman;
in {
  options.modules.programs.api.postman = {enable = mkEnableOption "postman";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.postman
    ];
  };
}
