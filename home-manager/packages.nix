{ pkgs, pkgs-stable, inputs, yapfast, serein, ... }:

{
  home.packages = with pkgs; [
	jq
	kdePackages.kate
	appimage-run
  	wl-freeze
    xwayland-satellite
    wl-clipboard
    brightnessctl
    pwvucontrol
    libinput
    playerctl
    cliphist
    btop
    nautilus
    showtime
    loupe
    bitwarden-desktop
    bibata-cursors
    morewaita-icon-theme
    protonup-qt
    mangohud
    nerd-fonts.jetbrains-mono
    inter-nerdfont
    qbittorrent
    wineWow64Packages.stable
    materialgram
    adw-gtk3
    (inputs.fjordlauncher.packages.${pkgs.stdenv.hostPlatform.system}.fjordlauncher.override {
      jdks = with pkgs; [ zulu zulu21 zulu17 temurin-bin-17 zulu8 zulu25 ];
    })
    lua
    gamescope
    strawberry
    compsize
    valent
	fluxer-bin
	mumble
    umu-launcher
    lutris
    heroic
    winetricks
  ];
}
