{ config, pkgs, ... }: {

  sops.secrets.tunnel_credentials_json = {
    mode = "0666";
  };

  environment.systemPackages = with pkgs; [
    cloudflared
  ];

  services.cloudflared = {
    enable = true;
    tunnels = {
      "26be004d-7d66-42c7-9f2c-def8d08d0a28" = {
        credentialsFile = config.sops.secrets.tunnel_credentials_json.path;
        default = "http_status:404";
        ingress = {
          "home-assistant.prodanov-home.eu" = "https://home-assistant.prodanov-home.eu";
          "jellyfin.prodanov-home.eu" = "https://jellyfin.prodanov-home.eu";
          "prodanov-home.eu" = "https://prodanov-home.eu";
        };
      };
    };
  };

  networking.firewall.allowedTCPPorts = [ 80 443 ];
}