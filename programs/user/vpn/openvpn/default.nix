{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.vpn.openvpn;
in {
  options.modules.programs.vpn.openvpn = {enable = mkEnableOption "openvpn";};

  config = mkIf cfg.enable {
    home.packages = [
      pkgs.openvpn3
    ];
  };
}
