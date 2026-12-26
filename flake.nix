{

inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";

  chaotic.url = "github:chaotic-cx/nyx";

  home-manager.url = "github:nix-community/home-manager/master";
  home-manager.inputs.nixpkgs.follows = "nixpkgs";

  nur.url = "github:nix-community/NUR";

  dms.url = "github:AvengeMedia/DankMaterialShell/stable";
  dms.inputs.nixpkgs.follows = "nixpkgs";

  dms-plugin-registry.url = "github:AvengeMedia/dms-plugin-registry";
  dms-plugin-registry.inputs.nixpkgs.follows = "nixpkgs";

  fjordlauncher.url = "github:unmojang/FjordLauncher";
  fjordlauncher.inputs.nixpkgs.follows = "nixpkgs";
};


  outputs = { nixpkgs, nixpkgs-stable, chaotic, home-manager, nur, ... } @ inputs:
    let
      system = "x86_64-linux";

      sharedOverlays = [
        nur.overlays.default
        chaotic.overlays.default
      ];

      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };

      mkHost = name:
        let
          hostName = "commodore64-${name}";
        in
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs hostName pkgs-stable;
            inherit (inputs) dms dms-plugin-registry fjordlauncher chaotic;
          };
          modules = [
            ./hosts/${name}
            ./nixos
            home-manager.nixosModules.home-manager
            { home-manager.overwriteBackup = true; home-manager.backupFileExtension = "backup"; }
            { nixpkgs.overlays = sharedOverlays; }
          ] ++ nixpkgs.lib.optionals (name == "pc") [
            chaotic.nixosModules.cachyos-eac
          ];
        };
    in
    {
      nixosConfigurations = builtins.listToAttrs (map
        (name: { name = "commodore64-${name}"; value = mkHost name; })
        [ "pc" "laptop" ]);
    };
}
