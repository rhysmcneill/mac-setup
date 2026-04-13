# Mac Dev Environment Setup

One-shot script to replicate my Linux dev environment on a fresh macOS install.

## Prerequisites

Already installed:
- **Homebrew** (`/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"`)
- **VSCode** and **Cursor**

## Quick Start

```bash
# Clone or copy this folder to the new Mac, then:
chmod +x install.sh
./install.sh
```

## What Gets Installed

| # | Tool | How |
|---|------|-----|
| 1 | Git | `brew install git` |
| 2 | Tmux | `brew install tmux` |
| 3 | AWS CLI | `brew install awscli` |
| 4 | Terramate | `brew install terramate` |
| 5 | Terraform + OpenTofu | `brew install hashicorp/tap/terraform opentofu` |
| 6 | Docker Desktop | `brew install --cask docker` |
| 7 | fzf | `brew install fzf` |
| 8 | iTerm2 | `brew install --cask iterm2` (replaces Terminator) |
| 9 | Firefox | `brew install --cask firefox` |
| 10 | Claude | `brew install --cask claude` |
| 11 | kubectx + kubens | `brew install kubectx` (includes both) |
| 12 | bat | `brew install bat` (`batcat` on Linux, `bat` on macOS) |
| 13 | Nerd Fonts | `brew install --cask font-meslo-lg-nerd-font font-fira-code-nerd-font font-jetbrains-mono-nerd-font` |
| 14 | Starship | `brew install starship` |
| 15 | Go | `brew install go` |
| 16 | kubectl | `brew install kubectl` |
| 17 | pipx | `brew install pipx` |
| 18 | docker-compose | `brew install docker-compose` |
| 19 | eza | `brew install eza` (icon-rich `ls`) |
| 20 | zoxide | `brew install zoxide` (smart `cd`) |
| 21 | zsh-syntax-highlighting | `brew install zsh-syntax-highlighting` |
| 22 | zsh-autosuggestions | `brew install zsh-autosuggestions` |
| 23 | lazygit | `brew install lazygit` |

## Config Files

| File | Destination | Notes |
|------|-------------|-------|
| `starship.toml` | `~/.config/starship.toml` | Gruvbox 2-line prompt |
| `.zshrc` | `~/.zshrc` | Ported from Linux bashrc to proper zsh |

## Linux → macOS Differences

| Linux | macOS | Notes |
|-------|-------|-------|
| `batcat` | `bat` | Alias is `cat='bat'` instead of `cat='batcat'` |
| Terminator | **iTerm2** | Terminator is Linux-only; iTerm2 is the go-to macOS terminal |
| bash (default) | **zsh** (default) | All shell init uses `zsh` variants |
| `apt install` | `brew install` | Everything via Homebrew |

## After Install

1. **Restart terminal** (or `exec zsh`)
2. **iTerm2 font**: Preferences → Profiles → Text → set to `MesloLGS Nerd Font`
3. **iTerm2 colour theme** (optional): Import a Gruvbox Dark theme to match your prompt
4. **Verify**: `starship --version && kubectl version --client && bat --version`
