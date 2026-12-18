#!/bin/sh
# Brash drawing functions for tables

################################### - Imports
. "$(realpath "$(dirname "$0")/characters.sh")"
. "$(realpath "$(dirname "$0")/colors.sh")"
. "$(realpath "$(dirname "$0")/formatting.sh")"

################################### - Constants

################################### - Shorthands

################################### - Functions

# Prints the top row of a table. Specify how much indentation to add before the table, and the width of however many columns you need.
# Usage example:
# TABLE_TOP_ROW indentation width width width...
TABLE_TOP_ROW() {
    local indent="$1"
    shift # remove indentation from args

    local line="${F_TBTOPL}"

    while [[ $# -gt 0 ]]; do
        local width="$1"
        shift 1

        # Add horizontal border for this column
        for ((i=0; i<(width+2); i++)); do
            line+="${T_TBH}"
        done

        # If there are more columns, add center connector
        if [[ $# -gt 0 ]]; then
            line+="${CHAR_TABLE_BORDER_T_T}"
        else
            line+="${TABLE_BORDER_TOP_R}"
        fi
    done

    REGULAR_LINE ${indent} "${line}"
}

# Prints a middle row for a table. Specify how much indentation to add before the table, and the width of however many columns you need.
# Usage example:
# TABLE_MID_ROW indentation width width width...
TABLE_MID_ROW() {
    local indent="$1"
    shift # remove indentation from args

    local line="${TABLE_BORDER_T_L}"

    while [[ $# -gt 0 ]]; do
        local width="$1"
        shift 1

        # Add horizontal border for this column
        for ((i=0; i<(width+2); i++)); do
            line+="${T_TBH}"
        done

        # If there are more columns, add center connector
        if [[ $# -gt 0 ]]; then
            line+="${F_TBC}"
        else
            line+="${F_TBTR}"
        fi
    done

    REGULAR_LINE ${indent} "${line}"
}

# Prints the last row of a table. Specify how much indentation to add before the table, and the width of however many columns you need.
# Usage example:
# TABLE_BOT_ROW indentation width width width...
TABLE_BOT_ROW() {
    local indent="$1"
    shift # remove indentation from args

    local line="${F_TBTR}"

    while [[ $# -gt 0 ]]; do
        local width="$1"
        shift 1

        # Add horizontal border for this column
        for ((i=0; i<(width+2); i++)); do
            line+="${T_TBH}"
        done

        # If there are more columns, add center connector
        if [[ $# -gt 0 ]]; then
            line+="${T_TBTB}"
        else
            line+="${F_TBBR}"
        fi
    done

    REGULAR_LINE ${indent} "${line}"
}

# TABLE_ROW indentation "cell" width "cell" width "cell" width ....
# Example usage: TABLE_ROW indentation "cell content A" <width of a> "cell content B" <width of b>
TABLE_ROW() {
    local indent="$1"
    shift # remove indentation from args

    local cell_line="${F_TBV}"

    while [[ $# -gt 0 ]]; do
        local title="$1"
        local width="$2"
        shift 2

        # Stripping escape sequences to calculate real width.
        visible_width=$(echo -ne "${title}" | sed 's/\x1B\[[0-9;]*[A-Za-z]//g' | wc -m)

        # pad title to width
        padding=""
        padding_width=$((width - visible_width))
        for ((i=0; i<(padding_width); i++)); do
            padding+=" "
        done

        # Add cell with border
        cell_line+=" ${title} ${padding}${F_TBV}"
    done

    REGULAR_LINE ${indent} "${cell_line}"
}