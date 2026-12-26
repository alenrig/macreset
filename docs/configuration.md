# Configuration and troubleshooting

## What to edit

| File | Purpose |
| --- | --- |
| [mise.toml](../mise.toml) | Packages, apps, repositories, dotfiles, Dock, Ollama service and FluxCD skills |
| [config/tools.toml](../config/tools.toml) | Global Node LTS and Pi, linked into `~/.config/mise/conf.d/macreset.toml` |
| [config/settings.json](../config/settings.json) | Pi provider, model and thinking defaults |
| [config/models.json](../config/models.json) | Pi's local Ollama provider and model list |

For machine-specific settings, create `mise.local.toml` beside `mise.toml`:

```toml
[bootstrap.settings.macos.dock]
autohide = true
orientation = "left"
```

Git ignores this file. Review it before running `macreset`, which trusts it.
It applies in this checkout, not globally. The old `config.yml` is not read.

## Preview and verify

From the checkout, with mise installed:

```sh
mise bootstrap --update --upgrade --skip-dirty --dry-run
mise bootstrap status
mise skills ls
```

The preview covers bootstrap only, not Homebrew updates, launcher replacement
or skill synchronization. `macupdate` upgrades Homebrew-managed mise, applies
the declared configuration, retries App Store installs after `mas` is available,
and refreshes skills. It skips dirty repositories and does not prune unrelated
apps. Check `mise bootstrap repos status` for skipped checkouts.

## Existing installations

- **Dotfiles:** `main` of `alenrig/dotfiles` is cloned into `~/Developer/dotfiles`
  and linked into your home directory. On a clean machine, `macreset` also
  connects mise checkpoint history to `mise-history` in fetch-only mode.
  Existing origins are left alone. Review conflicts with `mise dot status`.
- **Zsh:** Open a new shell for mise shims and `~/bin`. The Dracula theme is
  copied only if missing. The linked `.zshrc` selects it.
- **Skills:** Mise links the three FluxCD GitOps skills and its built-in skill
  into `~/.agents/skills` and `~/.cursor/skills`. It skips unmanaged directories
  with matching names. Review those before moving them and rerunning `mise skills sync`.
- **Ollama:** Only one server can listen on `127.0.0.1:11434`. Check for the
  previous `com.macreset.ollama` agent or a running Ollama app before bootstrap.
- **Pi:** Mise merges the declared JSON keys into `~/.pi/agent/`, preserving
  unrelated settings. Authentication and model downloads are separate steps.
