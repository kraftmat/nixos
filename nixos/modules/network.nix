{ ... }:

{
  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "systemd-resolved";
  services.resolved.enable = true;
  networking.nameservers = [
    "1.1.1.1"
    "1.0.0.1"
    "8.8.8.8"
    "8.8.4.4"
    "77.88.8.8"
    "77.88.8.1"
  ];

  networking.firewall = {
    enable = true;
  };

  # ssh
  services.openssh.enable = true;
  services.openssh.ports = [ 2222 ];
  services.openssh.openFirewall = false;
}
