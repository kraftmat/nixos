
```sh
sudo nixos-rebuild switch --flake /etc/nixos#commodore64-pc
sudo nixos-rebuild switch --flake /etc/nixos#commodore64-laptop
```
```sh
nix eval .#nixosConfigurations.commodore64-pc.config.system.build.toplevel.drvPath
nix eval .#nixosConfigurations.commodore64-laptop.config.system.build.toplevel.drvPath
```
