#!/bin/sh
# Brash drawing functions for script headers.

################################### - Imports
. "$(realpath "$(dirname "$0")/characters.sh")"
. "$(realpath "$(dirname "$0")/colors.sh")"
. "$(realpath "$(dirname "$0")/content.sh")"

################################### - Constants

################################### - Shorthands

################################### - Functions
HEADER_TOP() {
    printf "${C_HOB}"
    printf "${T_BTL}"
    printf "${T_BTC}%.0s" $(seq 1 62)
    echo -e "${T_BTR}${RESET}"
}

HEADER_BOT() {
    printf "${C_HOB}"
    printf "${T_BBL}"
    printf "${T_BBC}%.0s" $(seq 1 62)
    echo -e "${T_BBR}${RESET}"
}

HEADER_CELL_START() {
    printf "${C_HOB}${T_BML}${RESET}"
}

HEADER_CELL_END() {
    echo -e "${C_HOB}${T_BMR}${RESET}"
}

HEADER_CELL_NAME() {
    local cell_content="$*"
    printf "${C_HSB} "
    printf "%-10.10s" "${cell_content}"
    printf " ${RESET}"
}

HEADER_CELL_JUNCTION() {
    printf "${C_HIB}${T_BIMV}${RESET}"
}

HEADER_CELL_METADATA() {
    local cell_content="$*"
    printf "${C_HSI} "
    printf "%-47.47s" "${cell_content}"
    printf " ${RESET}"
}

HEADER_CELL_LINE() {
    local cell_name="$1"
    local cell_data="$2"

    HEADER_CELL_START
    HEADER_CELL_NAME "${cell_name}"
    HEADER_CELL_JUNCTION
    HEADER_CELL_METADATA "${cell_data}"
    HEADER_CELL_END
}

HEADER_CELL_LAST() {
    local cell_name="$1"
    local cell_data="$2"

    HEADER_CELL_START
    HEADER_CELL_NAME "${cell_name}"
    printf "${C_HIB}${T_BIBV}${RESET}"
    HEADER_CELL_METADATA "${cell_data}"
    HEADER_CELL_END
}

# Print your script's header in the terminal.
HEADER() {
    # Ensures script descriptors are not going to be empty
    ENSURE_ALL_SCRIPT_DESCRIPTORS

    if $NO_HEADER; then
        return 0
    fi

    # Top of the box
    HEADER_TOP

    # Title area. Uses specific colors so it's outside of regular lines.
    HEADER_CELL_START
    printf "${RESET}${C_HTY} "
    printf "%-10.10s" "${SCRIPT_TYPE}"
    printf " ${RESET}${C_HIB}${T_BITV}"

    printf "${C_HTI} "
    printf "%-47.47s" "${SCRIPT_TITLE}"
    printf " ${RESET}"
    HEADER_CELL_END

    # Separator line
    HEADER_CELL_START
    printf "${C_HIB}${T_BIML}"
    printf "${T_BIMC}%.0s" $(seq 1 11)
    printf "${T_BIMJ}"
    printf "${T_BIMC}%.0s" $(seq 1 48)
    printf "${C_HIB}${T_BIMR}${RESET}"
    HEADER_CELL_END

    # All the script's metadata
    HEADER_CELL_LINE "created by" "${SCRIPT_CREATED_BY}"
    HEADER_CELL_LINE "created at" "${SCRIPT_CREATED_AT}"
    HEADER_CELL_LINE "last modif" "${SCRIPT_LAST_MODIFICATION}"
    HEADER_CELL_LAST "version" "${SCRIPT_VERSION}"

    # Ends the header
    HEADER_BOT
}
