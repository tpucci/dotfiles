setopt extended_glob         # Extended globbing syntax
setopt auto_cd               # cd by typing a dir name
setopt interactive_comments  # Allow comments in interactive mode

# History
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt share_history         # Share (and immediately append) history across terminals
setopt extended_history      # Save timestamps
setopt hist_ignore_all_dups  # Drop older duplicates
setopt hist_ignore_space     # Commands starting with a space are not saved (secrets!)
setopt hist_reduce_blanks
setopt hist_verify           # !! expands into the buffer instead of running

# zsh-autosuggestions: async + cheaper widget rebinding
ZSH_AUTOSUGGEST_USE_ASYNC=1
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=100

export FZF_COMPLETION_TRIGGER=','
