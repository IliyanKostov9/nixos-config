{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
with lib.types;
let
  cfg = config.modules.programs.window-manager.sway;
in {
  options.modules.programs.window-manager.sway = {
    enable = mkOption {
      type = bool;
      default = false;
      description = mkDoc ''
        Enable sway window manager
      '';
    };
  };

  config = mkIf cfg.enable {
    services.displayManager.defaultSession = "sway";
    security.polkit.enable = true;
    # NOTE: Used for external SSD card
    services.udisks2.enable = true;
    programs.xwayland.enable = false;

    programs.sway = {
      enable = true;
      package = pkgs.sway;
      wrapperFeatures.gtk = true;
      extraPackages = with pkgs; [
        swaybg
        qt5.qtwayland
        wl-clipboard
      ];
    };
  };
}
