#!/bin/bash
# File:    tests/run_tests.sh
# Purpose: Runs every test script against the compiled programs and prints a results report.
#          Phase 1 = Milestone 1 build (./campus_m1, M1 menu numbering).
#          Phase 2 = Final build      (./campus,    Final menu numbering) - re-tests all M1 features.
# Author:  Member A and Member B (shared)
#
# Usage (from the project root, after "make" and "make m1"):
#     bash tests/run_tests.sh > test_results_run.txt
# Every "Actual" line is real output captured from the program during this run.

PASS=0
FAIL=0
source tests/test_lib.sh

echo "SMART CAMPUS PROJECT - AUTOMATED TEST RUN"
echo "Run date:   $(date)"
echo "Compiler:   $(g++ --version | head -1)"
echo "Machine:    $(uname -a)"
echo "======================================================================"
echo

EXE=./campus_m1
echo "######## PHASE 1: MILESTONE 1 BUILD ($EXE) ########"
echo
echo "---- Member A tests (loading, facilities, hash table, menu input) ----"
echo
source tests/member_a_tests.sh
echo "---- Member B tests (graph, BFS, department tree, graph/tree loading) ----"
echo
source tests/member_b_tests.sh

EXE=./campus
echo "######## PHASE 2: FINAL BUILD ($EXE) ########"
echo
echo "---- Milestone 1 facility/hash/menu tests re-run on the Final build ----"
echo
source tests/member_a_tests.sh
echo "---- Member A Final tests (name search, category search, category report) ----"
echo
source tests/member_a_final_tests.sh
echo "---- Member B Final tests (shortest path, traversals, statistics, connectivity, M1 regression) ----"
echo
source tests/member_b_final_tests.sh

echo "======================================================================"
echo "SUMMARY: $PASS passed, $FAIL failed, $((PASS+FAIL)) total"
[ "$FAIL" -eq 0 ]
