<h3 align="center">dotfiles</h3>

<p align="center">
My personal macOS configuration files, managed with <a href="https://github.com/anishathalye/dotbot">Dotbot</a>.
</p>

<hr />

## Install

The repo has to live at `~/.dotfiles` — `$ZSH` and the `config/bin` PATH entry point there.

```sh
git clone --recurse-submodules git@github.com:jerrylopez/dotfiles.git ~/.dotfiles
~/.dotfiles/script/bootstrap
```

`bootstrap` installs Homebrew and the package list, links everything into
place, and applies the system defaults. It is idempotent — re-run it whenever.

## Scripts

| Command | What it does |
| --- | --- |
| `script/bootstrap` | Full setup: packages, config, and system defaults. |
| `script/install` | Symlinks only. Run this after adding a link to a Dotbot config. |
| `script/update` | Updates Homebrew and Composer, re-bundles. Also aliased to `update`. |
| `script/defaults` | macOS system preferences. Called by bootstrap. |

## Layout

```
config/
  vscode/                       VS Code settings and keybindings
  homebrew/                     Brewfile
  nvim/                         LazyVim; lazy-lock.json is committed
  shell/                        aliases, exports, functions
  zsh/                          zshrc and core zsh config
  bin/                          personal scripts, on PATH
  agents/skills/                submodule: github.com/jerrylopez/skills
  git/ claude/ agents/ composer/
script/                         bootstrap, install, update, defaults
install.conf.yaml               every symlink
```

## Local overrides

`~/.localrc` is sourced first, if it exists, and `~/.gitconfig.local` is pulled
in by the git config. Both are for the machine-specific things that should stay
out of a public repo.
