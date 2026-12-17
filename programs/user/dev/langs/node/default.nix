{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.node;
in {
  options.modules.programs.dev.langs.node = {enable = mkEnableOption "node";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.nodejs_22
    ];
  };
}
