#!/usr/bin/env bash

MANIFEST_URL="https://antigravity-cli-auto-updater-974169037036.us-central1.run.app/manifests/linux_amd64.json"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR" || exit 1

echo "Récupération du manifest Antigravity..."
RAW_JSON=$(curl -s "$MANIFEST_URL")

# 1. Extraction du hash hexa brut
HEX_HASH=$(echo "$RAW_JSON" | nix run nixpkgs#jq -- -r .sha512)

# 2. Conversion en format SRI avec la syntaxe Nix moderne
SRI_HASH=$(nix hash convert --hash-algo sha512 --to sri "$HEX_HASH")

# 3. Création du nouveau JSON
echo "$RAW_JSON" | nix run nixpkgs#jq -- --arg sri "$SRI_HASH" '. + {sriHash: $sri}' > agy-manifest.json

echo "Mise à jour terminée. SRI Hash généré : $SRI_HASH"
