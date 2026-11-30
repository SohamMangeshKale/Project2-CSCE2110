# File:    tests/test_lib.sh
# Purpose: Helper functions shared by every test script (sourced by tests/run_tests.sh).
# Author:  Member A (Soham Mangesh Kale) and Member B (Anshika Alok Pandey), shared
#
#   t  ID "description" DIR 'input' "expected" [line|absent]
#        runs:  printf 'input' | $EXE DIR
#        default : PASS if "expected" appears anywhere in the output
#        line    : PASS if "expected" is a complete output line
#        absent  : PASS if "expected" does NOT appear in the output
#   s  ID "description" DIR 'input' 'grep-regex' 'sed-expr' "expected,comma,list"
#        keeps the output lines matching grep-regex, applies the sed expression,
#        joins them with commas and compares with the expected list.
#   Every "Actual" value is captured from the real program output.

S=data                  # instructor sample data
E=testdata/errors       # Milestone 1 error file set

# Run the program. Prompts are split onto their own lines so whole-line checks work.
run_prog() {   # $1 = data dir ("-" = pass no argument, use default data/), $2 = printf-style input
    if [ "$1" = "-" ]; then
        printf -- "$2" | $EXE 2>&1 | sed -E 's/(Enter [^:]*: )/\1\n/g'
    else
        printf -- "$2" | $EXE "$1" 2>&1 | sed -E 's/(Enter [^:]*: )/\1\n/g'
    fi
}

record() {     # id desc dir input expected actual result
    echo "Test $1: $2"
    echo "  Input:    data dir = $3 ; typed = $4"
    echo "  Expected: $5"
    echo "  Actual:   $6"
    echo "  Result:   $7"
    echo
    if [ "$7" = "PASS" ]; then PASS=$((PASS+1)); else FAIL=$((FAIL+1)); fi
}

t() {
    local id="$1" desc="$2" dir="$3" input="$4" expect="$5" mode="$6"
    local out; out=$(run_prog "$dir" "$input")
    local actual result
    case "$mode" in
        line)
            if printf '%s\n' "$out" | grep -Fxq -- "$expect"; then result=PASS; actual="$expect"
            else result=FAIL; actual="(line not found) $(printf '%s\n' "$out" | tail -3 | tr '\n' '/')"; fi
            expect="line: $expect" ;;
        absent)
            if printf '%s\n' "$out" | grep -Fq -- "$expect"; then result=FAIL; actual="(unexpectedly present)"
            else result=PASS; actual="(not present in output)"; fi
            expect="output does not contain: $expect" ;;
        *)
            local hit; hit=$(printf '%s\n' "$out" | grep -F -m1 -- "$expect")
            if [ -n "$hit" ]; then result=PASS; actual="$hit"
            else result=FAIL; actual="(not found) $(printf '%s\n' "$out" | tail -3 | tr '\n' '/')"; fi ;;
    esac
    record "$id" "$desc" "$dir" "$(printf '%s' "$input" | sed 's/\\n/ <Enter> /g')" "$expect" "$actual" "$result"
}

s() {
    local id="$1" desc="$2" dir="$3" input="$4" rx="$5" sedx="$6" expect="$7"
    local out; out=$(run_prog "$dir" "$input")
    local actual; actual=$(printf '%s\n' "$out" | grep -E -- "$rx" | sed -E -- "$sedx" | paste -sd, -)
    local result=FAIL; [ "$actual" = "$expect" ] && result=PASS
    record "$id" "$desc" "$dir" "$(printf '%s' "$input" | sed 's/\\n/ <Enter> /g')" "$expect" "$actual" "$result"
}

# Run the program with a valgrind/ASan style memory check is done separately (tests/memcheck.sh).
