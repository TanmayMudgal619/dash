#!/bin/sh
printf '\033c\033]0;%s\a' dash
base_path="$(dirname "$(realpath "$0")")"
"$base_path/dash.x86_64" "$@"
