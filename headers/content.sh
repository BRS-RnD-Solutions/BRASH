#!/bin/sh
# Brash functions to manage the contents of script headers

################################### - Imports

################################### - Constants

################################### - Shorthands

################################### - Functions
ENSURE_SCRIPT_TYPE() {
    if [ -z "$SCRIPT_TYPE" ]; then
        SCRIPT_TYPE="TYPELESS"
    fi
}

ENSURE_SCRIPT_TITLE() {
    if [ -z "$SCRIPT_TITLE" ]; then
        SCRIPT_TITLE="NO TITLE GIVEN"
    fi
}

ENSURE_SCRIPT_CREATOR() {
    if [ -z "$SCRIPT_CREATED_BY" ]; then
        SCRIPT_CREATED_BY="NO CREATORS GIVEN."
    fi
}

ENSURE_SCRIPT_CREATION_DATE() {
    if [ -z "$SCRIPT_CREATION_DATE" ]; then
        SCRIPT_CREATION_DATE="NO DATE GIVEN"
    fi
}

ENSURE_SCRIPT_VERSION() {
    if [ -z "$SCRIPT_VERSION" ]; then
        SCRIPT_VERSION="vERR"
    fi
}

ENSURE_LAST_MODIFIED_AT() {
    if [ -z "$SCRIPT_LAST_MODIFICATION" ]; then
        SCRIPT_LAST_MODIFICATION="NO DATE GIVEN"
    fi
}

ENSURE_ALL_SCRIPT_DESCRIPTORS() {
    ENSURE_SCRIPT_TYPE
    ENSURE_SCRIPT_TITLE
    ENSURE_SCRIPT_CREATOR
    ENSURE_SCRIPT_CREATION_DATE
    ENSURE_SCRIPT_VERSION
    ENSURE_LAST_MODIFIED_AT
}