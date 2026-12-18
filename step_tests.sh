#!/usr/bin/env bash
# Test out all features of BRASH steps

################################### - Imports
step_tests_path="$(realpath -- "${BASH_SOURCE[0]}")"
step_tests_dir="$(dirname -- "$step_tests_path")"

. "$(realpath "$step_tests_dir/steps/steps.sh")"
################################### - Constants

################################### - Tests

printf "======================================================\n"
printf "Automated step numbering & indentation\n"
printf "======================================================\n"

step "first step"
step "second step"

begin_substeps
step "first substep"
step "second substep"

begin_substeps
step "first sub substep"
step "second sub substep"
end_substeps

step "third substep"

begin_substeps
step "first sub substep"
step "second sub substep"
end_substeps

step "fourth substep"
step "fifth substep"
end_substeps

step "third step"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Too many sub steps begin / end don't impact it\n"
printf "======================================================\n"

step "first step"
begin_substeps
begin_substeps
begin_substeps
step "3 indentations deep"
end_substeps
end_substeps
end_substeps
end_substeps
step "second step, even after 4 end steps"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Steps can have custom numbers\n"
printf "======================================================\n"

step "first step"
step "step 99!" number="99"
step "third step"
step "step x!" number="x"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Can specify you don't want to increase step count\n"
printf "======================================================\n"

step "I say step 0" increase=false
step "I say step 1"
step "I say step x" increase=false number="x"
step "I say step 2"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Can specify custom indentation level\n"
printf "======================================================\n"
step "Im not indented."
step "Im indented 3 times" indent=3
step "Im not indented."

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "Can visually identify a step as skipped\n"
printf "======================================================\n"
step "Im skipped" skip=true
step "Im not skipped"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "reset_substeps brings us back to root steps\n"
printf "======================================================\n"
step "Im root step"
begin_substeps
step "im sub step"
begin_substeps
step "im sub sub step"

reset_substeps
step "Im root step, and step 2"

# RESET FOR NEXT TEST
step_counters=(0)
step_level=0

printf "======================================================\n"
printf "main steps, at root, are identified differently\n"
printf "======================================================\n"

main_step "im a main step"
step "im a regular step"

main_step "im the 3rd root step, main step styled and skipped" skip=true
begin_substeps
step "im the first sub step"
begin_substeps
step "im the second sub step"

main_step "im the 4th root step"