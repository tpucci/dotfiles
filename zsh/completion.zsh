# Loaded from plugins.txt, after zsh-completions' fpath and before plugins that need compdef.

# Full compinit (security audit + dump rebuild) at most once a day, cached otherwise.
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi
# Byte-compile the dump in the background so next shells load it faster.
{
  dump=${ZDOTDIR:-$HOME}/.zcompdump
  [[ -s $dump && (! -s $dump.zwc || $dump -nt $dump.zwc) ]] && zcompile $dump
} &!

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # case insensitive
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path $ZSH_CACHE_DIR/compcache

[[ -f ~/google-cloud-sdk/completion.zsh.inc ]] && source ~/google-cloud-sdk/completion.zsh.inc
