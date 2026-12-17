{ ... }:

{
  imports = [
    # Core
    ./core/boot.nix
    ./core/networking.nix
    ./core/locale.nix
    ./core/users.nix
    ./core/vm.nix

    # Desktop
    ./desktop/sway.nix
    ./desktop/pipewire.nix
    ./desktop/fonts.nix

    # Virtualization
    ./virtualization/docker.nix
    ./virtualization/libvirt.nix

    # Hardware
    ./hardware/bluetooth.nix
    ./hardware/storage.nix

    # Security
    ./security/hardening.nix
    ./security/polkit.nix
    ./security/sops.nix
    ./security/yubikey.nix
  ];
}
