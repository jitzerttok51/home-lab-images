{ pkgs, config, ... }: {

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

    virtualHosts."storage.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "http://192.168.0.235:9999/";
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

    virtualHosts."proxmox.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        proxyPass = "https://192.168.0.188:8006/";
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
    virtualHosts."nginx.prodanov-home.eu" = {

      useACMEHost = "prodanov-home.eu";
      addSSL = true;

      locations."/" = {
        root = "${pkgs.nginx}/html";
      };
    };
  };

  networking.firewall = {
    allowedTCPPorts = [ 80 443 53 ];
    allowedUDPPorts = [ 53 ];
  };

  services.dnsmasq = let 
    names = builtins.filter (name: name != "_")
          (builtins.attrNames config.services.nginx.virtualHosts);
    in {
    enable = true;
    resolveLocalQueries = false;
    settings = {
      listen-address = "192.168.0.157";
      bind-interfaces = true;
      no-resolv = true;
      server = [ "8.8.8.8" ];
      local = map (name: "/${name}/") names;
      host-record = map (name: "${name},192.168.0.157") names;
    };
  };
}