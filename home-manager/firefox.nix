{ config, pkgs, ... }:

let
  materialFoxSource = ../assets/chrome;

  materialFox = pkgs.runCommand "material-fox" { } ''
    mkdir -p "$out"
    cp -R ${materialFoxSource}/. "$out/"
    chmod -R u+w "$out"

    rm -f "$out/theme-material-blue.css"
    ln -s "${config.home.homeDirectory}/.config/dms/firefox.css" \
      "$out/theme-material-blue.css"
  '';
in
{
  programs.firefox = {
    enable = true;

    policies = {
      DisableFirefoxAccounts = true;
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisableFirefoxScreenshots = true;
      DisableFeedbackCommands = true;
      DisablePocket = true;

      FirefoxHome = {
        Search = true;
        TopSites = false;
        SponsoredTopSites = false;
        Highlights = false;
        Pocket = false;
        SponsoredPocket = false;
        Stories = false;
        SponsoredStories = false;
        Snippets = false;
      };

      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        ImproveSuggest = false;
      };

      UserMessaging = {
        ExtensionRecommendations = false;
        UrlbarInterventions = false;
        MoreFromMozilla = false;
        FirefoxLabs = false;
      };

      ExtensionSettings = {
        "*" = {
          installation_mode = "allowed";
        };

        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };

        "bw-lite@bensarmiento.com" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bw-lite@bensarmiento.com/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      search = {
        force = true;
        default = "ddg";
        privateDefault = "ddg";
        order = [ "ddg" ];
      };

      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = false;
        "svg.context-properties.content.enabled" = true;
        "userChrome.theme-material" = true;
      };

       userChrome = ''
        @import url("file://${materialFox}/userChrome.css");

          * {
                animation: none !important;
                transition: none !important;
      }
      '';


      userContent = ''
        @import url("file://${materialFox}/userContent.css");
      '';
    };
  };
}
