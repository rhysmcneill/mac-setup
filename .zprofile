# =========================================================
#  ~/.zprofile — runs ONCE per login session
#  Put PATH and env vars here, not in .zshrc
# =========================================================

eval "$(/opt/homebrew/bin/brew shellenv)"

export PATH="/usr/local/go/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export GOPATH=$(go env GOPATH 2>/dev/null || echo "$HOME/go")
export PATH="$GOPATH/bin:$PATH"

export EDITOR=vim
export VISUAL=vim
export PRE_COMMIT_COLOR=always
