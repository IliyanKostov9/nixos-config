{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.downloader.flatpak;
in {
  options.modules.programs.downloader.flatpak = {enable = mkEnableOption "flatpak";};

  config = mkIf cfg.enable {
    services.flatpak.enable = true;
  };
}
