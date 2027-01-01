{ inputs, pkgs, ... }:

{
  programs.umbriel = {
    enable = true;
    package = inputs.umbriel.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  programs.fish.enable = true;

#  programs.kdeconnect = {
#    enable = true;
#    package = pkgs.valent;  не нужно 4235
#  };

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };

  security.polkit.enable = true;
  services.gvfs.enable = true;

  # ly
  services.displayManager.ly = {
    enable = true;
    settings = {
      animation = "dur_file";
      dur_file_path = "${../../assets/blackhole-smooth-240x67.dur}";
      full_color = true;
      bigclock = true;
    };
  };
}


