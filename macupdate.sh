#!/bin/bash
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

brew update
if brew list --formula mise >/dev/null 2>&1; then
  brew upgrade mise
fi

mise bootstrap --update --upgrade --skip-dirty
# On a fresh Mac, the first package pass may have installed mas itself.
mise bootstrap packages apply --manager mas
mise install
mise skills upgrade
mise skills sync
mise skills ls
mise bootstrap status
