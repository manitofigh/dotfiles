# Dotfiles

Shared tmux and Oh My Zsh configuration for this workstation and fresh Linux machines.

- `tmux.conf` mirrors `~/.tmux.conf`, including the burnt-orange palette and TPM plugins: tmux-sensible, tmux-resurrect, tmux-yank, and tmux-continuum.
- `zsh/.zshrc` is the portable shell entrypoint; `zsh/zshrc` selects the theme and plugins. See [zsh setup](zsh/README.md).
- Neovim configuration lives in [manitofigh/astronvim](https://github.com/manitofigh/astronvim), cloned into `${XDG_CONFIG_HOME:-$HOME/.config}/nvim`. Its `lazy-lock.json` records plugin revisions. The `nvim` Git submodule records the corresponding configuration commit without copying plugin caches or machine-specific Mason binaries. Run `git submodule update --init nvim` to inspect that snapshot. The Linux installer maintains a separate checkout at `~/.config/nvim` following the configuration repository’s main branch.
- [manitofigh/linux-env-setup](https://github.com/manitofigh/linux-env-setup) installs Linux dependencies and connects these repositories, Oh My Zsh, and TPM. Review its README and run `bash setup-env.sh --help` for supported options.

On a new machine the default checkout is `~/dev/dotfiles`. Link `tmux.conf` to `~/.tmux.conf` and `zsh/.zshrc` to `~/.zshrc`, preserving any existing files first. The setup script manages this wiring. Put private or machine-specific shell settings in `~/.zshrc.local`.

TPM is installed at `~/.tmux/plugins/tpm`. After linking the configuration, install the listed tmux plugins with TPM (`prefix` then `I`) or the setup script. Clipboard integration needs the appropriate desktop clipboard tool (for example `wl-copy` on Wayland or `xclip` on X11); headless SSH sessions depend on terminal clipboard support. Use a terminal with true color and `tmux-256color` terminfo. A Nerd Font is recommended for AstroNvim icons.

Commit and push AstroNvim changes first, then update the `nvim` submodule pointer and commit/push this repository when changing shared configuration. Do not commit local history, credentials, plugin caches, or host-specific shell integration.
