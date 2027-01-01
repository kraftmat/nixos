{ pkgs, ... }:

{
  xdg.enable = true;

  home.sessionVariables = {
    XDG_CURRENT_DESKTOP = "umbriel";
  };

  xdg.systemDirs.data = [ "${pkgs.adw-gtk3}/share" ];

  gtk = {
    enable = true;
    colorScheme = "dark";
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "org.gnome.Nautilus.desktop";
    };
  };


  dconf.settings = {
    "org/gnome/nautilus/preferences" = {
      show-image-thumbnails = "always";
    };
  };

  home.pointerCursor = {
  	enable = true; 
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  services.easyeffects.enable = true; 
}
