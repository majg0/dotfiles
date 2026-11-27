# 1Password is the person's alone. An interactive shell names its ssh agent and has git read the
# configuration that signs through it (git/config/person). No file every process reads names
# either (ssh's config, git's `config`), so nothing but the person at a terminal reaches it.
export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/person"

if [ -f "$XDG_CONFIG_HOME/op/plugins.sh" ]; then
	source "$XDG_CONFIG_HOME/op/plugins.sh"
fi
