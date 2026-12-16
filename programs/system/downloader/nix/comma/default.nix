{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.downloader.nix.comma;
in {
  options.modules.programs.downloader.nix.comma = {enable = mkEnableOption "comma";};

  config = mkIf cfg.enable {
    environment.systemPackages = [
      pkgs.comma
    ];
  };
}
