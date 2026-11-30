# File:    tests/member_b_final_tests.sh
# Purpose: Final-only tests for shortest path, postorder, level-order, department statistics,
#          the connectivity report, and Final-menu regression checks of the Milestone 1 graph/tree features.
#          Uses the FINAL menu numbering (7 BFS, 8 path, 9 add dept, 10 search dept, 11 hierarchy,
#          12 preorder, 13 postorder, 14 level-order, 15 stats, 17 connectivity, 0 Exit).
# Author:  Member B (Anshika Alok Pandey)
# Covers: BFS-4, BFS-5, TREE-7, TREE-8, RPT-2, UI-3, plus M1 regression on the Final menu

# ---- Final menu shape ----
t V01 "Final menu lists option 17 Graph connectivity report" $S '0\n' "17. Graph connectivity report"
t V02 "Final menu lists option 18 Exit" $S '0\n' "18. Exit"
t V03 "Option 18 exits cleanly" $S '18\n' "Goodbye!"
t V04 "Number 19 is out of range for the Final menu" $S '19\n0\n' "Invalid input: 19 is not a menu option."

# ---- Shortest path (option 8) ----
s P01 "Path Library -> Engineering Building (path, one building per line)" $S '8\nLibrary\nEngineering Building\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Library,Student Union,Science Building,Engineering Building"
t P02 "Path Library -> Engineering Building: 3 connections" $S '8\nLibrary\nEngineering Building\n0\n' "Number of connections: 3" line
s P03 "Tie-break: Library -> Gym goes through Student Union (first neighbor)" $S '8\nLibrary\nGym\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Library,Student Union,Gym"
t P04 "Tie-break path: 2 connections" $S '8\nLibrary\nGym\n0\n' "Number of connections: 2" line
s P05 "Same start and destination: just that building" $S '8\nLibrary\nLibrary\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Library"
t P06 "Same start and destination: 0 connections" $S '8\nLibrary\nLibrary\n0\n' "Number of connections: 0" line
t P07 "Unknown start identified" $S '8\nAtlantis\nGym\n0\n' "Error: unknown starting building 'Atlantis'."
t P08 "Unknown destination identified" $S '8\nLibrary\nAtlantis\n0\n' "Error: unknown destination building 'Atlantis'."
t P09 "Both unknown: start reported" $S '8\nNowhere\nAtlantis\n0\n' "Error: unknown starting building 'Nowhere'."
t P10 "Both unknown: destination reported too" $S '8\nNowhere\nAtlantis\n0\n' "Error: unknown destination building 'Atlantis'."
t P11 "No route (Library -> isolated Observatory): no-path message" $S '8\nLibrary\nObservatory\n0\n' "No path exists between 'Library' and 'Observatory'."
t P12 "No route from isolated start" $S '8\nObservatory\nGym\n0\n' "No path exists between 'Observatory' and 'Gym'."
s P13 "Reverse direction Engineering Building -> Library" $S '8\nEngineering Building\nLibrary\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Engineering Building,Science Building,Student Union,Library"
s P14 "Path names are case-insensitive and trimmed; display uses buildings.txt spelling" $S '8\n  library \n GYM\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Library,Student Union,Gym"
t P15 "Blank start rejected" $S '8\n\n0\n' "Error: building name cannot be blank."
t P16 "Blank destination rejected" $S '8\nLibrary\n\n0\n' "Error: building name cannot be blank."
s P17 "Repeat after an error: unknown start, then a valid path" $S '8\nAtlantis\nGym\n8\nLibrary\nGym\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "Library,Student Union,Gym"
s P18 "Own tie file: North Hall -> South Hall goes via East Hall (East is first neighbor)" testdata/ties '8\nNorth Hall\nSouth Hall\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "North Hall,East Hall,South Hall"
s P19 "Own tie file, neighbor order reversed: same graph now goes via West Hall" testdata/ties_reversed '8\nNorth Hall\nSouth Hall\n0\n' '^  [A-Za-z ]+$' 's/^ +//' "North Hall,West Hall,South Hall"
t P20 "Own tie file: still 2 connections either way" testdata/ties_reversed '8\nNorth Hall\nSouth Hall\n0\n' "Number of connections: 2" line
t P21 "Path across components (North Hall -> Shed): no path" testdata/ties '8\nNorth Hall\nShed\n0\n' "No path exists between 'North Hall' and 'Shed'."
t P22 "Shortest path on an empty graph: unknown buildings, no crash" testdata/emptyfiles '8\nA\nB\n0\n' "Error: unknown starting building 'A'."

