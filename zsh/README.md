# Zsh

Custom Oh My Zsh prompt and syntax-highlighting configuration.

## Setup

Install Oh My Zsh, then install the external plugins:

```sh
git clone https://github.com/zsh-users/zsh-autosuggestions \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
git clone https://github.com/andrewferrier/fzf-z.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/fzf-z"
```

Link the theme:

```sh
mkdir -p "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes"
ln -sfn "$HOME/dev/dotfiles/zsh/burnt-orange.zsh-theme" \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/burnt-orange.zsh-theme"
```

Source `zsh/zshrc` before Oh My Zsh in `~/.zshrc`:

```sh
source "$HOME/dev/dotfiles/zsh/zshrc"
source "$ZSH/oh-my-zsh.sh"
```
