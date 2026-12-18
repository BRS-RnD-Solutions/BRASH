#!/usr/bin/env bash
# Brash functions to draw and manage current steps.

################################### - Imports
steps_functions_path="$(realpath -- "${BASH_SOURCE[0]}")"
steps_functions_dir="$(dirname -- "$steps_functions_path")"

. "$(realpath "$steps_functions_dir/characters.sh")"
. "$(realpath "$steps_functions_dir/colors.sh")"
. "$(realpath "$steps_functions_dir/formatting.sh")"
. "$(realpath "$steps_functions_dir/../indentation/drawing.sh")"

################################### - Constants

################################### - Variables
# Stack of step counters, starting at level 0
declare -a step_counters=(0)

# Current indentation level
step_level=0

################################### - Shorthands

################################### - Functions

############################################################################

# Configurable step function. Either use self managed indentations and numbers, or specify your own.
step() {
    # Get parameters that must always be specified
    local text="$1"
    shift 1

    # Configurable parameters
    local skip=false
    local indent
    local number
    local increase=true
    local is_main_step=false

    for arg in "$@"; do
        case $arg in
            skip=*)         skip="${arg#*=}" ;;
            indent=*)       indent="${arg#*=}" ;;
            number=*)       number="${arg#*=}" ;;
            increase=*)     increase="${arg#*=}" ;;
            is_main_step=*) is_main_step="${arg#*=}" ;;
            *) ERROR 0 "Unknown argument: $arg" ;;
        esac
    done

    # Automatic increases of step number is the default behavior.
    if [[ $increase == true ]]; then
        ((step_counters[step_level]++))
    fi

    # Getting step number, unless one was specified for whatever reason.
    if [[ -z "$number" ]]; then
        local step_number="${step_counters[step_level]}"
    else
        local step_number=$number
    fi

    # Use the automated, calculated step indentation or the one specified.
    if [[ -z "$indent" ]]; then
        local indent="$(indentation "$step_level")"
    else
        local indent="$(indentation "$indent")"
    fi

    # People can specify that the step is a main, high contrast step.
    if [[ $is_main_step == true ]]; then
        local left="${F_MSL}"
        local right="${F_MSR}"
    else
        local left="${F_SSL}"
        local right="${F_SSR}"
    fi

    # Show the step as a strikethrough if it's flagged as skipped.
    if [[ $skip == true ]]; then
        text="${STRIKE_TROUGH_START}${text}${STRIKE_TROUGH_END}"
    fi

    # Printed output
    echo -e "${indent}${left}${step_number}${right}${text}${RESET}"
}

main_step() {
    # It's a main step, so we gotta reset all indentations
    reset_substeps
    step "$@" is_main_step=true
}

# The next set of steps will be indented by 1 more. step counts starts fresh.
# Usage: begin_substeps
begin_substeps() {
    ((step_level++))
    step_counters[step_level]=0
}

# End the current set of sub steps, go back 1 indentation level and resume the larger set of steps if existing
# Usage: end_substeps
end_substeps() {
    if (( step_level > 0 )); then
        unset 'step_counters[step_level]'
        ((step_level--))
    fi
}

# End all sets of sub steps and go back to the root indentation level and main steps
# Usage: reset_substeps
reset_substeps() {
    for ((i = step_level; i > 0; i--)); do
        unset 'step_counters[i]'
    done
    step_level=0
}