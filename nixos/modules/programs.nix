{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
  };
  
  programs.gamemode.enable = true;
}
