mkdir -p "$XDG_CONFIG_HOME/1Password"
ln -sfn "$modpath/config/ssh" "$XDG_CONFIG_HOME/1Password/ssh"

# 1Password's agent answers at ~/.1password/agent.sock on every system: macOS keeps the socket in
# the app's group container, so it is linked to where Linux has it.
if [ -d "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t" ]; then
	mkdir -p "$HOME/.1password"
	ln -sfn "$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock" "$HOME/.1password/agent.sock"
fi
