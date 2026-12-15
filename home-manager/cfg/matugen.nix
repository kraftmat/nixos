{ config, pkgs, lib, ... }:
{
  xdg.configFile."matugen/templates/fluxer.css".source = ../cfg/dank-fluxer.css; # ~/.local/share/themes/matugen.css в настройках тем ыыы

  xdg.configFile."matugen/config.toml" = {
    text = ''
      [config]

      [templates.fluxer]
      input_path = "${config.home.homeDirectory}/.config/matugen/templates/fluxer.css"
      output_path = "${config.home.homeDirectory}/.local/share/themes/matugen.css"
    '';
    force = true;
  };
}
