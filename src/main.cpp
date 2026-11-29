/*
 * File:    main.cpp
 * Purpose: Program entry point: loads the four data files, then runs the repeating menu.
 * Author:  Member A (Soham Mangesh Kale) with Member B (menu wiring for graph and tree options)
 */
//soham finished till Void SearchDacility as discussed
// Needs commit
//Needs Review


#include <iostream>
#include <string>
#include <vector>
#include "CampusGraph.h"
#include "DepartmentTree.h"
#include "Facility.h"
#include "FileUtils.h"
#include "HashTable.h"
#include "FacilityMenu.h"
#include "GraphTreeMenu.h"

// All data the menu works with,

struct CampusData {
    CampusGraph graph;
    std::vector<Facility> facilities;   // accepted facilities in file order
    HashTable idTable;                  // custom hash table for ID lookup
    DepartmentTree departments;
};


// input helpers 

// Read one full line, Returns false when input has ended so loops cannot run forever
bool readLine(std::string& line) {
    return static_cast<bool>(std::getline(std::cin, line));
}

// Show a prompt and read a trimmed lineReturns false at end of input.
bool prompt(const std::string& message, std::string& answer) {
    std::cout << message;
    if (!readLine(answer)) {
        return false;
    }
    answer = trim(answer);
    return true;
}

// Read a menu choice. Returns -1 for invalid inputafter printing an error, and -2 at end of input. Reading whole lines means bad input never leaves the stream in a failed state

#ifdef MILESTONE1
const int MENU_MAX = 10;   // Milestone 1 menu: options 1-10 (10 = Exit)
#else
const int MENU_MAX = 18;   // Final menu: options 1-18 (18 = Exit)
#endif

int readMenuChoice() {
    std::string text;

    if (!prompt("Enter your choice: ", text)) {
        return -2;
    }

    if (text.empty()) {
        std::cout << "Invalid input: please enter a number from 1 to " << MENU_MAX << " (or 0 to exit).\n";
        return -1;
    }

    if (text.size() > 6) {
        std::cout << "Invalid input: '" << text << "' is not a valid menu number.\n";
        return -1;
    }

    for (size_t i = 0; i < text.size(); i++) {
        if (text[i] < '0' || text[i] > '9') {
            std::cout << "Invalid input: '" << text << "' is not a number. Enter 1 to " << MENU_MAX << ".\n";
            return -1;
        }

    }

    return std::stoi(text);

}


#ifdef MILESTONE1
void printMenu() {
    std::cout << "\n===== Smart Campus Navigation - Milestone 1 =====\n"<< " 1. View all facilities\n"<< " 2. Search facility by ID\n"<< " 3. View campus graph\n"<< " 4. Display graph counts and degrees\n"<< " 5. Find reachable buildings (BFS)\n"<< " 6. Add department\n"<< " 7. Search department\n"<< " 8. Display department hierarchy\n"<< " 9. Run preorder traversal\n" << "10. Exit\n";
}
#else
void printMenu() {
    std::cout << "\n===== Smart Campus Navigation - Final =====\n"
              << " 1. View all facilities\n"
              << " 2. Search facility by ID\n"
              << " 3. Search facility by name\n"
              << " 4. Search facility by category\n"
              << " 5. View campus graph\n"
              << " 6. Display graph counts and degrees\n"
              << " 7. Find reachable buildings (BFS)\n"
              << " 8. Find shortest path (BFS)\n"
              << " 9. Add department\n"
              << "10. Search department\n"
              << "11. Display department hierarchy\n"
              << "12. Preorder traversal\n"
              << "13. Postorder traversal\n"
              << "14. Level-order traversal\n"
              << "15. Department statistics\n"
              << "16. Facility category report\n"
              << "17. Graph connectivity report\n"
              << "18. Exit\n";
}
#endif

// menu actions ->

// Option 1: list facilities in file order with a total

void viewAllFacilities(const CampusData& data) {

    if (data.facilities.empty()) {
        std::cout << "No facilities are loaded.\n";
        return;
    }

    std::cout << "Facilities (ID | Name | Building | Category):\n";

    for (size_t i = 0; i < data.facilities.size(); i++) {
        std::cout << "  " << data.facilities[i].toDisplayString() << "\n";
    }

    std::cout << "Total facilities: " << data.facilities.size() << "\n";
}

// Option 2: ID search through the hash table (three outcomes).

void searchFacilityById(const CampusData& data) {
    std::string input;

    if (!prompt("Enter facility ID (example F001): ", input)) 
    return;

    if (input.empty()) {
        std::cout << "Error: the ID cannot be blank. An ID is F followed by exactly three digits.\n";
        return;
    }

    std::string id = toUpperCase(input); 

    if (!Facility::isValidId(id)) {
        std::cout << "Invalid format: an ID is F followed by exactly three digits.\n";
        return;
    }

    const Facility* found = data.idTable.find(id);

    if (found == nullptr) {
        std::cout << "Not found: no facility with ID " << id << "\n";
    } else {
        std::cout << "Found: " << found->toDisplayString() << "\n";
    }
    
}


// Milestone 1 menu numbers are translated to the Final numbers so one switch handles both builds.
// (0 = exit in both menus.)
#ifdef MILESTONE1
int toAction(int choice) {
    static const int map[11] = {0, 1, 2, 5, 6, 7, 9, 10, 11, 12, 0};
    return (choice >= 0 && choice <= 10) ? map[choice] : -1;
}
#else
int toAction(int choice) {
    if (choice == 18) return 0;
    return (choice >= 0 && choice <= 17) ? choice : -1;
}
#endif

// Program entry: optional argument = data directory (default "data").
int main(int argc, char* argv[]) {
    std::string dataDir = "data";
    if (argc > 1) {
        dataDir = argv[1];
    }

    CampusData data;

    // Required load order (LOAD-1): buildings, connections, facilities, departments.
    loadBuildings(dataDir, data.graph);
    loadConnections(dataDir, data.graph);
    loadFacilities(dataDir, data.graph, data.facilities, data.idTable);
    loadDepartments(dataDir, data.departments);

    while (true) {
        printMenu();
        int choice = readMenuChoice();

        if (choice == -2) {          // end of input: leave cleanly instead of looping forever
            std::cout << "\nEnd of input. Goodbye!\n";
            break;
        }
        if (choice == -1) {          // error already printed
            continue;
        }

        int action = toAction(choice);

        if (action == -1) {
            std::cout << "Invalid input: " << choice << " is not a menu option. Enter 1 to " << MENU_MAX << ".\n";
            continue;
        }

        if (action == 0) {
            std::cout << "Goodbye!\n";
            break;
        }

        switch (action) {
            case 1:  viewAllFacilities(data); break;
            case 2:  searchFacilityById(data); break;
            case 3:  searchFacilityByName(data.facilities); break;
            case 4:  searchFacilityByCategory(data.facilities); break;
            case 5:  data.graph.printGraph(); break;
            case 6:  data.graph.printCountsAndDegrees(); break;
            case 7:  findReachableBuildings(data.graph); break;
            case 8:  findShortestPath(data.graph); break;
            case 9:  addDepartment(data.departments); break;
            case 10: searchDepartment(data.departments); break;
            case 11: data.departments.printHierarchy(); break;
            case 12: data.departments.printPreorder(); break;
            case 13: data.departments.printPostorder(); break;
            case 14: data.departments.printLevelOrder(); break;
            case 15: data.departments.printStatistics(); break;
            case 16: printCategoryReport(data.facilities); break;
            case 17: data.graph.printConnectivityReport(); break;
        }
    }

    return 0;
}
