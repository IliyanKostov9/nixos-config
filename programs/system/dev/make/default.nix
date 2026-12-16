{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.make;
in {
  options.modules.programs.dev.make = {enable = mkEnableOption "make";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      gnumake
      # cmake
    ];
  };
}
