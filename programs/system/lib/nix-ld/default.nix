{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.lib.nix-ld;
in {
  options.modules.programs.lib.nix-ld = {enable = mkEnableOption "nix-ld";};

  config = mkIf cfg.enable {
    programs.nix-ld = {
      enable = true;
      libraries = with pkgs; [
        steam-run # NOTE: Needed for MarkdownPreview Neovim to run
      ];
    };
  };
}
