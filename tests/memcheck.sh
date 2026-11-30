#!/bin/bash
# File:    tests/memcheck.sh
# Purpose: Memory check (NFR-11). Uses Valgrind when it is installed (CELL), otherwise falls back to
#          AddressSanitizer + LeakSanitizer. Exercises every menu option on several data sets.
# Author:  Member B (Anshika Alok Pandey)
# Usage (project root):  bash tests/memcheck.sh

INPUT='1\n2\nF004\n3\nRoom 101\n4\nClassroom\n5\n6\n7\nLibrary\n8\nLibrary\nGym\n9\nNew Dept\nPhysics\n10\nPhysics\n11\n12\n13\n14\n15\n16\n17\nabc\n99\n0\n'
DIRS="data testdata/errors testdata/collision testdata/ties testdata/emptyfiles testdata/emptytree testdata/crlf"

if command -v valgrind >/dev/null 2>&1; then
    echo "Tool: valgrind $(valgrind --version)"
    g++ -std=c++11 -g -Iinclude src/*.cpp -o /tmp/campus_mem || exit 1
    for d in $DIRS; do
        printf -- "$INPUT" | valgrind --leak-check=full --error-exitcode=9 -q /tmp/campus_mem $d > /dev/null
        echo "  $d: valgrind exit code $? (0 = no leaks, no memory errors)"
    done
else
    echo "Tool: AddressSanitizer + LeakSanitizer + UBSan ($(g++ --version | head -1)); valgrind not installed"
    g++ -std=c++11 -g -fsanitize=address,undefined -fno-omit-frame-pointer -Iinclude src/*.cpp -o /tmp/campus_mem || exit 1
    for d in $DIRS; do
        printf -- "$INPUT" | /tmp/campus_mem $d > /dev/null 2>/tmp/mem_err.txt
        echo "  $d: exit code $?, sanitizer report bytes: $(wc -c < /tmp/mem_err.txt) (0 = no leaks, no memory errors)"
    done
fi
