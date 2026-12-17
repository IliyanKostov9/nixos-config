{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.downloader.home-manager;
in {
  options.modules.programs.downloader.home-manager = {enable = mkEnableOption "home-manager";};

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.home-manager
    ];
  };
}
