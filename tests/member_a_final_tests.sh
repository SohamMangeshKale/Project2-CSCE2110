# File:    tests/member_a_final_tests.sh
# Purpose: Final-only tests for facility name search, category search and the category report.
#          Uses the FINAL menu numbering (3 = name, 4 = category, 16 = category report, 0 = Exit).
# Author:  Member A (Soham Mangesh Kale)
# Covers: FAC-4, FAC-5, RPT-1, UI-3

# ---- Name search (option 3) ----
t N01 "Name search 'Room 101': first match" $S '3\nRoom 101\n0\n' "  F005 | Room 101 | Engineering Building | Classroom" line
t N02 "Name search 'Room 101': second match (same name, different facility)" $S '3\nRoom 101\n0\n' "  F007 | Room 101 | Business Building | Classroom" line
t N03 "Name search 'Room 101': match count 2" $S '3\nRoom 101\n0\n' "Matches: 2" line
s N04 "Name search: matches shown in file order" $S '3\nRoom 101\n0\n' '^  F[0-9]{3} ' 's/^  (F[0-9]{3}).*/\1/' "F005,F007"
t N05 "Name search ignores capitalization (room 101)" $S '3\nroom 101\n0\n' "Matches: 2" line
t N06 "Name search ignores capitalization (ROOM 101)" $S '3\nROOM 101\n0\n' "Matches: 2" line
t N07 "Name search ignores outer whitespace" $S '3\n   Room 101   \n0\n' "Matches: 2" line
t N08 "Name search: single match (Fitness Center)" $S '3\nFitness Center\n0\n' "Matches: 1" line
t N09 "Name search: no match shows a message" $S '3\nNothing Here\n0\n' "No facility named 'Nothing Here' was found."
t N10 "Name search: no match shows count zero" $S '3\nNothing Here\n0\n' "Matches: 0" line
t N11 "Name search is COMPLETE-name only (partial 'Room' matches nothing)" $S '3\nRoom\n0\n' "Matches: 0" line
t N12 "Internal spaces matter ('Room  101' with two spaces does not match)" $S '3\nRoom  101\n0\n' "Matches: 0" line
t N13 "Name search: blank name rejected" $S '3\n\n0\n' "Error: facility name cannot be blank."
t N14 "Name search: empty facility list does not crash" testdata/emptyfiles '3\nRoom 101\n0\n' "Matches: 0" line
t N15 "Name search: same name in catcase data (Quiet Room, F006 and F007)" testdata/catcase '3\nquiet room\n0\n' "Matches: 2" line
t N16 "Name search: works again after an error (blank, then valid)" $S '3\n\n3\nGym\n3\nRoom 205\n0\n' "  F009 | Room 205 | Science Building | Classroom" line

# ---- Category search (option 4) ----
t C01 "Category search 'Computer Lab': count" $S '4\nComputer Lab\n0\n' "Matches: 2" line
s C02 "Category search: matches in file order" $S '4\nComputer Lab\n0\n' '^  F[0-9]{3} ' 's/^  (F[0-9]{3}).*/\1/' "F004,F006"
t C03 "Category search ignores capitalization (computer lab)" $S '4\ncomputer lab\n0\n' "Matches: 2" line
t C04 "Category search ignores outer whitespace" $S '4\n   Classroom   \n0\n' "Matches: 3" line
t C05 "Category search: no match shows message" $S '4\nSwimming\n0\n' "No facility in category 'Swimming' was found."
t C06 "Category search: no match shows count zero" $S '4\nSwimming\n0\n' "Matches: 0" line
t C07 "Category search: partial category ('Computer') matches nothing" $S '4\nComputer\n0\n' "Matches: 0" line
t C08 "Category search: blank category rejected" $S '4\n\n0\n' "Error: category cannot be blank."
t C09 "Category capitalization differences grouped (catcase: 'computer LAB' -> 3 matches)" testdata/catcase '4\ncomputer LAB\n0\n' "Matches: 3" line
s C10 "Category search shows the first accepted spelling for every match" testdata/catcase '4\ncomputer lab\n0\n' '^  F[0-9]{3} ' 's/^.*\| //' "Computer Lab,Computer Lab,Computer Lab"

# ---- Category report (option 16) ----
s R01 "Category report on sample data: every row (count and one-decimal percentage)" $S '16\n0\n' '%$' 's/ +/ /g; s/^ //' "Library 2 20.0%,Tutoring Center 1 10.0%,Student Services Office 1 10.0%,Computer Lab 2 20.0%,Classroom 3 30.0%,Recreation 1 10.0%,Total 10 100.0%"
s R02 "Category report: capitalization differences grouped, first ACCEPTED spelling kept (rejected 'ROOMS' record ignored)" testdata/catcase '16\n0\n' '%$' 's/ +/ /g; s/^ //' "Computer Lab 3 50.0%,Help Desk 1 16.7%,rooms 2 33.3%,Total 6 100.0%"
t R03 "Category report with no facilities: states none are available" testdata/emptyfiles '16\n0\n' "No facilities are available for a category report."
t R04 "Category report with no facilities: total zero, no divide by zero" testdata/emptyfiles '16\n0\n' "Total facilities: 0" line
t R05 "Category report with a missing facilities file does not crash" testdata/missingfacilities '16\n0\n' "Total facilities: 0" line
s R06 "Category report: thirds round to one decimal (33.3%)" testdata/collision '16\n0\n' '%$' 's/ +/ /g; s/^ //' "Classroom 1 33.3%,Library 1 33.3%,Recreation 1 33.3%,Total 3 100.0%"
s R07 "Category report on the errors set: lowercase classroom (first accepted spelling) x2 = 50.0%" $E '16\n0\n' '^  classroom' 's/ +/ /g; s/^ //' "classroom 2 50.0%"
