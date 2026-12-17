{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.jdk;
in {
  options.modules.programs.dev.langs.jdk = {enable = mkEnableOption "jdk";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.jdk
    ];
  };
}
