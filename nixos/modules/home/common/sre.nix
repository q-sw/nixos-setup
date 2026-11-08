{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Kubernetes, Réseau & Cloud
    kubectl
    k9s
    kubectx
    kubernetes-helm
    kind
    cilium-cli
    google-cloud-sdk
    dnsutils
    nettools
    wgnord
    podman

    # IaC, Automatisation & Secrets
    terraform
    ansible
    vault
    sops
    age
    gnumake

    # Manipulation de données, documentation & CLI
    jq
    yq-go
    lazygit
    glow # Visualiseur Markdown moderne dans le terminal
    fd
    tree
    btop
    which
    unzip
    zip
    docker-compose
  ];
}
