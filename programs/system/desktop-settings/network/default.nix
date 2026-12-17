{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.desktop-settings.network;
in {
  options.modules.programs.desktop-settings.network = {enable = mkEnableOption "network";};

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [networkmanagerapplet];
  };
}
