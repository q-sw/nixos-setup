{ ... }:

{
  security.polkit = {
    enable = true;

    # Règles Polkit : autorise les utilisateurs du groupe wheel à monter, démonter
    # et déverrouiller des supports amovibles via udisks2 sans mot de passe
    extraConfig = ''
      polkit.addRule(function(action, subject) {
        if ((action.id == "org.freedesktop.udisks2.filesystem-mount" ||
             action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
             action.id == "org.freedesktop.udisks2.encrypted-unlock" ||
             action.id == "org.freedesktop.udisks2.eject-media" ||
             action.id == "org.freedesktop.udisks2.power-off-drive") &&
            subject.isInGroup("wheel")) {
          return polkit.Result.YES;
        }
      });
    '';
  };

  # Service PAM obligatoire pour que swaylock puisse authentifier le déverrouillage
  security.pam.services.swaylock = {
    text = ''
      auth include login
    '';
  };
}
