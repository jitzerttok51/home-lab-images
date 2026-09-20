{ pkgs, ...}: {
  services.qemuGuest.enable = true;
  proxmoxLXC.enable = true;
  
  networking = {
    useDHCP = false;                # Disable the legacy global DHCP
    interfaces.ens18.useDHCP = true; # Explicitly enable DHCP for Proxmox's NIC
  };
  # Ensure the interface is actually brought up
  systemd.network.enable = true;
  systemd.network.networks."10-ens18" = {
    matchConfig.Name = "ens18";
    networkConfig = {
      DHCP = "ipv4";
      IPv6AcceptRA = true;
    };
    # This ensures the link is forced UP
    linkConfig.RequiredForOnline = "yes";
  };
}