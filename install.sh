#!/bin/bash

set -e

# NOTE: a mod's install script is named for the system it installs on
case "$(uname)" in
	Darwin) MOD=macos ;;
	*) MOD=ubuntu ;;
esac
MOD=${1:-$MOD}

source ./common.sh

source ./env.sh

runmods $MOD installing installed
