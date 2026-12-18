#!/bin/sh
# Colors for output logs formatting by brash

################################### - Imports
logs_colors_path="$(realpath -- "${BASH_SOURCE[0]}")"
logs_colors_dir="$(dirname -- "$logs_colors_path")"

. "$(realpath "${logs_colors_dir}/../ansi/formatting.sh")"
. "$(realpath "$logs_colors_dir/../ansi/colors.sh")"

################################### - Constants
export COLOR_ERROR_HIGH="${RESET}${BOLD_START}${HIGH_RED}"
export COLOR_ERROR="${RESET}${BOLD_END}${RED}"
export COLOR_ERROR_DATA="${RESET}${BOLD_END}${DARK_RED}"

export COLOR_SUCCESS_HIGH="${RESET}${HIGH_GREEN}${BOLD_START}"
export COLOR_SUCCESS="${RESET}${GREEN}"
export COLOR_SUCCESS_DATA="${RESET}${DARK_GREEN}"

export COLOR_INFO_HIGH="${RESET}${BOLD_START}${HIGH_BLUE}"
export COLOR_INFO="${RESET}${BOLD_END}${BLUE}"
export COLOR_INFO_DATA="${RESET}${BOLD_END}${DARK_BLUE}"

export COLOR_TRACE_HIGH="${RESET}${BOLD_START}${HIGH_BLACK}"
export COLOR_TRACE="${RESET}${BOLD_END}${DARK_WHITE}"
export COLOR_TRACE_DATA="${RESET}${BOLD_END}${HIGH_BLACK}${LOW_INTENSITY}"

export COLOR_WARNING_HIGH="${RESET}${HIGH_YELLOW}${BOLD_START}"
export COLOR_WARNING="${RESET}${YELLOW}"
export COLOR_WARNING_DATA="${RESET}${DARK_YELLOW}"