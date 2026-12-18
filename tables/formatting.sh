#!/bin/sh
# Usage of colors and characters to define the formatting of tables by brash

################################### - Imports
. "$(realpath "$(dirname "$0")/characters.sh")"
. "$(realpath "$(dirname "$0")/colors.sh")"

################################### - Constants
export FORMAT_TABLE_BORDER_V="${C_TB}${T_TBV}"
export FORMAT_TABLE_BORDER_T_L="${C_TB}${T_TBTL}"
export FORMAT_TABLE_BORDER_T_R="${C_TB}${T_TBTR}"
export FORMAT_TABLE_BORDER_C="${C_TB}${T_TBC}"
export FORMAT_TABLE_BORDER_H="${C_TB}${T_TBH}"
export FORMAT_TABLE_BORDER_TOP_L="${C_TB}${T_TBTOPL}"
export FORMAT_TABLE_BORDER_TOP_R="${C_TB}${T_TBTOPR}"
export FORMAT_TABLE_BORDER_BOT_L="${C_TB}${T_TBBL}"
export FORMAT_TABLE_BORDER_BOT_R="${C_TB}${T_TBBR}"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export F_TBV=$FORMAT_TABLE_BORDER_V
export F_TBTL=$FORMAT_TABLE_BORDER_T_L
export F_TBTR=$FORMAT_TABLE_BORDER_T_R
export F_TBC=$FORMAT_TABLE_BORDER_C
export F_TBH=$FORMAT_TABLE_BORDER_H
export F_TBTOPL=$FORMAT_TABLE_BORDER_TOP_L
export F_TBTOPR=$FORMAT_TABLE_BORDER_TOP_R
export F_TBBL=$FORMAT_TABLE_BORDER_BOT_L
export F_TBBR=$FORMAT_TABLE_BORDER_BOT_R