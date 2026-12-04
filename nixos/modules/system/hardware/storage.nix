{ pkgs, ... }:

{
  # Démon D-Bus udisks2 pour l'interrogation et la gestion des périphériques de stockage
  services.udisks2 = {
    enable = true;

    # Prioriser ntfs (ntfs-3g via mount.ntfs) sur le pilote noyau ntfs3 afin d'éviter
    # les erreurs fsconfig() lors de l'automontage des disques externes NTFS
    settings."mount_options.conf" = {
      defaults = {
        ntfs_drivers = [
          "ntfs"
          "ntfs3"
        ];
      };
    };
  };

  # Couche GVfs pour l'intégration des disques amovibles, MTP et corbeille dans Nautilus
  services.gvfs.enable = true;

  # Prise en charge des systèmes de fichiers courants pour clés USB et disques externes
  boot.supportedFilesystems = [ "ntfs" ];

  environment.systemPackages = with pkgs; [
    dosfstools # Outils FAT / FAT32 (fsck.vfat, mkfs.vfat)
    exfatprogs # Outils officiels exFAT (fsck.exfat, mkfs.exfat)
    ntfs3g     # Pilote et utilitaires NTFS en lecture / écriture
    udisks2    # CLI : udisksctl
  ];
}
