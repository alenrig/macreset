#!/bin/bash
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
export MISE_YES=1
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

brew update
if brew list --formula mise >/dev/null 2>&1; then
  brew upgrade mise
fi

# Use authenticated GitHub requests for Homebrew tap metadata when available.
if [[ -z ${GITHUB_TOKEN:-} && -z ${GH_TOKEN:-} && -z ${MISE_GITHUB_CREDENTIAL_COMMAND:-} ]] &&
   command -v gh >/dev/null && gh auth token --hostname github.com >/dev/null 2>&1; then
  export MISE_GITHUB_CREDENTIAL_COMMAND='gh auth token --hostname github.com'
fi

# Refresh both launchers for standalone updates and macreset runs.
mise dot apply --force "$HOME/bin/macreset" "$HOME/bin/macupdate"

mise bootstrap --yes --update --upgrade --skip-dirty
# On a fresh Mac, the first package pass may have installed mas itself.
mise bootstrap packages apply --manager mas --yes
mise install
mise skills upgrade
mise skills sync
mise skills ls
mise bootstrap status

mole clean
mole optimize
mole purge
