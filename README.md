# SMART CAMPUS NAVIGATION AND FACILITY ANALYTICS SYSTEM
## Project 2 – CSCE 2110 | Milestone 1

## 1. PROJECT DESCRIPTION

The Smart Campus Navigation and Facility Analytics System is a C++ application designed to manage campus facility information, represent campus building connections, and organize academic departments.

The project uses three major data structures:

- **Custom Hash Table:** Stores and searches campus facilities using facility IDs.
- **Undirected Graph:** Represents campus buildings and the walkway connections between them.
- **General Tree:** Represents the academic department hierarchy.

The application loads information from text files, validates records, reports accepted and rejected entries, and provides an interactive menu for accessing its features.

## 2. IMPLEMENTED FEATURES

### Facility Management
- Load facility records from text files.
- Display all facilities.
- Search facilities by ID.
- Search facilities by name.
- Search facilities by category.
- Detect and report hash table collisions.
- Generate facility category reports.

### Campus Graph and Navigation
- Load campus buildings and connections.
- Represent connections using an undirected graph.
- Display the campus graph.
- Display graph counts and building degrees.
- Find reachable buildings using Breadth-First Search (BFS).
- Find the shortest path between buildings using BFS.
- Generate a graph connectivity report.

### Department Hierarchy
- Load department records from text files.
- Add departments.
- Search for departments.
- Display the department hierarchy.
- Perform preorder traversal.
- Perform postorder traversal.
- Perform level-order traversal.
- Display department statistics.

### Input Validation and Error Handling
- Validate input records.
- Reject invalid and duplicate records.
- Report accepted and rejected records.
- Handle missing or invalid input files.
- Handle empty data structures.
- Handle invalid menu input.

## 3. PROJECT DIRECTORY STRUCTURE

```text
Project2-CSCE2110/
|
|-- data/
|   |-- buildings.txt
|   |-- connections.txt
|   |-- facilities.txt
|   |-- departments.txt
|
|-- include/
|   |-- Facility.h
|   |-- FileUtils.h
|   |-- HashTable.h
|   |-- CampusGraph.h
|   |-- DepartmentTree.h
|   |-- GraphTreeLoader.h
|   |-- GraphTreeMenu.h
|
|-- src/
|   |-- Facility.cpp
|   |-- FileUtils.cpp
|   |-- HashTable.cpp
|   |-- CampusGraph.cpp
|   |-- DepartmentTree.cpp
|   |-- GraphTreeLoader.cpp
|   |-- GraphTreeMenu.cpp
|   |-- FacilityMenu.cpp
|   |-- main.cpp
|
|-- testdata/
|   |-- collision/
|   |-- crlf/
|   |-- emptytree/
|   |-- errors/
|   |-- missingfacilities/
|   |-- rootonly/
|
|-- tests/
|   |-- member_a_tests.sh
|   |-- member_b_tests.sh
|   |-- run_tests.sh
|   |-- test_lib.sh
|
|-- Makefile
|-- README.txt
|-- CONTRIBUTIONS.txt
|-- design_document.txt
|-- test_results.txt
|-- .gitignore
```

## 4. BUILD INSTRUCTIONS

### Requirements
- A C++ compiler such as `g++`.
- GNU Make.
- C++11-compatible compiler support.

### Verified Build Command

From the project root directory, run:

```bash
make
```

The Makefile compiles the project using the following verified compiler command:

```bash
g++ -std=c++11 -Wall -Wextra -pedantic -Iinclude src/CampusGraph.cpp src/DepartmentTree.cpp src/Facility.cpp src/FacilityMenu.cpp src/FileUtils.cpp src/GraphTreeMenu.cpp src/HashTable.cpp src/main.cpp -o campus
```

If compilation is successful, an executable named `campus` is created.

### Run the Program

On Linux or GitHub Codespaces:

```bash
./campus
```

The program loads the input files and displays the interactive menu.

Select option `18` to exit the application.

## 5. INPUT DATA FORMAT

The application reads four primary input files from the `data/` directory.

**buildings.txt**

Contains one building name per line.

```text
BuildingName
```

**connections.txt**

Contains pairs of connected buildings separated by a pipe (`|`).

```text
BuildingA|BuildingB
```

**facilities.txt**

Contains facility information separated by pipes.

```text
FacilityID|FacilityName|BuildingName|Category
```

**departments.txt**

Contains department names and their parent department names separated by pipes.

```text
DepartmentName|ParentName
```

## 6. DATA LOADING

The application loads the four primary data files in the following order:

1. `buildings.txt`
2. `connections.txt`
3. `facilities.txt`
4. `departments.txt`

During loading, the program validates records and reports the number of accepted and rejected entries.

## 7. TESTING

The project includes automated tests for both members' implementations.

Test data is stored separately in the `testdata/` directory to cover different scenarios, including:

- Hash table collisions.
- Windows-style CRLF line endings.
- Missing input files.
- Invalid records.
- Empty department trees.
- Trees containing only a root node.

### Run Automated Tests

From the project root directory, execute:

```bash
bash tests/run_tests.sh
```

The test scripts execute the available test cases and report their results.

Testing outcomes are recorded in `test_results.txt`.

## 8. PLATFORM REQUIREMENT

The project is intended to compile and run on the UNT CSE CELL machines.

The implementation uses standard C++11 features and can also be built in compatible Linux environments, including GitHub Codespaces.

## 9. PROJECT CONTRIBUTORS

This project was completed by two team members.

Refer to `CONTRIBUTIONS.txt` for the division of responsibilities and individual contributions.

---

**Course:** CSCE 2110  
**Project:** Project 2 – Milestone 1  
**System:** Smart Campus Navigation and Facility Analytics System
