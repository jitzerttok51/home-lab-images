{
  description = "Store NixOS configurations for LXC images on home lab";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, sops-nix, ... }@inputs: let 
    commonModules = [
      home-manager.nixosModules.home-manager
      sops-nix.nixosModules.sops
    ];
    proxmoxModules = [
      "${nixpkgs}/nixos/modules/virtualisation/proxmox-lxc.nix"
      ./proxmox-config.nix
    ];
    commonSpecialArgs = { 
        inherit  
          sops-nix
          home-manager;
    };
  in {
    nixosConfigurations = {
      nginx-proxmox-lxc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { } // commonSpecialArgs;
        modules = [
          ./configuration/nginx-image.nix
        ] ++ commonModules ++ proxmoxModules;
      };
      cloudflare-tunnel-proxmox-lxc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { } // commonSpecialArgs;
        modules = [
          ./configuration/cloudflare-tunnel.nix
        ] ++ commonModules ++ proxmoxModules;
      };
      navidrome-proxmox-lxc = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { } // commonSpecialArgs;
        modules = [
          ./configuration/navidrome.nix
        ] ++ commonModules ++ proxmoxModules;
      };
    };

    packages.x86_64-linux = {
      nginx-proxmox-lxc = self.nixosConfigurations.nginx-proxmox-lxc.config.system.build.images.proxmox-lxc;
      cloudflare-tunnel-proxmox-lxc = self.nixosConfigurations.cloudflare-tunnel-proxmox-lxc.config.system.build.images.proxmox-lxc;
      navidrome-proxmox-lxc = self.nixosConfigurations.navidrome-proxmox-lxc.config.system.build.images.proxmox-lxc;
    };
  };
}
