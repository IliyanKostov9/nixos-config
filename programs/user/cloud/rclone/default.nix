{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.cloud.rclone;
in {
  options.modules.programs.cloud.rclone = {enable = mkEnableOption "rclone";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.rclone
      pkgs.rclone-browser
    ];
  };
}
