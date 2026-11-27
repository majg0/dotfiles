# What `cx setup` writes for a person's shells: its tools on the path and the compiler cache.
# It adds its line to ~/.zshrc, which a shell whose ZDOTDIR is elsewhere never reads.
if [ -f "$HOME/.config/cx/shell/env.sh" ]; then
	. "$HOME/.config/cx/shell/env.sh"
fi
