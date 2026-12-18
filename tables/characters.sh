#!/bin/sh
# Terminal characters used by brash table formatting and drawing

################################### - Imports

################################### - Constants
export CHAR_TABLE_BORDER_V="┃"
export CHAR_TABLE_BORDER_T_L="┣"
export CHAR_TABLE_BORDER_T_R="┫"
export CHAR_TABLE_BORDER_C="╋"
export CHAR_TABLE_BORDER_H="━"
export CHAR_TABLE_BORDER_TOP_L="┏"
export CHAR_TABLE_BORDER_TOP_R="┓"
export CHAR_TABLE_BORDER_BOT_L="┗"
export CHAR_TABLE_BORDER_BOT_R="┛"
export CHAR_TABLE_BORDER_T_T="┳"
export CHAR_TABLE_BORDER_T_B="┻"

################################### - Shorthands
# These removes verbosity. Verbosity is great. Only to be used within brash.
# If you don't like verbosity, grow up.

export T_TBV=$CHAR_TABLE_BORDER_V
export T_TBTL=$CHAR_TABLE_BORDER_T_L
export T_TBTR=$CHAR_TABLE_BORDER_T_R
export T_TBC=$CHAR_TABLE_BORDER_C
export T_TBH=$CHAR_TABLE_BORDER_H
export T_TBTOPL=$CHAR_TABLE_BORDER_TOP_L
export T_TBTOPR=$CHAR_TABLE_BORDER_TOP_R
export T_TBBL=$CHAR_TABLE_BORDER_BOT_L
export T_TBBR=$CHAR_TABLE_BORDER_BOT_R
export T_TBTT=$CHAR_TABLE_BORDER_T_T
export T_TBTB=$CHAR_TABLE_BORDER_T_B