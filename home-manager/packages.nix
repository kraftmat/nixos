{ pkgs, pkgs-stable, inputs, yapfast, serein, ... }:

{
  home.packages = with pkgs; [
	jq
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
    bibata-cursors
    morewaita-icon-theme
    gh
    protonup-qt
    mangohud
    floorp-bin
    gvfs
    nerd-fonts.jetbrains-mono
    inter-nerdfont
    qbittorrent
    wineWow64Packages.stable
    materialgram
    thunderbird
    adw-gtk3
    (inputs.fjordlauncher.packages.${pkgs.stdenv.hostPlatform.system}.fjordlauncher.override {
      jdks = with pkgs; [ zulu zulu21 zulu17 temurin-bin-17 zulu8 zulu25 ];
    })
    lua
    inter
    go
    gamescope
    strawberry
    compsize
    valent
    opencode
	yapfast.packages.${pkgs.system}.default
	inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.default
	concord-tui
	fluxer-bin
	mumble
    umu-launcher
    lutris
    heroic
    winetricks
  ];
}
