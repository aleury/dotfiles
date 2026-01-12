# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## About This Repository

This is a macOS dotfiles repository that manages configuration for the Fish shell, Ghostty terminal, and various development tools using symlinks.

## Commands

### Setup and Installation
- Run setup: `./setup.fish` - Installs all configurations, Homebrew packages, and configures tools
- Install Homebrew packages only: `brew bundle --file=Brewfile`
- Reload Fish configuration: `source ~/.config/fish/config.fish` or use the `reload` function

### Development Tools Configuration
- mise activation: `mise activate fish > fish/conf.d/mise.fish`
- uv shell completion: `uv generate-shell-completion fish > fish/conf.d/uv.fish`

## Architecture

The dotfiles use a symlink-based approach where configuration directories are symlinked from this repository to their expected locations:
- `fish/` → `~/.config/fish/`
- `ghostty/` → `~/.config/ghostty/`

The `setup.fish` script handles:
1. Creating symlinks (with automatic backup of existing configs)
2. Installing Homebrew packages from Brewfile
3. Generating tool-specific configurations (mise, uv)
4. Installing the Blood toolchain into `~/.blood` (its PATH entry is in `fish/conf.d/blood.fish`)

## Important Notes

- Files listed in .gitignore should not be read or modified (includes generated configs like `fish/conf.d/mise.fish`)
- Do not include Claude, Claude Code, AI, etc. in git commit messages
- The Fish config includes custom functions (mkcd, reload, efish, import_latest_dump) and numerous shell abbreviations
- Tool configurations are auto-generated and placed in `fish/conf.d/`