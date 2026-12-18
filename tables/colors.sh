#!/bin/sh
# Colors for output table formatting by brash

################################### - Imports
. "$(realpath "$(dirname "$0")/../indentation/colors.sh")"

################################### - Constants
export COLOR_TABLE_BORDER=$C_IND

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export C_TB=$COLOR_TABLE_BORDER