# Mauricio's macOS Development Environment

This repository is the source of truth for the development setup on this Mac. It keeps the environment understandable, reproducible, and safe to change over time.

## Quick path

1. Install Homebrew.
2. Restore packages with:

   ```bash
   brew bundle --file ~/.dotfiles/brew/Brewfile
   ```

3. Keep project code under:

   ```txt
   ~/Developer
   ```

4. Use Cursor as the primary editor. Keep Neovim/LazyVim as a future learning path.

## Current decisions

| Area | Decision |
|------|----------|
| Workspace | `~/Developer` is the standard root for code and projects. |
| Daily editor | Cursor is the primary editor. |
| Future editor | Neovim is installed; LazyVim will be configured later. |
| Package manager | Homebrew is the system package source of truth. |
| Node | Node versions are managed with `nvm`. |
| Java | OpenJDK is installed through Homebrew and linked for macOS discovery. |
| GitHub | `gh` is authenticated and Git operations use SSH. |
| Shell | `~/.zprofile` handles login setup; `~/.zshrc` handles interactive shell setup. |

## Project folders

```txt
~/Developer
  work        # Work/client projects
  personal    # Personal projects
  learning    # Courses, practice, katas
  sandbox     # Disposable experiments
  tools       # Personal scripts and tools
  archives    # Old projects kept for reference
```

## Files

| File | Purpose |
|------|---------|
| `brew/Brewfile` | Reproducible list of Homebrew taps, formulae, and casks. Editor extensions are managed by Cursor/VS Code Settings Sync. |
| `aerospace/aerospace.toml` | AeroSpace window manager configuration. |
| `borders/bordersrc` | Borders visual window border configuration. |
| `zsh/config.zsh` | Custom zsh prompt and interactive shell additions. |
| `zsh/zprofile` | Login shell setup, including Homebrew initialization. |
| `zsh/zshrc` | Interactive shell setup, including Oh My Zsh, plugins, editor, nvm, and bun. |

## Shell rules

- Keep `~/.zprofile` minimal: Homebrew/login-shell setup only.
- Keep `~/.zshrc` interactive: Oh My Zsh, plugins, prompt, nvm, bun, editor variables.
- Do not put secrets in shell files.
- Keep machine-specific or sensitive values out of this repository.

## GitHub and SSH

- GitHub uses the personal/general SSH key: `~/.ssh/id_ed25519`.
- The `back` SSH key is for the work `backoffice` host and should not be removed casually.
- Never commit private keys, tokens, or auth state.

## Maintenance checklist

- [ ] Review `brew/Brewfile` after installing or removing tools.
- [ ] Keep unused tools out of the official setup.
- [ ] Move projects from `~/Documents` to `~/Developer` gradually.
- [ ] Configure LazyVim only after the base environment stays stable.
- [ ] Document any non-obvious setup decision here.

## Useful commands

```bash
# Update Brewfile from the current Homebrew state
brew bundle dump --file ~/.dotfiles/brew/Brewfile --force

# Install everything listed in the Brewfile
brew bundle --file ~/.dotfiles/brew/Brewfile

# Validate zsh files
zsh -n ~/.zprofile
zsh -n ~/.zshrc
```

## Next steps

1. Gradually move active projects into `~/Developer`.
2. Later, add LazyVim configuration under `~/.config/nvim` once Neovim learning starts.
