#!/bin/sh
# Terminal characters used by brash script headers

################################### - Imports

################################### - Constants
export CHAR_BORDER_TOP_L="▛"
export CHAR_BORDER_TOP_C="▀"
export CHAR_BORDER_TOP_R="▜"
export CHAR_BORDER_MID_L="▌"
export CHAR_BORDER_MID_R="▐"
export CHAR_BORDER_BOT_L="▙"
export CHAR_BORDER_BOT_C="▄"
export CHAR_BORDER_BOT_R="▟"

export CHAR_BORDER_INNER_TOP_V="╽"
export CHAR_BORDER_INNER_BOT_V="╿"
export CHAR_BORDER_INNER_MID_L="╼"
export CHAR_BORDER_INNER_MID_R="╾"
export CHAR_BORDER_INNER_MID_C="━"
export CHAR_BORDER_INNER_MID_V="┃"
export CHAR_BORDER_INNER_MID_J="╋"


################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export T_BTL=$CHAR_BORDER_TOP_L
export T_BTC=$CHAR_BORDER_TOP_C
export T_BTR=$CHAR_BORDER_TOP_R
export T_BML=$CHAR_BORDER_MID_L
export T_BMR=$CHAR_BORDER_MID_R
export T_BBL=$CHAR_BORDER_BOT_L
export T_BBC=$CHAR_BORDER_BOT_C
export T_BBR=$CHAR_BORDER_BOT_R

export T_BITV=$CHAR_BORDER_INNER_TOP_V
export T_BIBV=$CHAR_BORDER_INNER_BOT_V
export T_BIML=$CHAR_BORDER_INNER_MID_L
export T_BIMR=$CHAR_BORDER_INNER_MID_R
export T_BIMC=$CHAR_BORDER_INNER_MID_C
export T_BIMV=$CHAR_BORDER_INNER_MID_V
export T_BIMJ=$CHAR_BORDER_INNER_MID_J