# ---- Postorder (option 13) and level-order (option 14) ----
t Q01 "Postorder on the sample tree" $S '13\n0\n' "Postorder traversal: Computer Science -> Electrical Engineering -> College of Engineering -> Mathematics -> Physics -> College of Science -> University" line
t Q02 "Level-order on the sample tree" $S '14\n0\n' "Level-order traversal: University -> College of Engineering -> College of Science -> Computer Science -> Electrical Engineering -> Mathematics -> Physics" line
t Q03 "Preorder on the sample tree (Final menu option 12)" $S '12\n0\n' "Preorder traversal: University -> College of Engineering -> Computer Science -> Electrical Engineering -> College of Science -> Mathematics -> Physics" line
t Q04 "Empty tree: postorder shows empty message" testdata/emptytree '13\n0\n' "The department tree is empty." line
t Q05 "Empty tree: level-order shows empty message" testdata/emptytree '14\n0\n' "The department tree is empty." line
t Q06 "Root-only tree: postorder" testdata/rootonly '13\n0\n' "Postorder traversal: University" line
t Q07 "Root-only tree: level-order" testdata/rootonly '14\n0\n' "Level-order traversal: University" line
t Q08 "Own tree (root with 3 children, depth 3): preorder" testdata/ties '12\n0\n' "Preorder traversal: Root -> A -> A1 -> A1a -> A2 -> B -> B1 -> C" line
t Q09 "Own tree: postorder (children before parent, siblings in insertion order)" testdata/ties '13\n0\n' "Postorder traversal: A1a -> A1 -> A2 -> A -> B1 -> B -> C -> Root" line
t Q10 "Own tree: level-order (queue, level by level)" testdata/ties '14\n0\n' "Level-order traversal: Root -> A -> B -> C -> A1 -> A2 -> B1 -> A1a" line
t Q11 "Added department appears in postorder" $S '9\nChemistry\nCollege of Science\n13\n0\n' "Mathematics -> Physics -> Chemistry -> College of Science -> University"
t Q12 "Added department appears in level-order (last level)" $S '9\nChemistry\nCollege of Science\n14\n0\n' "Mathematics -> Physics -> Chemistry"

# ---- Department statistics (option 15) ----
t D01 "Stats, sample tree: total departments" $S '15\n0\n' "Total departments: 7" line
t D02 "Stats, sample tree: leaves" $S '15\n0\n' "Leaf departments: 4" line
t D03 "Stats, sample tree: height" $S '15\n0\n' "Tree height: 2" line
t D04 "Stats, empty tree: message" testdata/emptytree '15\n0\n' "No departments are loaded." line
t D05 "Stats, empty tree: total 0" testdata/emptytree '15\n0\n' "Total departments: 0" line
t D06 "Stats, empty tree: leaves 0" testdata/emptytree '15\n0\n' "Leaf departments: 0" line
t D07 "Stats, empty tree: height N/A" testdata/emptytree '15\n0\n' "Tree height: N/A" line
t D08 "Stats, root-only tree: 1 department" testdata/rootonly '15\n0\n' "Total departments: 1" line
t D09 "Stats, root-only tree: 1 leaf" testdata/rootonly '15\n0\n' "Leaf departments: 1" line
t D10 "Stats, root-only tree: height 0" testdata/rootonly '15\n0\n' "Tree height: 0" line
t D11 "Stats after adding a leaf to a leaf: height grows (Quantum under Physics -> 3)" $S '9\nQuantum\nPhysics\n15\n0\n' "Tree height: 3" line
t D12 "Stats after menu additions: totals recomputed (Chemistry added -> 8)" $S '9\nChemistry\nCollege of Science\n15\n0\n' "Total departments: 8" line
t D13 "Stats, own tree: leaves (A1a, A2, B1, C = 4)" testdata/ties '15\n0\n' "Leaf departments: 4" line
t D14 "Stats, own tree: height 3" testdata/ties '15\n0\n' "Tree height: 3" line
t D15 "Empty tree, add root from menu, then stats: 1 / 1 / 0" testdata/emptytree '9\nUniversity\n15\n0\n' "Tree height: 0" line
t D16 "Duplicate department names differing by case rejected while loading (deptdup)" testdata/deptdup '0\n' "WARNING: departments.txt line 4: duplicate department name (ignoring case)"
t D17 "deptdup summary: 3 accepted, 2 rejected" testdata/deptdup '0\n' "departments.txt: 3 accepted, 2 rejected"
t D18 "deptdup: parent matched ignoring case, shown with stored spelling" testdata/deptdup '10\nPhysics\n0\n' "Parent: College of Science"

