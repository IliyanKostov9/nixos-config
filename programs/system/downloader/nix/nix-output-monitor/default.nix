{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.downloader.nix.nix-output-monitor;
in {
  options.modules.programs.downloader.nix.nix-output-monitor = {enable = mkEnableOption "nix-output-monitor";};

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.nix-output-monitor
    ];
  };
}
