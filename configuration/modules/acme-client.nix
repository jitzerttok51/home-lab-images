{ pkgs, config, ... }: {

  sops.secrets.dns_challange_creds = {
    mode = "0666";
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "Nikolay.Prodanov@proton.me";
  };

  security.acme.certs."prodanov-home.eu" = {
    domain = "prodanov-home.eu";
    extraDomainNames = [ "*.prodanov-home.eu" ]; # if you want a wildcard
    dnsProvider = "cloudflare";
    environmentFile = config.sops.secrets.dns_challange_creds.path;
    group = "nginx";
  };

  # security.acme = {
  #   acceptTerms = true;
  #   defaults = {
  #     email = "admin@navidrome.lan";
  #     server = "https://navidrome.lan:8443/acme/local-acme/directory";
  #   };
  # };
}