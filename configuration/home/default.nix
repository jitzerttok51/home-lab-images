{ config, lib, pkgs, sops-nix, ... }: { 
  
  imports = [
    sops-nix.homeManagerModules.sops
    ./nushell.nix
  ];

  sops.defaultSopsFile = ../../../secrets.yml;
  sops.defaultSopsFormat = "yaml";

  sops.age.sshKeyPaths = [ "/home/nixos/.ssh/id_ed25519" ];

  programs.home-manager.enable = true;

  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  home.stateVersion = "26.11"; 
}