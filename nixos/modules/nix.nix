{ ... }:

{
  nixpkgs.config.problems.handlers."gtk+".broken = "warn";
  nix.settings = {
    substituters = [
      "https://cache.nixos.org"
      "https://unmojang.cachix.org"
      "https://noctalia.cachix.org"
    ];
    trusted-public-keys = [
      "unmojang.cachix.org-1:OfHnbBNduZ6Smx9oNbLFbYyvOWSoxb2uPcnXPj4EDQY="
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
    trusted-users = [ "root" "kraftmat" ];
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    min-free = 3 * 1024 * 1024 * 1024;
    max-free = 10 * 1024 * 1024 * 1024;
  };

  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 7d";
  };
}
