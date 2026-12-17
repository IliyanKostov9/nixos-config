{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.monitor;
in {
  options.modules.programs.monitor = {enable = mkEnableOption "monitor";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      htop
      hyfetch
    ];
  };
}
