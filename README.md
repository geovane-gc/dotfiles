# dotfiles

A minimal set of shell and Git dotfiles: a `.zshrc` built on Oh My Zsh with pnpm and Git aliases, and a small `.gitconfig`.

## About

These are the personal dotfiles I used to bootstrap a terminal on a new machine. The repo keeps the two files I copy
by hand: the Zsh config and the global Git config. There is no install script: an earlier `config.sh` (Homebrew,
Zsh and Oh My Zsh install) was added and later deleted, so it is only in the Git history.

## Status

**Outdated** — last change in August 2024, and it covers only Zsh and Git.

- [x] `.zshrc`: Oh My Zsh, theme, plugins, editor and aliases
- [x] `.gitconfig`: user name/email and `main` as the default branch
- [ ] Install/bootstrap script (`config.sh` was deleted)
- [ ] Other tools (Homebrew bundle, terminal, editor, SSH, etc.)

## What's inside

| File | What it configures |
|---|---|
| `.zshrc` | Oh My Zsh from `~/.oh-my-zsh`, theme `robbyrussell`, `CASE_SENSITIVE="true"`, the `git` plugin, `EDITOR='code -w'` and the aliases below |
| `.gitconfig` | `[user]` name and email, and `init.defaultBranch = main` |

Aliases in `.zshrc`:

| Alias | Command |
|---|---|
| `l`, `ll` | `ls`, `ls -al` |
| `o` | `open .` (macOS Finder) |
| `p`, `pi`, `pa`, `pd`, `pb`, `pr`, `psd` | `pnpm`, `pnpm install`, `pnpm add`, `pnpm dev`, `pnpm build`, `pnpm run`, `pnpm start:dev` |
| `gi`, `gro` | `git init`, `git remote add origin` |
| `ga`, `gaa`, `gcm` | `git add`, `git add .`, `git commit -m` |
| `gpsh`, `gpsho`, `gss` | `git push`, `git push -u origin`, `git status -s` |

## Install

Prerequisites: [Zsh](https://www.zsh.org/), [Oh My Zsh](https://ohmyz.sh/) installed in `~/.oh-my-zsh`, and, for the
aliases, `pnpm`, `git` and the VS Code `code` command.

```sh
git clone https://github.com/geovane-gc/dotfiles.git ~/dotfiles
cp ~/dotfiles/.zshrc ~/.zshrc
cp ~/dotfiles/.gitconfig ~/.gitconfig
```

Edit the name and email in `~/.gitconfig` before you commit, then open a new shell or run `source ~/.zshrc`.
