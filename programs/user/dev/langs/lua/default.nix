{
  pkgs,
  lib,
  config,
  ...
}:
with lib;
let
  cfg = config.modules.programs.dev.langs.lua;
in {
  options.modules.programs.dev.langs.lua = {enable = mkEnableOption "lua";};

  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      lua
      luajitPackages.luarocks # Needed for neovim
    ];
  };
}
