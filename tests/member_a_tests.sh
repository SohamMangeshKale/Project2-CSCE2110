# File:    tests/member_a_tests.sh
# Purpose: Milestone 1 tests for loading helpers, facilities, the custom hash table and menu input.
#          Uses only menu options 1, 2 and 0 (Exit), which are the same in the M1 and Final menus,
#          so this file is run against BOTH builds.
# Author:  Member A (Soham Mangesh Kale)
# Sourced by tests/run_tests.sh (needs the helpers in tests/test_lib.sh).
# Covers: LOAD, FAC-1/2/3/6, HASH-1..7, UI-4/5/7, NFR-10

# ---- File loading (sample data, missing files, facility rejections) ----
t L01 "Sample load: buildings summary" $S '0\n' "buildings.txt: 7 accepted, 0 rejected"
t L02 "Sample load: connections summary" $S '0\n' "connections.txt: 6 accepted, 0 rejected"
t L03 "Sample load: facilities summary includes hash capacity, entries, collisions" $S '0\n' "facilities.txt: 10 accepted, 0 rejected (hash table capacity 11,entries 10,collisions 1)"
t L04 "Sample load: departments summary" $S '0\n' "departments.txt: 7 accepted, 0 rejected"
t L05 "Missing file: error names the file" testdata/missingfacilities '0\n' "ERROR: cannot open testdata/missingfacilities/facilities.txt"
t L17 "Missing file: treated as empty, summary still printed" testdata/missingfacilities '0\n' "facilities.txt: 0 accepted, 0 rejected"
t L18 "Missing file: program continues and menu still works" testdata/missingfacilities '1\n0\n' "No facilities are loaded."
t L19 "Duplicate facility ID differing only by case rejected (f001 vs F001)" $E '0\n' "WARNING: facilities.txt line 5: duplicate facility ID F001 (first record kept)"
t L20 "Exact duplicate facility ID rejected" $E '0\n' "WARNING: facilities.txt line 4: duplicate facility ID F001 (first record kept)"
t L21 "Invalid facility ID format rejected" $E '0\n' "WARNING: facilities.txt line 6: invalid facility ID 'F1'"
t L22 "Unknown building in facilities rejected, name reported" $E '0\n' "WARNING: facilities.txt line 8: unknown building 'Atlantis'"
t L27 "Facility with empty name rejected" $E '0\n' "WARNING: facilities.txt line 9: empty required field"
t L28 "Facility with too few fields rejected" $E '0\n' "WARNING: facilities.txt line 10: wrong field count (expected 4, found 3)"
t L29 "Facilities summary on error file (4 accepted, 6 rejected)" $E '0\n' "facilities.txt: 4 accepted, 6 rejected (hash table capacity 11,entries 4,collisions 0)"
t L30 "Rejected duplicates keep the FIRST record (F001 not overwritten)" $E '2\nF001\n0\n' "Found: F001 | Main Reading Room | Library | Library"
t L31 "Lowercase ID in data file is stored uppercase; building spelling comes from buildings.txt" $E '2\nF002\n0\n' "Found: F002 | Tutoring Center | Library | Tutoring Center"
t L32 "Category spelling of the first accepted record is reused (CLASSROOM -> classroom)" $E '1\n0\n' "  F008 | Lab | Science Building | classroom" line
t L33 "A # inside a facility name is ordinary text (not a comment)" $E '1\n0\n' "  F004 | Room #5 | Gym | classroom" line
t L34 "All files missing (data directory does not exist): four errors, no crash" testdata/doesnotexist '0\n' "ERROR: cannot open testdata/doesnotexist/departments.txt"
t L35 "Empty files: every summary shows 0 accepted, 0 rejected" testdata/emptyfiles '0\n' "facilities.txt: 0 accepted, 0 rejected (hash table capacity 11,entries 0,collisions 0)"
t L36 "Empty files: view facilities shows a clear message" testdata/emptyfiles '1\n0\n' "No facilities are loaded."
t L37 "Windows line endings (CRLF): buildings load, \\r trimmed" testdata/crlf '0\n' "buildings.txt: 2 accepted, 0 rejected"
t L38 "Windows line endings: facilities load; lowercase id, extra spaces, '#' in name" testdata/crlf '1\n0\n' "  F001 | Room #5 | Library | Classroom" line
t L39 "Windows line endings: departments load with padded names" testdata/crlf '0\n' "departments.txt: 2 accepted, 0 rejected"
t L40 "Windows line endings: connections load" testdata/crlf '0\n' "connections.txt: 1 accepted, 0 rejected"
t L41 "Default data directory is data/ when no argument is given" - '0\n' "facilities.txt: 10 accepted, 0 rejected"
t L42 "Data directory argument with a trailing slash works" testdata/crlf/ '0\n' "facilities.txt: 2 accepted, 0 rejected"

