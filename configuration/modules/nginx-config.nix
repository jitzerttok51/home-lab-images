{ pkgs, ... }: {

  services.nginx = {

    enable = true;
    recommendedTlsSettings = true;

    virtualHosts."home-assistant.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "http://192.168.0.24:8123/";
        proxyWebsockets = true;
        extraConfig = ''
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;

          proxy_max_temp_file_size 0;
        '';
      };
    };

    virtualHosts."jellyfin.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "http://192.168.0.82:8096/";
        proxyWebsockets = true;
        extraConfig = ''
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;

          proxy_max_temp_file_size 0;
        '';
      };
    };

    virtualHosts."navidrome.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "http://192.168.0.112:4533/";
        proxyWebsockets = true;
        extraConfig = ''
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;

          proxy_max_temp_file_size 0;
        '';
      };
    };

    virtualHosts."deluge.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "http://192.168.0.112:8112/";
        proxyWebsockets = true;
        extraConfig = ''
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;

          proxy_max_temp_file_size 0;
        '';
      };
    };

    # Unifi DNS A record for this
    virtualHosts."prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        root = "${pkgs.nginx}/html";
      };
    };
  };

  networking.firewall.allowedTCPPorts = [ 80 443 ];
}