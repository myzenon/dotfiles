#!/usr/bin/env bash
# Sync herdr plugins with plugins.list (always latest):
#   install what is missing, uninstall GitHub plugins no longer listed, update the rest.
# Locally linked plugins (`herdr plugin link`, e.g. one you are developing) are never
# touched; a local link with the same repo name as a listed plugin counts as installed.
#   ./install-plugins.sh [--dry-run]   (--dry-run: only print what would change)
set -euo pipefail
list="$(dirname "$(readlink -f "$0")")/plugins.list"
dry=0; [ "${1:-}" = "--dry-run" ] && dry=1
do_run() { if [ "$dry" = 1 ]; then echo "          (dry run) $*"; else "$@"; fi; }

plugins=$(herdr plugin list --json 2>/dev/null || echo '{}')
# GitHub installs as "owner/repo plugin_id" (owner/repo lower-cased); repo names of local links
github=$(jq -r '.result.plugins[]? | select(.source.kind == "github")
  | "\(.source.owner + "/" + .source.repo | ascii_downcase) \(.plugin_id)"' <<<"$plugins")
local_repos=$(jq -r '.result.plugins[]? | select(.source.kind == "local")
  | .plugin_root | split("/") | last | ascii_downcase' <<<"$plugins")
# listed plugins as lower-cased owner/repo (an optional /subdir is ignored)
wanted=$(grep -v -E '^\s*(#|$)' "$list" | awk -F/ '{ print tolower($1 "/" $2) }')

grep -v -E '^\s*(#|$)' "$list" | while read -r entry; do
  key=$(awk -F/ '{ print tolower($1 "/" $2) }' <<<"$entry")
  if grep -q "^$key " <<<"$github"; then
    echo "ok        $entry"
  elif grep -qx "${key#*/}" <<<"$local_repos"; then
    echo "local     $entry (linked, left alone)"
  else
    echo "install   $entry"
    do_run herdr plugin install -y "$entry"
  fi
done

# uninstall GitHub plugins that are no longer listed
while read -r repo id; do
  [ -n "$repo" ] || continue
  grep -qx "$repo" <<<"$wanted" && continue
  echo "remove    $repo"
  do_run herdr plugin uninstall "$id"
done <<<"$github"

echo "updating all plugins to latest..."
do_run herdr plugin update -y
