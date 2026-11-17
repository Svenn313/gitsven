{ config, lib, pkgs, ... }:
{
  options.modules.battlenet.enable = lib.mkEnableOption "Battle.net (via Lutris) for World of Warcraft";

  config = lib.mkIf config.modules.battlenet.enable {
    home.packages = [ pkgs.lutris ];
  };
}
