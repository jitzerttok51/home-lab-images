{ pkgs,  sops-nix, ... }: {

  imports = [
    ./modules/base-configuration.nix
    ./modules/navidrome-config.nix
    ./modules/deluge-config.nix
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit sops-nix;
    };
    users = {
      nixos = import ./home;
      root = {
        home.stateVersion = "24.11";

        # Explicitly enable bash integration so PATH and aliases are generated
        programs.bash = {
          enable = true;
        };
      };
    };
  };

  system.stateVersion = "24.11"; # Match this to your nixpkgs version
}