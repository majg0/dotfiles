# Cargo and rustup keep their default homes, ~/.cargo and ~/.rustup. A shell that never sources
# this file (one an agent or an editor starts) builds with those, and an offline build resolves
# only from the home that already holds its crates, so every shell on a machine shares the one.
cargo_home="$HOME/.cargo"

# NOTE: a machine set up while both lived under $XDG_CONFIG_HOME keeps them there until its two
# directories are moved to the default places
if [ ! -d "$cargo_home" ] && [ -d "$XDG_CONFIG_HOME/cargo" ]; then
	export RUSTUP_HOME="$XDG_CONFIG_HOME/rustup"
	export CARGO_HOME="$XDG_CONFIG_HOME/cargo"
	cargo_home="$CARGO_HOME"
fi

# NOTE: adds binaries to path only if not already included
case ":${PATH}:" in
	*:"$cargo_home/bin":*) ;;
	*) export PATH="$cargo_home/bin:$PATH" ;;
esac
unset cargo_home
