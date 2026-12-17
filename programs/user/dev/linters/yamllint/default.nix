{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.linters.yamllint;
in {
  options.modules.programs.dev.linters.yamllint = {enable = mkEnableOption "yamllint";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.yamllint
    ];
  };
}
