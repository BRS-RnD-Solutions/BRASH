#!/bin/sh
# Brash drawing indentations for script headers.

################################### - Imports
indentation_drawing_path="$(realpath -- "${BASH_SOURCE[0]}")"
indentation_drawing_dir="$(dirname -- "$indentation_drawing_path")"

. "$(realpath "$indentation_drawing_dir/characters.sh")"
. "$(realpath "$indentation_drawing_dir/colors.sh")"
. "$(realpath "$indentation_drawing_dir/formatting.sh")"

################################### - Constants

################################### - Shorthands

################################### - Functions
# Manages how indented an echo has to be. Can be used as standalone.
# Usage: INDENTATION amount
indentation() {
    local level="$1"
    local indent=""
    for i in $(seq 1 "$level" 2>/dev/null); do
        indent="${indent}${F_IND}"
    done
    printf "%s" "${C_IND}$indent${RESET}"
}

