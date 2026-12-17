# Environment. Static values only: no `$(...)` forks here, they run on every shell start.

# Homebrew (static equivalent of `brew shellenv`)
export HOMEBREW_PREFIX=/opt/homebrew HOMEBREW_CELLAR=/opt/homebrew/Cellar HOMEBREW_REPOSITORY=/opt/homebrew
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)

export EDITOR=nvim SUDO_EDITOR=nvim
export LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 # Fastlane
export FASTLANE_HIDE_CHANGELOG=true
export CHROME_EXECUTABLE=/Applications/Chromium.app/Contents/MacOS/Chromium

export ANDROID_HOME=$HOME/Library/Android/sdk
export ANDROID_SDK_ROOT=$ANDROID_HOME

# asdf: resolve a tool version like asdf does (env var, then .tool-versions / legacy
# file walking up from $PWD, then ~/.tool-versions), in pure zsh. `asdf which/where`
# costs 30-150 ms per call. Sets REPLY.
export ASDF_DATA_DIR=${ASDF_DATA_DIR:-$HOME/.asdf}
_asdf_version() {
  local tool=$1 legacy=$2 d=$PWD line env=ASDF_${(U)1}_VERSION
  [[ -n ${(P)env} ]] && { REPLY=${(P)env}; return 0 }
  while true; do
    if [[ -r $d/.tool-versions ]]; then
      for line in "${(@f)$(<$d/.tool-versions)}"; do
        [[ $line == ${tool}[[:space:]]* ]] && { REPLY=${${=line}[2]}; return 0 }
      done
    fi
    [[ -n $legacy && -r $d/$legacy ]] && { REPLY=${$(<$d/$legacy)//[[:space:]]/}; return 0 }
    [[ $d == / ]] && break
    d=${d:h}
  done
  [[ $PWD == $HOME/* ]] && return 1
  [[ -r ~/.tool-versions ]] || return 1
  for line in "${(@f)$(<~/.tool-versions)}"; do
    [[ $line == ${tool}[[:space:]]* ]] && { REPLY=${${=line}[2]}; return 0 }
  done
  return 1
}

# JAVA_HOME follows the asdf java version of the current dir (replaces the plugin's
# set-java-home.zsh, which forked `asdf which java` on every prompt).
_asdf_java_home() {
  local REPLY java
  if _asdf_version java .java-version && java=$ASDF_DATA_DIR/installs/java/$REPLY/bin/java && [[ -x $java ]]; then
    export JAVA_HOME=${java:A:h:h}
    export JDK_HOME=$JAVA_HOME
  else
    unset JAVA_HOME JDK_HOME
  fi
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _asdf_java_home
_asdf_java_home
# GOROOT is left unset on purpose: the go binary infers it from its own path.
export ASDF_GOLANG_MOD_VERSION_ENABLED=true

() {
  local REPLY
  _asdf_version flutter && export FLUTTER_ROOT=$ASDF_DATA_DIR/installs/flutter/$REPLY FLUTTER_HOME=$ASDF_DATA_DIR/installs/flutter/$REPLY
  _asdf_version rust && path+=($ASDF_DATA_DIR/installs/rust/$REPLY/bin)
}

# PATH (typeset -U drops duplicates)
typeset -U path PATH
path=(
  $ASDF_DATA_DIR/shims
  /opt/homebrew/bin /opt/homebrew/sbin
  $path
  $ANDROID_HOME/platform-tools
  $ANDROID_HOME/tools
  $HOME/go/bin
  $HOME/.local/bin
  $HOME/.pub-cache/bin
  $HOME/google-cloud-sdk/bin
)
