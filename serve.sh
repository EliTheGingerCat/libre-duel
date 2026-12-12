#!/bin/bash

CRASH_MESSAGE="Rojo crashed (large filesystem change?) Restarting, though you'll need to reconnect in Studio"

clean_up() {
	kill "$sourcemap_pid" 2>/dev/null
	echo "
	Goodbye!"
}
trap clean_up EXIT
trap 'exit 0' INT

if pgrep -x rojo > /dev/null; then
    read -rp "Rojo is already active in another process. Kill it? [y / n]
    If you do not kill it, this wrapper will exit
    " -n 1 answer
    if [[ "$answer" == [yY] || "$answer" == [yes] ]]; then
        pkill -x rojo
    else
    	exit
    fi
fi

rojo sourcemap default.project.jsonc --include-non-scripts --watch -o sourcemap.json &
sourcemap_pid=$!

lune run git_info

project_file="default.project.jsonc"
if [[ "$1" == "--nm" || "$1" == "--no-map" ]]; then
	shift
	lune run generate_no_map
	project_file="no_map.project.jsonc"
	echo "
	Serving without a map | localhost:34872"
else
	echo "
	Serving with a map | localhost:34872"
fi

until rojo serve "$project_file" "$@" > /dev/null; do
	echo "$CRASH_MESSAGE"
	sleep 1
done
