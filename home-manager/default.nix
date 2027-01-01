{ ... }:

{
  imports = [
    ./noctalia.nix
    ./umbriel.nix
    ./qtct.nix

    ./packages.nix
    ./desktop.nix
    ./shell.nix
    ./git.nix
    ./terminal.nix
    ./obs.nix
    ./firefox.nix
    ./micro.nix
    ./equibop.nix
    ./mangohud.nix
  ];

  home.enableNixpkgsReleaseCheck = false;
}
