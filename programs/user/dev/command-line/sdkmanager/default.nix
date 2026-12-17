{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.command-line.sdkmanager;
in {
  options.modules.programs.dev.command-line.sdkmanager = {enable = mkEnableOption "sdkmanager";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.sdkmanager
    ];
  };
}
