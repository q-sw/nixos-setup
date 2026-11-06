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

    # Hardware
    ./hardware/bluetooth.nix

    # Security
    ./security/polkit.nix
    ./security/sops.nix
  ];
}
