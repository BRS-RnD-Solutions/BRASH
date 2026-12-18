#!/bin/sh
# Colors for output table formatting by brash

################################### - Imports
steps_colors_path="$(realpath -- "${BASH_SOURCE[0]}")"
steps_colors_dir="$(dirname -- "$steps_colors_path")"

. "$(realpath "${steps_colors_dir}/../ansi/formatting.sh")"
. "$(realpath "$steps_colors_dir/../ansi/colors.sh")"

################################### - Constants
export COLOR_MAIN_STEP_TEXT="${RESET}${BOLD_START}${HIGH_PURPLE}"
export COLOR_MAIN_STEP_NUMBER="${RESET}${PURPLE}"
export COLOR_MAIN_STEP_FORMAT="${RESET}${DARK_PURPLE}"

export COLOR_SUB_STEP_TEXT="${BLUE}"
export COLOR_SUB_STEP_NUMBER="${RESET}${CYAN}"
export COLOR_SUB_STEP_FORMAT="${RESET}${DARK_CYAN}"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export C_MST=$COLOR_MAIN_STEP_TEXT
export C_MSN=$COLOR_MAIN_STEP_NUMBER
export C_MSF=$COLOR_MAIN_STEP_FORMAT
export C_SST=$COLOR_SUB_STEP_TEXT
export C_SSN=$COLOR_SUB_STEP_NUMBER
export C_SSF=$COLOR_SUB_STEP_FORMAT