# ---- Connectivity report (option 17) ----
t Z01 "Sample: total buildings" $S '17\n0\n' "Total buildings: 7" line
t Z02 "Sample: total connections" $S '17\n0\n' "Total connections: 6" line
t Z03 "Sample: highest degree" $S '17\n0\n' "Highest degree (3): Student Union" line
t Z04 "Sample: isolated buildings" $S '17\n0\n' "Isolated buildings: Observatory" line
t Z05 "Sample: connected components" $S '17\n0\n' "Connected components: 2" line
t Z06 "Tie for highest degree lists EVERY tied building" testdata/ties '17\n0\n' "Highest degree (2): North Hall, East Hall, West Hall, South Hall" line
t Z07 "Own tie file: isolated building" testdata/ties '17\n0\n' "Isolated buildings: Annex" line
t Z08 "Own tie file: three components (square, Annex, Shed|Garage)" testdata/ties '17\n0\n' "Connected components: 3" line
t Z09 "No isolated buildings prints None" testdata/crlf '17\n0\n' "Isolated buildings: None" line
t Z10 "Two-building graph: tie of 2 and one component" testdata/crlf '17\n0\n' "Highest degree (1): Library, Gym" line
t Z11 "Errors set (rejected edges not counted): 4-way tie" $E '17\n0\n' "Highest degree (1): Library, Student Union, Science Building, Gym" line
t Z12 "Errors set: 3 components (two pairs + isolated Observatory)" $E '17\n0\n' "Connected components: 3" line
t Z13 "Empty graph: clear message" testdata/emptyfiles '17\n0\n' "No buildings are loaded." line
t Z14 "Empty graph: total buildings 0" testdata/emptyfiles '17\n0\n' "Total buildings: 0" line
t Z15 "Empty graph: total connections 0" testdata/emptyfiles '17\n0\n' "Total connections: 0" line
t Z16 "Own tie file: graph display shows neighbors in insertion order" testdata/ties '5\n0\n' "  North Hall: East Hall, West Hall" line
t Z17 "Own tie file reversed: neighbor order follows connection order" testdata/ties_reversed '5\n0\n' "  North Hall: West Hall, East Hall" line

# ---- Milestone 1 graph/tree features re-tested on the FINAL menu numbering ----
t M01 "Final menu 5: isolated building shows (no connections)" $S '5\n0\n' "  Observatory: (no connections)" line
t M02 "Final menu 5: neighbors in insertion order" $S '5\n0\n' "  Student Union: Library, Science Building, Gym" line
t M03 "Final menu 6: total connections counted once" $S '6\n0\n' "Total connections: 6" line
s M04 "Final menu 6: degree of every building" $S '6\n0\n' '^  [A-Za-z ]+: [0-9]+$' 's/^ +//' "Library: 2,Student Union: 3,Science Building: 2,Engineering Building: 1,Business Building: 2,Gym: 2,Observatory: 0"
s M05 "Final menu 7: BFS order and distances from Library" $S '7\nLibrary\n0\n' 'distance' 's/^ +//' "Library (distance 0),Student Union (distance 1),Business Building (distance 1),Science Building (distance 2),Gym (distance 2),Engineering Building (distance 3)"
t M06 "Final menu 7: BFS reachable count (Library)" $S '7\nLibrary\n0\n' "Reachable: 6 of 7 buildings" line
t M07 "Final menu 7: BFS from isolated Observatory" $S '7\nObservatory\n0\n' "Reachable: 1 of 7 buildings" line
t M08 "Final menu 7: BFS unknown start" $S '7\nAtlantis\n0\n' "Error: unknown building 'Atlantis'."
t M09 "Final menu 7: BFS on the multi-component Own tie file (North Hall reaches 4 of 7)" testdata/ties '7\nNorth Hall\n0\n' "Reachable: 4 of 7 buildings" line
t M10 "Final menu 7: BFS blank start rejected" $S '7\n\n0\n' "Error: building name cannot be blank."
t M11 "Final menu 9: empty tree, first department becomes root" testdata/emptytree '9\nUniversity\n0\n' "Added 'University' as the root department."
t M12 "Final menu 9: no parent prompt for the root" testdata/emptytree '9\nUniversity\n0\n' "Enter parent department name" absent
t M13 "Final menu 9: unknown parent, tree unchanged" $S '9\nBiology\nNoSuchParent\n11\n0\n' "Error: unknown parent department 'NoSuchParent'. Tree unchanged."
t M14 "Final menu 9: duplicate (case differs) rejected" $S '9\nphysics\n0\n' "Error: department 'physics' already exists"
t M15 "Final menu 10: search root shows Parent None" $S '10\nUniversity\n0\n' "Parent: None" line
t M16 "Final menu 10: search shows depth" $S '10\nComputer Science\n0\n' "Depth: 2" line
t M17 "Final menu 10: search missing department" $S '10\nBiology\n0\n' "Not found: no department named 'Biology'."
t M18 "Final menu 11: depth 2 is indented 8 spaces" $S '11\n0\n' "        Computer Science" line
t M19 "Final menu 11: empty tree message" testdata/emptytree '11\n0\n' "The department tree is empty." line
t M20 "Final menu 12: preorder on empty tree" testdata/emptytree '12\n0\n' "The department tree is empty." line
t M21 "Final menu 9 then 11: new child shown under its parent" $S '9\nSchool of Fine Arts\nUniversity\n11\n0\n' "    School of Fine Arts" line
