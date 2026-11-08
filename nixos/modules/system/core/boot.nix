{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.tmp.useTmpfs = true;
  boot.tmp.cleanOnBoot = true;

  # Paramètres kernel pour GPU AMD ThinkPad (stabilité Wayland / pas de scintillements)
  boot.kernelParams = [
    "amdgpu.sg_display=0"
    "amdgpu.dcdebugmask=0x10"
  ];

  # Microcodes et firmwares propriétaires
  hardware.enableRedistributableFirmware = true;
  hardware.enableAllFirmware = true;

  # Mises à jour de microcode ThinkPad et périphériques USB-C / Docks
  services.fwupd.enable = true;

  # Support pour exécuter des binaires non patchés (Go, Python, VS Code server, Terraform providers)
  programs.nix-ld.enable = true;

  # Sysctl réseau
  boot.kernel.sysctl = {
    "net.ipv4.conf.all.rp_filter" = 0;
    "net.ipv4.conf.default.rp_filter" = 0;
  };
}
