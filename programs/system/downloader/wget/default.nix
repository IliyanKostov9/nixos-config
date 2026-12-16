{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.downloader.wget;
in {
  options.modules.programs.downloader.wget = {enable = mkEnableOption "wget";};

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.wget
    ];
  };
}
