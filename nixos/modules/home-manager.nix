{ inputs, hostName, pkgs-stable, ... }:

{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";

    extraSpecialArgs = {
      inherit inputs hostName pkgs-stable;
      flakePath = "/etc/nixos#${hostName}";
    };

    users.kraftmat = {
      imports = [
        inputs.noctalia.homeModules.default
        ../../home-manager
      ];
    };
  };
}
