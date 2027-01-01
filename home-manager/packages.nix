{ pkgs, pkgs-stable, inputs, ... }:

{
  home.packages = with pkgs; [
  	cava
	jq
	opencode
	kdePackages.kate
	appimage-run
  	wl-freeze
    wl-clipboard
    brightnessctl
    pwvucontrol
    libinput
    playerctl
    btop
    nautilus
    showtime
    loupe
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
	pkgs-stable.mumble
    umu-launcher
    lutris
    heroic
    winetricks
  ];
}
