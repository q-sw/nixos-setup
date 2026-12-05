{ pkgs, ... }:

let
  cli = pkgs.buildGoModule {
    pname = "cli";
    version = "v1.1.2";
    vendorHash = "sha256-Y/OQOYzCZ6Rv1T3FDWfFhdgskd1Ugv+RIfL6GCkDaOg=";
    nativeCheckInputs = [ pkgs.git ];
    src = pkgs.fetchFromGitHub {
      owner = "q-sw";
      repo = "cli";
      rev = "v1.1.2";
      hash = "sha256-ms1qKe+d4ZHL1O5klvW1tTJU62LMOdCjXPJcgYo90e4=";
    };
  };
in
{
  home.packages = [ cli ];

  xdg.configFile."cliconfig.yaml".text = ''
    mainPath: /home/qsw
    toCheck:
      - path: "dev/active"
        is_repo: false
      - path: "dev/pro"
        is_repo: false
      - path: "dev/playground"
        is_repo: false
    gitConfigPath: ""
    kubeConfigPath: ""
    vpnConfigPath: ""
  '';
}
