if [ -f "$XDG_CONFIG_HOME/fzf/fzf.zsh" ]; then
	# NOTE: written by fzf's own installer (macos.sh runs it with --xdg)
	source "$XDG_CONFIG_HOME/fzf/fzf.zsh"
elif [ -d /usr/share/doc/fzf/examples ]; then
	# NOTE: where Ubuntu's package keeps them
	source /usr/share/doc/fzf/examples/key-bindings.zsh
	source /usr/share/doc/fzf/examples/completion.zsh
fi
