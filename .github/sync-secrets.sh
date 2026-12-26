#!/usr/bin/env bash
# Sets every secret in secrets.txt on the studiodrave org, for the repos listed, from 1Password.
# Needs `op` signed in and `gh` with admin:org (gh auth refresh -h github.com -s admin:org).
set -euo pipefail
cd "$(dirname "$0")"

while read -r -u 3 name repos; do
  [[ -z "$name" || "$name" == \#* ]] && continue
  value=$(op read "op://StudioDrave/$name/credential")
  if [[ -z "$value" ]]; then
    echo "skipped $name: empty in 1Password" >&2
    continue
  fi
  gh secret set "$name" --org studiodrave --visibility selected --repos "$repos" --body "$value"
  echo "set $name for $repos"
done 3< secrets.txt
