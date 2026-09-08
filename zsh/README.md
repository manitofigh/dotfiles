# Zsh

Portable Oh My Zsh configuration with the burnt-orange prompt, history settings, and the workstation's plugins. The `z` plugin provides the directory history consumed by `fzf-z`; syntax highlighting stays last in the plugin list.

The [Linux setup script](https://github.com/manitofigh/linux-env-setup) installs and links this configuration automatically. Manual setup requires Zsh, Git, and `fzf`; `tree` provides the default directory preview in `fzf-z`. Install Oh My Zsh at `~/.oh-my-zsh`, then install the external plugins:

```sh
git clone https://github.com/zsh-users/zsh-autosuggestions \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting"
git clone https://github.com/andrewferrier/fzf-z.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/fzf-z"
```

For an existing installation, update clean plugin repositories with `git pull --ff-only` instead of cloning over them. Oh My Zsh supplies `git`, `z`, `history-substring-search`, `sudo`, `extract`, and `colored-man-pages`.

Link the theme:

```sh
mkdir -p "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes"
ln -sfn "$HOME/dev/dotfiles/zsh/burnt-orange.zsh-theme" \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/burnt-orange.zsh-theme"
```

Back up an existing `~/.zshrc`, then link `~/dev/dotfiles/zsh/.zshrc` there. This entrypoint initializes paths and history, sources the shared settings, and loads Oh My Zsh. Keep private and machine-specific settings in `~/.zshrc.local`. Set `DOTFILES_DIR` before loading the entrypoint if using a different checkout location; set `ZSH` and `ZSH_CUSTOM` before loading it if using custom Oh My Zsh locations.

To retain your own entrypoint, source the settings **before** Oh My Zsh:

```sh
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
source "$HOME/dev/dotfiles/zsh/zshrc"
source "$ZSH/oh-my-zsh.sh"
```

Start a new Zsh session after installation. Changing the login shell takes effect at the next login and may require your account password or an administrator; it is separate from installing the configuration.
