# uz - Update zsh plugins
uz() {
  source $HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh
  antidote update && antidote bundle <~/.dotfiles/zsh/plugins.txt >|~/.zsh_plugins.zsh
  rm -f $ZSH_CACHE_DIR/eval-*.zsh # regenerate cached init/completion scripts
  exec zsh
}

# z <query> jumps (zoxide); bare `z` opens the fzf picker (like the old rupa/z + fzf)
z() {
  if (( $# )); then __zoxide_z "$@"; else __zoxide_zi; fi
}

# md <dir> - Create a folder and cd into it
md() { mkdir -p "$1" && cd "$1" }

idea() { open -na "IntelliJ IDEA.app" --args "$@" }

# gb <branch> - Create and checkout a branch
gb() { git checkout -b "$1" }

# gcl - Discard all changes and untracked files (asks first)
gcl() {
  print -P "%F{red}WARNING%f ☢️  Run %F{yellow}git reset --hard && git clean -fd%f? [y/N] "
  read -q && git reset --hard && git clean -fd
  echo
}

# fb - Checkout one of the 30 most recent branches
fb() {
  local branch
  branch=$(git for-each-ref --count=30 --sort=-committerdate refs/heads/ --format='%(refname:short)' |
    fzf --height 40% --reverse) && git checkout "$branch"
}

# fr - Pick a commit and interactively rebase onto it
fr() {
  local sha
  sha=$(git log --graph --color=always --format='%h%C(#ff69b4)%d%C(reset) %s' "$@" |
    fzf --ansi --reverse --tiebreak=index | grep -oE '[a-f0-9]{7,}' | head -1) &&
    git rebase -i "$sha^"
}

# `yarn ,<TAB>` / `make ,<TAB>` - fzf over package.json scripts / Makefile targets
_fzf_complete_yarn() {
  [[ $* == 'yarn ' ]] || return
  _fzf_complete --reverse -n 1 --height=80% -- "$@" < <(jq -r '.scripts // {} | to_entries[] | "\(.key)\t\(.value)"' package.json)
}
_fzf_complete_yarn_post() { awk '{print $1}' }
_fzf_complete_make() {
  [[ $* == 'make ' ]] || return
  _fzf_complete --reverse -n 1 --height=80% -- "$@" < <(grep -E '^[a-zA-Z0-9_.-]+:' Makefile)
}
_fzf_complete_make_post() { awk -F: '{print $1}' }
