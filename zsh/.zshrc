# Portable interactive shell entrypoint. Machine-specific settings belong in
# ~/.zshrc.local, which is deliberately not tracked in this repository.
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
export DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dev/dotfiles}"

typeset -U path PATH
path=("$HOME/.local/bin" "$HOME/scripts" "$HOME/go/bin" $path)
export PATH

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_SPACE

if [[ -r "$DOTFILES_DIR/zsh/zshrc" ]]; then
  source "$DOTFILES_DIR/zsh/zshrc"
else
  print -u2 -- "dotfiles: missing $DOTFILES_DIR/zsh/zshrc; rerun linux-env-setup."
fi

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
else
  print -u2 -- "dotfiles: Oh My Zsh is missing at $ZSH; rerun linux-env-setup."
fi

if (( $+commands[nvim] )); then
  export EDITOR=nvim
  export VISUAL=nvim
fi

[[ ! -r "$HOME/.zshrc.local" ]] || source "$HOME/.zshrc.local"
