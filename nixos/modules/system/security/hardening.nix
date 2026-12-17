{
  # Surcharges locales du profil workstation (github:q-sw/system-hardening)
  hardening = {
    sysctl = {
      # 0 conservé pour compatibilité Kind / Cilium / WireGuard du homelab (2 = loose testable)
      rpFilter = 0;
    };

    auditd.profile = "minimal";
    usbguard.enable = false;
    sops.enable = true;
  };
}
