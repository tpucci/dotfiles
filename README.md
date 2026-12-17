# Dotfiles

macOS dotfiles (zsh + antidote/p10k/zoxide, git, VS Code, Karabiner, IntelliJ keymap).
Inspired by [Nikita Voloboev's](https://github.com/nikitavoloboev/dotfiles).

## Install

    git clone https://github.com/tpucci/dotfiles.git ~/.dotfiles && ~/.dotfiles/install.sh

`install.sh` symlinks every config and installs the CLI tools the shell needs (Homebrew required).
Existing files are moved to `<file>.bak`. macOS preferences: `./macos.sh` (manual, idempotent).
Secrets go in `zsh/private.zsh` (git-ignored).
