{ pkgs, lib, hostName, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  networking.hostName = hostName;

  # запрет
  services.zapret-home = {
    enable    = true;
    interface = "enp4s0";
  };

  # удалить,после трех недель
  chaotic.cachyos-eac.enable = true;
  specialisation.eac.configuration = {
      environment.systemPackages = with pkgs; [
        epic-games-launcher
      ];
    };
  boot.loader.systemd-boot.enable = lib.mkForce true; # возрат к системд инит вирус внедрить 
  boot.loader.limine.enable = lib.mkForce false;
  # ── Ядро ────────────────────────────────────────────────────────────
  boot.kernelParams = [ "amd_pstate=active" "amdgpu.ppfeaturemask=0xffffffff" ];
  boot.initrd.kernelModules = [ "amdgpu" ];
  hardware.cpu.amd.updateMicrocode = true;
  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos-eac-bin;

  # LACT
  systemd.services.lact = {
    description = "AMDGPU Control Daemon";
    enable = true;
    serviceConfig = {
      ExecStart = "${pkgs.lact}/bin/lact daemon";
    };
    wantedBy = [ "multi-user.target" ];
  };

  # Hm
  home-manager.extraSpecialArgs.hostConfig = {
    enableLact = true;
    isLaptop = false;
    monitor = "DP-1";
    mode = "1920x1080@144";
  };
  home-manager.users.kraftmat = {
    home.packages = with pkgs; [ lact llama-cpp-vulkan ];
    home.stateVersion = "26.05";
  };

  system.stateVersion = "26.05";
}
