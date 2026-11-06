{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Kubernetes & Cloud
    kubectl
    k9s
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
    fd
    tree
    btop
    which
    unzip
    zip
    docker-compose
  ];
}
