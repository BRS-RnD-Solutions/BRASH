#!/bin/sh
# Abstraction of regular terminal text formatting, using abstracted ansi values

################################### - Imports
ansi_formatting_path="$(realpath -- "${BASH_SOURCE[0]}")"
ansi_formatting_dir="$(dirname -- "$ansi_formatting_path")"

. "$(realpath "$ansi_formatting_dir/ansi.sh")"

################################### - Constants

# Reset all colors and formats back to terminal defaults.
export RESET="${ANSI_START}${INDEX_RESET}${ANSI_END}"

# Dims text
export LOW_INTENSITY="${ANSI_START}${INDEX_LOW_INTENSITY}${ANSI_END}"

# Thicken text after its call
export BOLD_START="${ANSI_START}${INDEX_BOLD}${ANSI_END}"
# Makes text thin again, after BOLD_START was called
export BOLD_END="${ANSI_START}${INDEX_NO_BOLD}${ANSI_END}"

# Italicizes the texts until ITALIC_END is called
export ITALIC_START="${ANSI_START}${INDEX_ITALIC}${ANSI_END}"
# Stops text italizing, after ITALIC_START was called
export ITALIC_END="${ANSI_START}${INDEX_NO_ITALIC}${ANSI_END}"

# Starts adding underline to following texts
export UNDERLINE_START="${ANSI_START}${INDEX_UNDERLINE}${ANSI_END}"
# Stops underlining text, started by UNDERLINE_START
export UNDERLINE_END="${ANSI_START}${INDEX_NO_UNDERLINE}${ANSI_END}"

# Begin adding a line in the middle of characters
export STRIKE_TROUGH_START="${ANSI_START}${INDEX_STRIKE_TROUGH}${ANSI_END}"
# Stops adding a line in the middle of characters, started by STRIKE_TROUGH_START
export STRIKE_TROUGH_END="${ANSI_START}${INDEX_NO_STRIKE_TROUGH}${ANSI_END}"

# Start making the background the forground color, and vise versa
export COLOR_SWAP_START="${ANSI_START}${INDEX_COLOR_SWAP}${ANSI_END}"
# Makes the background and forground back to their regular colors after being swapped by COLOR_SWAP_START
export COLOR_SWAP_END="${ANSI_START}${INDEX_NO_COLOR_SWAP}${ANSI_END}"

# Start making the characters blink. Heavy chances of not being supported
export BLINK_START="${ANSI_START}${INDEX_BLINK}${ANSI_END}"
# Stops making the characters blink after starting the blink with BLINK_START
export BLINK_END="${ANSI_START}${INDEX_NO_BLINK}${ANSI_END}"