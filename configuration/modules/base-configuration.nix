{ pkgs, ... }: {
  # 1. Essential Packages
  environment.systemPackages = with pkgs; [
    curl
    htop
    ghostty.terminfo
    fastfetch
  ];

  documentation.enable = false;
  documentation.doc.enable = false;
  documentation.info.enable = false;
  documentation.nixos.enable = false;

  fonts.fontconfig.enable = false;
  environment.defaultPackages = [];
  programs.bash.completion.enable = false;

  boot.isContainer = true;
  hardware.enableRedistributableFirmware = false;

  sops.defaultSopsFile = ../../secrets.yml;
  sops.defaultSopsFormat = "yaml";

  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  security.sudo.wheelNeedsPassword = false;

  virtualisation = {
    # How big would the generated image be
    diskSize = 8192;
  };

  # The default 'nixos' user is common, but let's define a user
  users.users.nixos = {
    isNormalUser = true;
    
    # wheel enables sudo for the user and docker adds docker management
    extraGroups = [ "wheel" ];
    initialPassword = "nixos";  # Change this after first login!
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPr6HhOaZljD1AABWYyAE6dM9fQYrF7XhHc6P42fWs2k"
    ];
  };

  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPr6HhOaZljD1AABWYyAE6dM9fQYrF7XhHc6P42fWs2k" 
  ];

  # 4. Networking
  networking = {
    hostName = "navidrome";
    firewall = {
      enable = true;
      allowedTCPPorts = [ 
        22   # SSH (usually open by default if services.openssh.enable is true)
      ];
    };
  };
  
  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "yes";
  };

  users.defaultUserShell = pkgs.bash;

  users.users.root = {
    shell = pkgs.bash;
    home = "/root";
  };
  
  nix.settings = {
    # Allow the 'nixos' user to push configurations to the store
    trusted-users = [ "root" "nixos" ];
    experimental-features = [ "nix-command" "flakes" ];
  };
}