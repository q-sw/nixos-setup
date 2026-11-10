{ ... }:

{
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;

    # Désactiver le module x11-bell qui provoque des crashs (SIGSEGV) de PipeWire
    # lors des déconnexions ou rechargements de display XWayland sous Sway
    extraConfig.pipewire = {
      "10-disable-x11-bell" = {
        "context.properties" = {
          "module.x11.bell" = false;
        };
      };
    };
  };
}
