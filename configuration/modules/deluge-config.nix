{ pkgs, config, ... }: {

  sops.secrets.deluge_auth = {
    mode = "0666";
  };

  services.deluge = {
   enable = true;
   web.enable = true;
   openFirewall = true;
   declarative = true;
   authFile = config.sops.secrets.deluge_auth.path;
   config = {
      download_location = "/mnt/Downloads/";
      allow_remote = true;
      daemon_port = 58846;
   };
  };

  networking.firewall.allowedTCPPorts = [ 8112 58846 ];
}