# ---- Facility display ----
t F01 "View all facilities: total shown" $S '1\n0\n' "Total facilities: 10"
s F02 "View all facilities: file order F001..F010" $S '1\n0\n' '^  F[0-9]{3} ' 's/^  (F[0-9]{3}).*/\1/' "F001,F002,F003,F004,F005,F006,F007,F008,F009,F010"
t F03 "View all facilities: all four fields shown" $S '1\n0\n' "  F007 | Room 101 | Business Building | Classroom" line
t F04 "Two facilities with the same name are both kept (no overwrite)" $S '1\n0\n' "  F005 | Room 101 | Engineering Building | Classroom" line

# ---- ID search (custom hash table) ----
t H01 "ID search: valid ID found" $S '2\nF004\n0\n' "Found: F004 | Computer Lab A | Science Building | Computer Lab"
t H02 "ID search: lowercase f004 gives the same result" $S '2\nf004\n0\n' "Found: F004 | Computer Lab A | Science Building | Computer Lab"
t H03 "ID search: invalid format 004" $S '2\n004\n0\n' "Invalid format: an ID is F followed by exactly three digits."
t H04 "ID search: valid but not found shows normalized ID" $S '2\nF999\n0\n' "Not found: no facility with ID F999"
t H05 "ID search: lowercase not-found ID is shown in uppercase" $S '2\nf999\n0\n' "Not found: no facility with ID F999"
t H06 "ID search: blank ID rejected" $S '2\n\n0\n' "Error: the ID cannot be blank."
t H07 "ID search: outer whitespace trimmed" $S '2\n   f004   \n0\n' "Found: F004 | Computer Lab A | Science Building | Computer Lab"
t H08 "ID search: too many digits (F0010) is invalid format" $S '2\nF0010\n0\n' "Invalid format"
t H09 "ID search: letter in digits (F0A1) is invalid format" $S '2\nF0A1\n0\n' "Invalid format"
t H10 "ID search: found facility is the LAST one in a chain (F010)" $S '2\nF010\n0\n' "Found: F010 | Research Help Desk | Library | Library"

# ---- Collision demonstration (testdata/collision) ----
t H11 "Collision data: F010 reported as colliding in bucket 0" testdata/collision '0\n' "NOTE: hash collision: F010 went to bucket 0"
t H12 "Collision data: F034 also collides in bucket 0" testdata/collision '0\n' "NOTE: hash collision: F034 went to bucket 0"
t H13 "Collision diagnostic: capacity 11, entries 3, collisions 2" testdata/collision '0\n' "facilities.txt: 3 accepted, 1 rejected (hash table capacity 11,entries 3,collisions 2)"
t H14 "Duplicate key f009 rejected; entries and collisions unchanged" testdata/collision '0\n' "WARNING: facilities.txt line 6: duplicate facility ID F009 (first record kept)"
t H15 "Colliding key F034 is still found through the chain" testdata/collision '2\nF034\n0\n' "Found: F034 | Weight Room | Gym | Recreation"
t H16 "Duplicate attempt did not overwrite F009" testdata/collision '2\nf009\n0\n' "Found: F009 | Room 205 | Science Building | Classroom"

# ---- No fixed limit: 1000 facilities generated on the fly (HASH-5, NFR-5) ----
BIGDIR=$(mktemp -d)
cp $S/buildings.txt $S/connections.txt $S/departments.txt "$BIGDIR/"
for i in $(seq 0 999); do printf 'F%03d|Facility %d|Library|Cat %d\n' $i $i $((i % 7)); done > "$BIGDIR/facilities.txt"
t H17 "1000 facilities load with no limit (chaining)" "$BIGDIR" '0\n' "facilities.txt: 1000 accepted, 0 rejected (hash table capacity 11,entries 1000,"
t H18 "Lookup still works in a long chain (F777)" "$BIGDIR" '2\nF777\n0\n' "Found: F777 | Facility 777 | Library | Cat 0"
rm -rf "$BIGDIR"

# ---- Menu and input handling (shared numbering: 0 = Exit) ----
t U01 "Blank menu input: error, then recovers" $S '\n0\n' "Invalid input: please enter a number"
t U02 "Letters at the menu: error, then recovers" $S 'abc\n0\n' "Invalid input: 'abc' is not a number."
t U03 "Out-of-range number: error, then recovers" $S '99\n0\n' "Invalid input: 99 is not a menu option."
t U04 "Negative number: error, then recovers" $S '-5\n0\n' "is not a number"
t U05 "Mixed text and digits (1abc): error, then recovers" $S '1abc\n0\n' "Invalid input: '1abc' is not a number."
t U06 "Very long number: error, no crash" $S '99999999999999999999\n0\n' "is not a valid menu number"
t U07 "After bad input the menu still reaches Exit" $S 'abc\n\n99\n0\n' "Goodbye!"
t U08 "End of input without Exit: leaves cleanly (no infinite loop)" $S '' "End of input. Goodbye!"
t U09 "Repeated operations after an error: search fails then succeeds" $S '2\nbad\n2\nF004\n0\n' "Found: F004 | Computer Lab A | Science Building | Computer Lab"
t U10 "Option 0 exits cleanly" $S '0\n' "Goodbye!"
t U11 "Menu whitespace around number is trimmed" $S '  0  \n' "Goodbye!"
