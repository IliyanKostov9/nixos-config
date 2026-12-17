{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.media.obs-studio;
in {
  options.modules.programs.media.obs-studio = {enable = mkEnableOption "obs-studio";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.obs-studio
    ];
  };
}
