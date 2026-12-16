{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.security.cryptography;
in {
  options.modules.programs.security.cryptography = {enable = mkEnableOption "cryptography";};

  config = mkIf cfg.enable {
    environment = {
      systemPackages = with pkgs; [
        openssl
        pass
        age
        pinentry-qt
        gnupg
        keepassxc
      ];
    };
  };
}
