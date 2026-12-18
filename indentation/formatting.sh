#!/bin/sh
# Usage of colors and characters to define the formatting of identations by brash

################################### - Imports
indentation_formatting_path="$(realpath -- "${BASH_SOURCE[0]}")"
indentation_formatting_dir="$(dirname -- "$indentation_formatting_path")"

. "$(realpath "$indentation_formatting_dir/characters.sh")"

################################### - Constants
export FORMAT_INDENT=" ${T_IVF}    "
export FORMAT_VERTICAL_TEXT_SEPARATOR=" ${T_IHF} "

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export F_IND=$FORMAT_INDENT
export F_VTS=$FORMAT_VERTICAL_TEXT_SEPARATOR