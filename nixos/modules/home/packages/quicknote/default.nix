{ pkgs, ... }:

let
  quicknote = pkgs.writeShellScriptBin "quicknote" ''
    set -euo pipefail

    NOTES_DIR="''${QUICKNOTE_DIR:-$HOME/Documents}"
    mkdir -p "$NOTES_DIR"

    if [ -n "''${1:-}" ]; then
      TITLE="$1"
      NOTE_FILE="$NOTES_DIR/''${TITLE}.md"
    else
      TODAY=$(date +%Y-%m-%d)
      TITLE="Note du $(date +'%d/%m/%Y')"
      NOTE_FILE="$NOTES_DIR/''${TODAY}.md"
    fi

    # Si la note n'existe pas encore, l'initialiser avec un en-tête Markdown
    if [ ! -f "$NOTE_FILE" ]; then
      cat << EOF > "$NOTE_FILE"
# ''${TITLE}

## Notes

- 
EOF
    fi

    exec nvim "$NOTE_FILE"
  '';

  qn = pkgs.writeShellScriptBin "qn" ''
    exec ${quicknote}/bin/quicknote "$@"
  '';
in
{
  home.packages = [ quicknote qn ];
}
