#!/usr/bin/env bash
# Liste les composants modifies entre deux commits, groupes par environnement.
# Un composant est un dossier terraform/environments/<env>/<nom> contenant des .tf.
# Sortie : [{"env":"dev","network":true,"others":["dev/application"]}]
set -euo pipefail

git diff --name-only --no-renames "$1" "$2" -- terraform/environments |
  awk -F/ 'NF >= 5 { print $3 "/" $4 }' |
  sort -u |
  while read -r component; do
    # Un dossier supprime ou sans .tf n'est pas traite.
    if compgen -G "terraform/environments/$component/*.tf" >/dev/null; then
      echo "$component"
    fi
  done |
  jq -R -s -c '
    split("\n") | map(select(length > 0))
    | group_by(split("/")[0])
    | map({
        env: (.[0] | split("/")[0]),
        network: any(.[]; endswith("/network")),
        others: map(select(endswith("/network") | not))
      })'
