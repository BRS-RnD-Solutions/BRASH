#!/bin/sh
# Colors for script headers used by brash

################################### - Imports
. "$(realpath "$(dirname "$0")/../ansi/ansi.sh")"
. "$(realpath "$(dirname "$0")/../ansi/colors.sh")"
. "$(realpath "$(dirname "$0")/../ansi/formatting.sh")"

################################### - Constants
export COLOR_HEADER_OUTER_BORDER="${RESET}${THALES_DARK_BLUE}"
export COLOR_HEADER_INNER_BORDER="${RESET}${THALES_CYAN}"
export COLOR_HEADER_TYPE="${RESET}${BOLD_START}${CYAN}"
export COLOR_HEADER_TITLE="${RESET}${BOLD_START}${HIGH_CYAN}"
export COLOR_HEADER_SUB="${RESET}${BOLD_START}${DARK_WHITE}"
export COLOR_HEADER_SUB_INFO="${RESET}${DARK_WHITE}"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export C_HOB=$COLOR_HEADER_OUTER_BORDER
export C_HIB=$COLOR_HEADER_INNER_BORDER
export C_HTY=$COLOR_HEADER_TYPE
export C_HTI=$COLOR_HEADER_TITLE
export C_HSB=$COLOR_HEADER_SUB
export C_HSI=$COLOR_HEADER_SUB_INFO