# Dotfiles

My modular dotfiles, for macOS and Ubuntu.

Each directory is a mod.

The function `runmods` in `common.sh` executes every file of a given name from each mod in lexicographical module order.
Mod dependencies are therefore simply handled by prefixing `1_`, `2_`, etc.

By convention, configuration files go into each mod's `config` folder.

Linking and installing will both each automatically export environment variables before starting.

One tree serves every machine: a script that needs something a machine may lack (a tool, a checkout, a key) checks for it first, so a shell starts clean wherever a mod's install has not run.

## Whose they are

The dotfiles are a person's. `.zshenv` takes them in a shell at a terminal, and in one a remote login runs a command in. A shell a program starts (an agent's, an editor's, an app reading its user's environment) keeps the environment that program gave it, and reads only what every process reads: `git/config/config` and `ssh/config`.

1Password is the person's alone. An interactive shell names its ssh agent and has git read `git/config/person`, which signs through it (`op/rc.sh`). Neither file every process reads names 1Password, so nothing but the person at a terminal reaches it. A process the person starts from their own shell inherits that shell's environment.

Cargo and rustup keep their default homes, so every shell on a machine builds from the one home whether or not it took this environment.

## Usage

1. Clone anywhere.
2. `source link.sh`.
3. `source install.sh`.

## Scripts

- `env.sh` exports environment variables; sourced by `.zshenv`.
- `link.sh` runs `env.sh` and links configuration files into system folders.
- `install.sh` runs `env.sh` and installs remote files onto the system: each mod's `macos.sh` or `ubuntu.sh`, picked by `uname`, or the one named (`source install.sh ubuntu`).
- `alias.sh` defines aliases from mods and the optional `~/.aliases` file; sourced by `.zshrc`.
- `rc.sh` runs commands at shell startup; sourced by `.zshrc`.

## Notes

1. Remember to setup the 1password agent https://developer.1password.com/docs/ssh/get-started/#step-3-turn-on-the-1password-ssh-agent
