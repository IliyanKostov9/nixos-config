{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.kotlin;
in {
  options.modules.programs.dev.langs.kotlin = {enable = mkEnableOption "kotlin";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.kotlin
    ];
  };
}
