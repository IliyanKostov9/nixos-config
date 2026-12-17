{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.emulator.macos;
in {
  options.modules.programs.dev.emulator.macos = {enable = mkEnableOption "macos";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.darling
    ];
  };
}
