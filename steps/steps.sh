#!/usr/bin/env bash
# Used to import brash steps features into your bash script

################################### - Imports
steps_path="$(realpath -- "${BASH_SOURCE[0]}")"
steps_dir="$(dirname -- "$steps_path")"

. "$(realpath "$steps_dir/characters.sh")"
. "$(realpath "$steps_dir/colors.sh")"
. "$(realpath "$steps_dir/formatting.sh")"
. "$(realpath "$steps_dir/functions.sh")"