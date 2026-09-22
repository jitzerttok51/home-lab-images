{ pkgs, ... }: {

  services.navidrome = {
    enable = true;
    settings = {
      Address = "0.0.0.0";
      Port = 4533;
      MusicFolder = "/mnt/Sermons";
    };
  };

  fileSystems."/mnt/Downloads" = {
    device = "/mnt/Downloads";
    fsType = "none";
    options = [ "bind" "rw" ];
    neededForBoot = false;
  };

  fileSystems."/mnt/Sermons" = {
    device = "/mnt/Sermons";
    fsType = "none";
    options = [ "bind" "rw" ];
    neededForBoot = false;
  };


  networking.firewall.allowedTCPPorts = [ 4533 ];
}