#!/usr/bin/env bash
# Used to import brash logs features into your bash script

################################### - Imports
logs_path="$(realpath -- "${BASH_SOURCE[0]}")"
logs_dir="$(dirname -- "$logs_path")"

. "$(realpath "$logs_dir/functions.sh")"
. "$(realpath "$logs_dir/colors.sh")"
. "$(realpath "$logs_dir/characters.sh")"