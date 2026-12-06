#!/usr/bin/env bash
# Install missing herdr plugins from plugins.list, then update all to latest.
set -euo pipefail
list="$(dirname "$(readlink -f "$0")")/plugins.list"
installed="$(herdr plugin list 2>/dev/null | grep -o 'github:[^@]*' | sed 's/^github://' | tr 'A-Z' 'a-z' || true)"

grep -v -E '^\s*(#|$)' "$list" | while read -r repo; do
  if grep -qx "$(echo "$repo" | tr 'A-Z' 'a-z')" <<<"$installed"; then
    echo "ok        $repo"
  else
    echo "install   $repo"
    herdr plugin install -y "$repo"
  fi
done

echo "updating all plugins to latest..."
herdr plugin update -y
