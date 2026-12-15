{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    micro
    git
    wget
    fastfetch
    nftables
    procps
    screen
    ffmpeg
    statix
    cloudflared
    compsize
    pulseaudio
  ];

  programs.nano.enable = false;

  fonts.packages = with pkgs; [
    inter-nerdfont
  ];
}
