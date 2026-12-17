{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.media.gimp;
in {
  options.modules.programs.media.gimp = {enable = mkEnableOption "gimp";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.gimp
    ];
  };
}
