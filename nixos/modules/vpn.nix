{ ... }:

{
  imports = [ ./zapret.nix ];

  services.yggdrasil = {
    enable = true;
    persistentKeys = true;
    settings = {
      Peers = [
	tls://mskaeza.i113d.ru:12632
	tls://yg-vvo.magicum.net:29331
	tls://cm1.wwire.su:2231
	tls://mskaeza.i113d.ru:12632
	tls://daiyousei.nadeko.net:44442
     ];
      MulticastInterfaces = [ ];
    };
  };
  services.yggdrasil-jumper = {
  	enable = true;
  	detectWireguard = true; 
  };

  services.cloudflare-warp.enable = true;

  services.tailscale.enable = true;

  # ── Throne ────────────────────────────────────────────────────────────────
  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
}
