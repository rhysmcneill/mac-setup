#!/usr/bin/env bash
set -euo pipefail

# =============================================================
#  macOS Fresh Install Script
#  Prerequisites: Homebrew, VSCode, Cursor already installed
# =============================================================

echo "================================================"
echo "  macOS Dev Environment Setup"
echo "================================================"

# ----------------------------------------------------------
# 1. Homebrew formulae (CLI tools)
# ----------------------------------------------------------
FORMULAE=(
  git
  tmux
  awscli
  terramate
  opentofu          # drop-in terraform replacement
  hashicorp/tap/terraform
  fzf
  kubectl
  kubectx           # includes kubens
  bat               # 'batcat' on Linux, 'bat' on macOS
  starship
  go
  pipx
  docker-compose
  eza
  zoxide
  zsh-syntax-highlighting
  zsh-autosuggestions
  lazygit
  ssmctl
)

echo ""
echo "▶ Installing Homebrew formulae..."
for f in "${FORMULAE[@]}"; do
  if brew list --formula "$f" &>/dev/null; then
    echo "  ✓ $f (already installed)"
  else
    echo "  ⏳ Installing $f..."
    brew install "$f"
  fi
done

# ----------------------------------------------------------
# 2. Homebrew casks (GUI apps + fonts)
# ----------------------------------------------------------
CASKS=(
  firefox
  claude
  docker            # Docker Desktop for Mac
  font-meslo-lg-nerd-font
  font-fira-code-nerd-font
  font-jetbrains-mono-nerd-font
)

echo ""
echo "▶ Installing Homebrew casks..."
for c in "${CASKS[@]}"; do
  if brew list --cask "$c" &>/dev/null; then
    echo "  ✓ $c (already installed)"
  else
    echo "  ⏳ Installing $c..."
    brew install --cask "$c"
  fi
done

# ----------------------------------------------------------
# 3. fzf key bindings & shell integration
# ----------------------------------------------------------
echo ""
echo "▶ Setting up fzf shell integration..."
"$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc --no-bash --no-fish

# ----------------------------------------------------------
# 4. Starship config
# ----------------------------------------------------------
echo ""
echo "▶ Copying starship.toml → ~/.config/starship.toml"
mkdir -p ~/.config
cp -v "$(dirname "$0")/starship.toml" ~/.config/starship.toml

# ----------------------------------------------------------
# 5. Zsh config
# ----------------------------------------------------------
echo ""
echo "▶ Installing .zprofile → ~/.zprofile"
if [ -f ~/.zprofile ]; then
  cp ~/.zprofile ~/.zprofile.bak.$(date +%s)
  echo "  (existing .zprofile backed up)"
fi
cp -v "$(dirname "$0")/.zprofile" ~/.zprofile

echo "▶ Installing .zshrc → ~/.zshrc"
if [ -f ~/.zshrc ]; then
  cp ~/.zshrc ~/.zshrc.bak.$(date +%s)
  echo "  (existing .zshrc backed up)"
fi
cp -v "$(dirname "$0")/.zshrc" ~/.zshrc

# ----------------------------------------------------------
# 6. pipx path setup
# ----------------------------------------------------------
echo ""
echo "▶ Ensuring pipx PATH..."
pipx ensurepath || true

# ----------------------------------------------------------
# 7. Herdr
# ----------------------------------------------------------
echo ""
echo "▶ Installing Herdr..."
curl -fsSL https://releases.herdr.dev/app/install.sh | sh

# ----------------------------------------------------------
# Done
# ----------------------------------------------------------
echo ""
echo "================================================"
echo "  ✅  All done!"
echo ""
echo "  Next steps:"
echo "    1. Restart your terminal (or run: exec zsh)"
echo "    2. Open iTerm2 → Preferences → Profiles → Text"
echo "       → set font to 'MesloLGS Nerd Font' (or JetBrains Mono Nerd Font)"
echo "    3. Set iTerm2 colour scheme to Gruvbox Dark (optional, matches your prompt)"
echo "    4. Run: kubectl config get-contexts  (to verify k8s setup)"
echo "================================================"
