# macreset

Set up and update an Apple Silicon Mac with [mise bootstrap](https://mise.jdx.dev/bootstrap.html).
The machine configuration lives in [mise.toml](mise.toml).

## First run

Sign in to the Mac App Store and make sure your SSH key can access
`alenrig/dotfiles`. Clone the repository somewhere permanent:

```sh
git clone git@github.com:alenrig/macreset.git ~/Developer/macreset
cd ~/Developer/macreset
./macreset.sh
```

Review the configuration before running it: **the Dock list replaces all pinned
application tiles**. If Apple Command Line Tools installation opens, finish it
and retry. The script installs Homebrew and mise if missing, trusts the checkout,
links both commands into `~/bin`, and runs the update. Existing files at those
two command paths are backed up by mise.

## Everyday use

Open a new Zsh session. Run `macupdate` to apply the current checkout or
`macreset` to repeat setup. Keep the checkout in place: the commands and global
tool configuration link back to it. To pick up changes from GitHub:

```sh
cd ~/Developer/macreset
git pull --ff-only
macupdate
```

See [Configuration and troubleshooting](docs/configuration.md) for local
overrides, preview commands, and migration notes.
