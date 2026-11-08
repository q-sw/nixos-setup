{ pkgs, ... }:

{
  home.packages = with pkgs; [
    kanshi
    wdisplays   # Utilitaire GUI pour ajuster les écrans à la volée
    wlr-randr   # Utilitaire CLI pour inspecter et tester les sorties Wayland
  ];

  services.kanshi = {
    enable = true;
    systemdTarget = "sway-session.target";

    settings = [
      # Profil Nomade : écran ThinkPad seul
      {
        profile = {
          name = "undocked";
          outputs = [
            {
              criteria = "eDP-1";
              status = "enable";
              mode = "1920x1200";
              position = "0,0";
            }
          ];
        };
      }

      # Profil Bureau Triple Écran : C27F390 (gauche) + HP E243i (droite) + ThinkPad (bas)
      {
        profile = {
          name = "docked-triple";
          outputs = [
            {
              criteria = "*C27F390*";
              status = "enable";
              mode = "1920x1080";
              position = "0,0";
            }
            {
              criteria = "*HP E243i*";
              status = "enable";
              mode = "1920x1200";
              position = "1920,0";
              transform = "270";
            }
            {
              criteria = "eDP-1";
              status = "enable";
              mode = "1920x1200";
              position = "0,1080";
            }
          ];
        };
      }

      # Profil Bureau Clamshell : Capot fermé, seuls les écrans externes sont allumés
      {
        profile = {
          name = "docked-clamshell";
          outputs = [
            {
              criteria = "eDP-1";
              status = "disable";
            }
            {
              criteria = "*C27F390*";
              status = "enable";
              mode = "1920x1080";
              position = "0,0";
            }
            {
              criteria = "*HP E243i*";
              status = "enable";
              mode = "1920x1200";
              position = "1920,0";
              transform = "270";
            }
          ];
        };
      }
    ];
  };
}
