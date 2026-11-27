export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
[ -d "$ZDOTDIR" ] || mkdir -p "$ZDOTDIR"

export HISTFILE="$ZDOTDIR/.zhistory"
export HISTSIZE=10000
export SAVEHIST=10000
