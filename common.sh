black="\033[30m"
red="\033[31m"
green="\033[32m"
yellow="\033[33m"
blue="\033[34m"
magenta="\033[35m"
cyan="\033[36m"
light_gray="\033[37m"

default="\033[39m"

dark_gray="\033[90m"
light_red="\033[91m"
light_green="\033[92m"
light_yellow="\033[93m"
light_blue="\033[94m"
light_magenta="\033[95m"
light_cyan="\033[96m"
white="\033[97m"

# NOTE: every script that sources this one is sourced from the dotfiles directory
base_path=$(pwd -P)
notif_path=$base_path/notifications

function notify() {
	echo -e "$@" >> $notif_path
}

function runmods() {
	local doing="$2"
	local done="$3"
	local modpath modfile modname

	# Each directory is a mod. The glob lists them in lexicographical order, hidden ones
	# (`.git`) left out, and starts no process: a shell runs this three times before its
	# first prompt.
	for modpath in "$base_path"/*/
	do
		modpath=${modpath%/}
		modfile="$modpath/$1.sh"
		# a mod's name is its directory's without the prefix that orders it (`1_xdg` is `xdg`)
		modname=${modpath##*/}
		modname=${modname#*_}
		if test -f "$modfile"; then
			test -n "$doing" && echo -e "\n${light_yellow}$doing $modname${default}"
			source "$modfile"
			test -n "$done" && echo -e "${light_green}$done $modname${default}"
		fi
	done

	# what the mods said through `notify`, shown once all of them have run
	if test -f "$notif_path"; then
		cat "$notif_path"
		\rm -f "$notif_path" > /dev/null
	fi
}
