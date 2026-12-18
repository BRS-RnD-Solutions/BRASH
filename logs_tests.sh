#!/usr/bin/env bash
# Test out all features of BRASH logs

################################### - Imports
logs_tests_path="$(realpath -- "${BASH_SOURCE[0]}")"
logs_tests_dir="$(dirname -- "$logs_tests_path")"

. "$(realpath "$logs_tests_dir/logs/logs.sh")"
. "$(realpath "$logs_tests_dir/steps/steps.sh")"
################################### - Constants

################################### - Tests

printf "======================================================\n"
printf "Regular usage\n"
printf "======================================================\n"

success "I dont have a box"
warning "I dont have a box"
error "I dont have a box"
info "I dont have a box"
trace "I dont have a box"
success "I got a small box" small_box
warning "I got a small box" small_box
error "I got a small box" small_box
info "I got a small box" small_box
trace "I got a small box" small_box
success "I got a big box" big_box
warning "I got a big box" big_box
error "I got a big box" big_box
info "I got a big box" big_box
trace "I got a big box" big_box

printf "======================================================\n"
printf "Formats through steps\n"
printf "======================================================\n"

main_step "Main step"
success "output at main steps"
begin_substeps
step "Sub step"
warning "output at sub steps"
step "traces under a step"
trace "hello am a trace"
step "traces under a step"
trace "hello am a trace"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Allows custom indentation levels\n"
printf "======================================================\n"

info "Im the default, indented by 1 to fit under main steps"
error "I specified an indentation of 0" indent=0

printf "======================================================\n"
printf "Allow skipping\n"
printf "======================================================\n"

success "I dont have a box" skip=true
warning "I dont have a box" skip=true
error "I dont have a box" skip=true
info "I dont have a box" skip=true
trace "I dont have a box" skip=true
success "I got a small box" small_box skip=true
warning "I got a small box" small_box skip=true
error "I got a small box" small_box skip=true
info "I got a small box" small_box skip=true
trace "I got a small box" small_box skip=true
success "I got a big box" big_box skip=true
warning "I got a big box" big_box skip=true
error "I got a big box" big_box skip=true
info "I got a big box" big_box skip=true
trace "I got a big box" big_box skip=true