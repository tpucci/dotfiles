#!/usr/bin/env bash
# Symlink the dotfiles into place. Idempotent: re-run any time.
# Existing real files are moved to <file>.bak, never deleted.
set -euo pipefail
shopt -s nullglob

DOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CODE="$HOME/Library/Application Support/Code/User"

link() { # link <repo path> <target>
  local src="$DOT/$1" dst="$2"
  [[ "$(readlink "$dst" 2>/dev/null)" == "$src" ]] && return
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then
    mv "$dst" "$dst.bak"
    echo "backup  $dst.bak"
  fi
  ln -sfn "$src" "$dst"
  echo "link    $dst"
}

link zsh/zshrc.zsh             ~/.zshrc
link git/gitconfig             ~/.gitconfig
link karabiner/karabiner.json  ~/.config/karabiner/karabiner.json
link vscode/settings.json      "$CODE/settings.json"
link vscode/keybindings.json   "$CODE/keybindings.json"
link vscode/snippets           "$CODE/snippets"
for ide in "$HOME/Library/Application Support/JetBrains/IntelliJIdea"* \
           "$HOME/Library/Application Support/Google/AndroidStudio"*; do
  link intellij/dotfiles_keymap.xml "$ide/keymaps/dotfiles_keymap.xml"
done

# Remove dangling links in ~ that pointed into this repo
for l in ~/.* ~/*; do
  [[ -L "$l" && ! -e "$l" && "$(readlink "$l")" == "$DOT"/* ]] && rm "$l" && echo "clean   $l"
done

# CLI tools the zsh config relies on
deps=(antidote zoxide fzf bat git-delta direnv)
missing=()
for f in "${deps[@]}"; do brew list --formula "$f" &>/dev/null || missing+=("$f"); done
if (( ${#missing[@]} )); then brew install "${missing[@]}"; fi

echo "done"
