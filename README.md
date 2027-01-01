# NixOS конфигурация

Флейк с двумя хостами:

- `commodore64-pc` — стационарный ПК (AMD, NVIDIA, DP-1)
- `commodore64-laptop` — ноутбук (Intel, NVIDIA PRIME, eDP-1)

Рабочий стол: **Umbriel** (композитор) + **Noctalia** (оболочка), темы и шаблоны
генерятся декларативно через Home Manager.

## Пересборка

```sh
sudo nixos-rebuild switch --flake /etc/nixos#commodore64-pc
sudo nixos-rebuild switch --flake /etc/nixos#commodore64-laptop
```

Проверка конфигурации без пересборки:

```sh
nix eval .#nixosConfigurations.commodore64-pc.config.system.build.toplevel.drvPath
nix eval .#nixosConfigurations.commodore64-laptop.config.system.build.toplevel.drvPath
```
