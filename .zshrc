# =========================================================
#  ~/.zshrc — macOS zsh config (ported from Linux bashrc)
# =========================================================

# ----- History -------------------------------------------------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=100000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# ----- Completion ----------------------------------------------
autoload -Uz compinit && compinit
zstyle ':completion:*' completer _complete _ignored
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# PATH and env vars live in ~/.zprofile (runs once per login)

# ----- Aliases -------------------------------------------------
# ls → eza (icon-rich, git-aware)
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first --git'
alias la='eza -a --icons --group-directories-first'
alias l='eza -1 --icons'
alias lt='eza -la --icons --group-directories-first --git --sort=modified'
alias l.='eza -d --icons .*'
alias tree='eza --tree --icons --level=3'

# cat → bat (syntax-highlighted pager)
alias cat='bat'

# cd → zoxide (smart directory jumper)
alias cd='z'

# kubectl
alias k='kubectl'

# lazygit
alias lg='lazygit'

# quick config editing
alias seezsh='vim ~/.zshrc'

# ----- kubectl completions -------------------------------------
[[ -x "$(command -v kubectl)" ]] && source <(kubectl completion zsh)
compdef k=kubectl

# ----- Tool initialisations -----------------------------------
eval "$(starship init zsh)"
eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"
[[ -x "$(command -v pipx)" ]] && eval "$(register-python-argcomplete pipx)" 2>/dev/null

# ----- zsh plugins (Homebrew) ----------------------------------
# syntax highlighting (must be near the END of .zshrc)
if [ -f "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]; then
  source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# autosuggestions
if [ -f "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]; then
  source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi
