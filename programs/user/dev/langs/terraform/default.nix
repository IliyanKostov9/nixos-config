{
  pkgs-unstable,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.terraform;
in {
  options.modules.programs.dev.langs.terraform = {enable = mkEnableOption "terraform";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs-unstable.terraform
    ];
  };
}
