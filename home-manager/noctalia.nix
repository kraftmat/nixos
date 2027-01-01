{ config, pkgs, lib, hostConfig, inputs, ... }:

let
  brightness =
    if hostConfig.isLaptop then
      {
        monitor."eDP-1" = {
          backend = "backlight";
          backlight_device = "intel_backlight";
        };
      }
    else
      {
        enable_ddcutil = true;
        monitor."DP-1" = {
          backend = "ddcutil";
        };
      };
in
{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      shell = {
        font_family = "Inter Nerd Font";
        time_format = "{:%H:%M}";
        clipboard_enabled = true;
        launcher = {
        layout = "simple"; 
        categories = false; 
        	
        };
      };

      shell.panel.borders = false;

      wallpaper = {
        enabled = true;
        directory = "/etc/nixos/assets/wallpapers";
        default.path = "/etc/nixos/assets/wallpapers/1.jpg";
      };

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";
        pure_black_dark = false;

        templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "umbriel" "ghostty" "qt" "gtk3" "gtk4" "btop" "cava" ];
          enable_community_templates = true;
          community_ids = [ "pywalfox" "steam" "opencode" ];

          user = {
            fluxer = {
              enabled = true;
              input_path = "$XDG_CONFIG_HOME/noctalia/templates/fluxer.css";
              output_path = "$XDG_DATA_HOME/themes/matugen.css";
            };
            equibop = {
              enabled = true;
              input_path = "$XDG_CONFIG_HOME/noctalia/templates/equibop.css";
              output_path = "$XDG_CONFIG_HOME/equibop/settings/quickCss.css";
            };
          };
        };
      };

      lockscreen = {
        enabled = true;
        blurred_desktop = true;
      };

      brightness = brightness;

      system.monitor.enabled = true;
      weather.enabled = false;
      dock.enabled = false;

      plugins = {
        enabled = [ "local/nixgen" "noctalia/lyrics" ];
        source = [
          {
            name = "local";
            kind = "path";
            location = builtins.path {
              name = "noctalia-local-plugins";
              path = ./plugins;
            };
            enabled = true;
          }
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins}";
            enabled = true;
          }
        ];
      };

      bar.main = {
        layer = "top";
        position = "top";
        thickness = 36;
        background_opacity = 0;
        compositor_blur = true;
        radius = 0;
        margin_ends = 0;
        margin_edge = 0;
        padding = 8;
        widget_spacing = 5;
        shadow = false;
        auto_hide = false;
        reserve_space = true;

        capsule = true;
        capsule_fill = "surface_container";
        capsule_thickness = 0.70;
        capsule_radius = 7.0;
        capsule_padding = 9;
        capsule_opacity = 0.92;
        hover_highlight = false;

        start = [ "workspaces" "nixgen" "lyrics" ];
        center = [ "clock" ];
        end = [
          "microphone"
          "privacy"
          "tray"
          "sysmon-cpu"
          "sysmon-ram"
          "notifications"
          "keyboard_layout"
          "volume"
          "brightness"
          "battery"
          "session"
        ];
      };

      widget = {
        workspaces = {
          style = "regular";
          show_labels = false;
          capsule_radius = 7.0;
          inactive_pill_size = 1.0;
          active_pill_size = 1.4;
        };
        nixgen = {
          type = "local/nixgen:nixgen";
        };
        lyrics = {
          type = "noctalia/lyrics:bar";
          display_mode = "lyrics";
          show_glyph = false;
          auto_size = true;
          min_width = 200;
          max_width = 600;
          hide_when_no_media = true;
        };
        "sysmon-cpu" = {
          type = "sysmon";
          stat = "cpu_usage";
        };
        "sysmon-ram" = {
          type = "sysmon";
          stat = "ram_used";
        };
        microphone = {
          type = "volume";
          device = "input";
          show_glyph = true;
          show_label = true;
          mute_color = "error";
          hide_when_inactive = false;
        };
      };
    };
  };

  

  xdg.configFile = {
    "noctalia/templates/fluxer.css".source = ./cfg/noctalia-fluxer.css;
    "noctalia/templates/equibop.css".source = ./cfg/noctalia-equibop.css;
  };
}
