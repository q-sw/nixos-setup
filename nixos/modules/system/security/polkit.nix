{ ... }:

{
  security.polkit.enable = true;

  # Service PAM obligatoire pour que swaylock puisse authentifier le déverrouillage
  security.pam.services.swaylock = {
    text = ''
      auth include login
    '';
  };
}
