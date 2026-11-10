{ pkgs, ... }:

{
  # Démon PC/SC (Smart Card) requis pour la communication avec la YubiKey (CCID / PIV / OATH)
  services.pcscd.enable = true;

  # Règles udev pour autoriser l'accès à la clé sans droits root
  services.udev.packages = with pkgs; [
    yubikey-personalization
  ];

  # Outils YubiKey : CLI (ykman) et GUI officielle (Yubico Authenticator / Manager)
  environment.systemPackages = with pkgs; [
    yubikey-manager  # CLI : ykman (Gestionnaire YubiKey officiel)
    yubioath-flutter # GUI : Application graphique officielle Yubico remplaçant l'ancienne version Qt archivée
  ];
}
