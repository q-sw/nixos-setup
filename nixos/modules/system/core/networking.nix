{ ... }:

{
  networking.hostName = "thinkpad";
  networking.networkmanager.enable = true;

  # Split DNS pour le homelab via systemd-resolved
  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNS = [ "172.18.100.53" ];
        Domains = [ "~homelab.local" ];
      };
    };
  };
}
