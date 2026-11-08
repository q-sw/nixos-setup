{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Kubernetes & Cloud
    kubectl
    k9s
    kubectx
    kubernetes-helm
    google-cloud-sdk

    # IaC & Secrets
    terraform
    vault
    sops
    age

    # Data manipulation & CLI
    jq
    yq-go
    lazygit
    fd
    tree
    btop
    which
    unzip
    zip
    docker-compose
  ];
}
