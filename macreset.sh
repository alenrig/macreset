#!/bin/bash
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
export MISE_YES=1

if ! xcode-select -p >/dev/null 2>&1 || ! xcrun --find clang >/dev/null 2>&1; then
  xcode-select --install || true
  echo "Finish installing Apple Command Line Tools, then rerun macreset.sh." >&2
  exit 1
fi

export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
if ! command -v brew >/dev/null; then
  installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
  /bin/bash -c "$installer"
fi

if ! command -v mise >/dev/null; then
  brew install mise
fi

mise trust mise.toml
if [[ -f mise.local.toml ]]; then
  mise trust mise.local.toml
fi
if [[ ! -e "$HOME/Developer/dotfiles" && ! -L "$HOME/Developer/dotfiles" ]]; then
  origin=$(mise dot origin)
  history=$(mise dot status --json)
  if [[ $origin == 'no setup repository is connected;'* ]] &&
     [[ $(plutil -extract history.checkpoints raw - <<< "$history") == 0 ]] &&
     [[ $(plutil -extract history.tracked_entries raw - <<< "$history") == 0 ]]; then
    mise dot origin set ssh://git@github.com/alenrig/dotfiles.git --branch mise-history --sync fetch-only
  fi
fi

# Replace only the old launchers, retaining mise backups of conflicting files.
mise dot apply --force "$HOME/bin/macreset" "$HOME/bin/macupdate"
exec ./macupdate.sh
