{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.build-tools.gradle;
in {
  options.modules.programs.dev.build-tools.gradle = {enable = mkEnableOption "gradle";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.gradle
    ];
  };
}
