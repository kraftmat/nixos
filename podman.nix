{ config, lib, pkgs, ... }:
{
  virtualisation.podman = {
      enable = true;
      dockerCompat = true;
      dockerSocket.enable = true;
      defaultNetwork.settings.dns_enabled = true;
      extraPackages = [ pkgs.btrfs-progs ];
    };
  
    virtualisation.containers.storage.settings = {
      storage = {
        driver = "btrfs";
        runroot = "/run/containers/storage";
        graphroot = "/var/lib/containers/storage";
      };
    };
  
    environment.systemPackages = with pkgs; [
      podman-compose
    ];
}
