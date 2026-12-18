#!/bin/sh
# Colors for output indentation formatting by brash

################################### - Imports
indentation_colors_path="$(realpath -- "${BASH_SOURCE[0]}")"
indentation_colors_dir="$(dirname -- "$indentation_colors_path")"

. "$(realpath "$indentation_colors_dir/../ansi/ansi.sh")"
. "$(realpath "$indentation_colors_dir/../ansi/colors.sh")"
. "$(realpath "$indentation_colors_dir/../ansi/formatting.sh")"

################################### - Constants
export COLOR_INDENTATION="${RESET}${HIGH_BLACK}"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export C_IND=$COLOR_INDENTATION