# Powerlevel10k instant prompt. Keep at the top; nothing that prints output above it.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

ZDOT=~/.dotfiles/zsh
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
[[ -d $ZSH_CACHE_DIR ]] || mkdir -p $ZSH_CACHE_DIR

# Source the output of `cmd args...`, regenerated only when the binary changes.
# Avoids forking slow `x init zsh` / `x completion zsh` on every shell start.
_evalcache() {
  local name=$1 bin=${commands[$2]} f=$ZSH_CACHE_DIR/eval-$1.zsh
  [[ -n $bin ]] || return 0
  if [[ ! -s $f || $bin -nt $f ]]; then
    "${@:2}" >| $f 2>/dev/null || { rm -f $f; return 0 }
  fi
  source $f
}

source $ZDOT/env.zsh
source $ZDOT/options.zsh

# Plugins (antidote). Static bundle, rebuilt only when plugins.txt changes. `uz` updates.
if [[ ! -s ~/.zsh_plugins.zsh || $ZDOT/plugins.txt -nt ~/.zsh_plugins.zsh ]]; then
  source $HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh
  antidote bundle <$ZDOT/plugins.txt >|~/.zsh_plugins.zsh
fi
source ~/.zsh_plugins.zsh # compinit runs inside, see completion.zsh

_evalcache fzf fzf --zsh
_evalcache zoxide zoxide init zsh
_evalcache direnv direnv hook zsh
_evalcache mole mole completion zsh
_evalcache ship ship completion zsh

source $ZDOT/functions.zsh
source $ZDOT/alias.zsh
source $ZDOT/private.zsh

[[ -f ~/.dart-cli-completion/zsh-config.zsh ]] && source ~/.dart-cli-completion/zsh-config.zsh
[[ -e ~/.iterm2_shell_integration.zsh ]] && source ~/.iterm2_shell_integration.zsh
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
