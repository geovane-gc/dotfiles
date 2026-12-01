# dotfiles

My macOS setup: Zsh on Oh My Zsh, Git, Ghostty, Orca, Karabiner, opencode, and the Homebrew packages and apps I use.
VS Code settings live in [`my-vscode-settings`](https://github.com/geovane-gc/my-vscode-settings), and Claude Code
in [`dotclaude`](https://github.com/geovane-gc/dotclaude).

## Status

**Current** — snapshot of 2026-12-01, taken before formatting the machine.

## Restore on a new Mac

```sh
xcode-select --install
git clone https://github.com/geovane-gc/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` installs Homebrew, then `Brewfile.apps` and `Brewfile`, then Oh My Zsh with the custom plugins and theme
in `oh-my-zsh/custom-repos.txt`, and finally links every dotfile below into `$HOME` (an existing file is kept as
`<file>.bak`). It is safe to re-run.

## What's inside

Files are stored at their path relative to `$HOME`.

| Path | What it configures |
|---|---|
| `.zshrc` | Oh My Zsh (theme `dracula`; plugins git, zsh-autosuggestions, history-substring-search, fzf, zoxide, docker, terraform, aws, gh, brew, sudo, zsh-syntax-highlighting), history, aliases, `mkcd`/`extract` |
| `.zprofile`, `.zshenv`, `.profile`, `.bashrc`, `.fzf.zsh`, `.fzf.bash` | Homebrew env, Solana, Foundry and Cargo on `PATH`, `AGENT_HOME`, fzf |
| `.gitconfig`, `.config/git/ignore` | Git identity, `gh` as credential helper, `main` as default branch, global ignore |
| `.config/ghostty/config` | Ghostty: theme Tomorrow Night Bright, JetBrainsMono Nerd Font 14, tabs titlebar, option as alt |
| `.config/karabiner/karabiner.json` | Karabiner: left Control → left Command on the external keyboard |
| `.config/opencode/` | opencode with the OmniRoute provider (key read from `OMNIROUTE_API_KEY`) |
| `oh-my-zsh/custom-repos.txt` | Custom plugins and theme cloned into `~/.oh-my-zsh/custom` |
| `orca/settings.json`, `orca/plugins.lock.json` | Orca preferences and installed theme plugins |
| `Brewfile` | `brew bundle dump`: taps, formulae, casks, VS Code extensions, global npm packages |
| `Brewfile.apps` | Apps that were installed by hand, as casks |
| `macos/applications.txt` | Everything that was in `/Applications` |

## Manual steps

- **Orca**: settings live inside `~/Library/Application Support/orca/profiles/local-default/orca-data.json`, which also
  holds workspace state, so they are not linked. With Orca closed, merge them back:
  `jq --slurpfile s ~/dotfiles/orca/settings.json '.settings = $s[0]' orca-data.json > tmp && mv tmp orca-data.json`,
  or set them in Orca's settings screen. Reinstall the `stablyai.orca-dusk-ember` plugin from the marketplace.
- **VS Code**: copy `settings.json` and `keybindings.json` from `my-vscode-settings` into
  `~/Library/Application Support/Code/User/`. Extensions come with the `Brewfile`.
- **Not in Git on purpose**: SSH keys (`~/.ssh`), AWS/GCloud/Kube credentials, the Okta/Mongo setup and every token.
  Restore those from 1Password.
