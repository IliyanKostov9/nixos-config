{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.build-tools.maven;
in {
  options.modules.programs.dev.build-tools.maven = {enable = mkEnableOption "maven";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.maven
    ];
  };
}
