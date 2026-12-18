#!/bin/sh
# Usage of colors and characters to define the formatting of steps by brash

################################### - Imports
steps_formatting_path="$(realpath -- "${BASH_SOURCE[0]}")"
steps_formatting_dir="$(dirname -- "$steps_formatting_path")"

. "$(realpath "$steps_formatting_dir/characters.sh")"
. "$(realpath "$steps_formatting_dir/colors.sh")"

. "$(realpath "$steps_formatting_dir/../indentation/colors.sh")"
. "$(realpath "$steps_formatting_dir/../indentation/formatting.sh")"

################################### - Constants
export FORMAT_SUB_STEP_LEFT="${C_SSF}${T_SSBL}${C_SSN}"
export FORMAT_SUB_STEP_RIGHT="${C_SSF}${T_SSBR}${C_IND}${F_VTS}${C_SST}"

export FORMAT_MAIN_STEP_LEFT="${C_MSF}${T_MSBL}${C_MSN}"
export FORMAT_MAIN_STEP_RIGHT="${C_MSF}${T_MSBR}${C_IND}${F_VTS}${C_MST}"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export F_SSL=$FORMAT_SUB_STEP_LEFT
export F_SSR=$FORMAT_SUB_STEP_RIGHT
export F_MSL=$FORMAT_MAIN_STEP_LEFT
export F_MSR=$FORMAT_MAIN_STEP_RIGHT