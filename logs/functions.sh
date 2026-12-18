#!/usr/bin/env bash
# Brash functions to draw and manage simple one liner logs prints.

################################### - Imports
logs_functions_path="$(realpath -- "${BASH_SOURCE[0]}")"
logs_functions_dir="$(dirname -- "$logs_functions_path")"

. "$(realpath "$logs_functions_dir/../indentation/drawing.sh")"
. "$(realpath "$logs_functions_dir/../steps/functions.sh")"
. "$(realpath "$logs_functions_dir/formatting.sh")"

################################### - Constants

################################### - Variables

################################### - Shorthands

################################### - Functions
raw_log() {
    # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local indent
    local format=""
    local skip=false

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            format=*)       format="${arg#*=}" ;;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done

    # Use the automated, calculated step indentation or the one specified.
    if [[ -z "$indent" ]]; then
        offset=$((step_level + 1))
        local indent="$(indentation "$offset")"
    else
        local indent="$(indentation "$indent")"
    fi

    # Apply strikethrough to the text of the log, if identified as skipped.
    if [[ $skip == true ]]; then
        text="${STRIKE_TROUGH_START}${text}${STRIKE_TROUGH_END}"
    fi

    echo -e "${indent}${format}${text}${RESET}"
}

success() {
    # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip
    local indent
    local format="${FORMAT_SUCCESS}"
    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            big_box*)      format="${FORMAT_BIG_SUCCESS_BOX}" ;;
            small_box*)    format="${FORMAT_SMALL_SUCCESS_BOX}" ;;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done

    raw_log "${text}" skip="${skip}" indent="${indent}" format="$format"
}

error() {
    # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip
    local indent
    local format="${FORMAT_ERROR}"

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            big_box*)      format="${FORMAT_BIG_ERROR_BOX}" ;;
            small_box*)    format="${FORMAT_SMALL_ERROR_BOX}" ;;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done

    raw_log "${text}" skip="${skip}" indent="${indent}" format="$format"
}

warning() {
   # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip
    local indent
    local format="${FORMAT_WARNING}"

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            big_box*)      format="${FORMAT_BIG_WARNING_BOX}" ;;
            small_box*)    format="${FORMAT_SMALL_WARNING_BOX}" ;;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done
    raw_log "${text}" skip="${skip}" indent="${indent}" format="$format"
}

info() {
   # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip=false
    local indent
    local format="${FORMAT_INFO}"

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            big_box*)      format="${FORMAT_BIG_INFO_BOX}" ;;
            small_box*)    format="${FORMAT_SMALL_INFO_BOX}";;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done

    raw_log "${text}" skip="${skip}" indent="${indent}" format="$format"
}

trace() {
   # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip
    local indent
    local format="${FORMAT_TRACE}"

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            big_box*)      format="${FORMAT_BIG_TRACE_BOX}" ;;
            small_box*)    format="${FORMAT_SMALL_TRACE_BOX}" ;;
            *) error "Unknown argument: $arg" indent=0 ;;
        esac
    done

    raw_log "${text}" skip="${skip}" indent="${indent}" format="$format"
}