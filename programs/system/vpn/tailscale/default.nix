{
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.vpn.tailscale;
in {
  options.modules.programs.vpn.tailscale = {enable = mkEnableOption "tailscale";};

  config = mkIf cfg.enable {
    services.tailscale.enable = true;
  };
}
