/*
 * File:    FacilityMenu.cpp
 * Purpose: Implements facility name search, category search and the category report.
 *          These use a simple scan of the accepted facilities (allowed for name/category);
 *          ID lookup is NOT done here - it uses the custom HashTable.
 * Author:  Member A (Soham Mangesh Kale)
 */
#include "FacilityMenu.h"
#include "FileUtils.h"
#include <iomanip>
#include <iostream>
#include <string>

// Shared by options 3 and 4: list every facility whose chosen field equals 'wanted' (ignoring case),
// in file order, then print the match count. byName selects the name field, otherwise the category.
static void listMatches(const std::vector<Facility>& facilities, const std::string& wanted, bool byName) {
    int matches = 0;

    for (size_t i = 0; i < facilities.size(); i++) {
        const std::string& field = byName ? facilities[i].getName() : facilities[i].getCategory();

        if (equalsIgnoreCase(field, wanted)) {
            if (matches == 0) {
                std::cout << "Matching facilities (ID | Name | Building | Category):\n";
            }
            std::cout << "  " << facilities[i].toDisplayString() << "\n";
            matches++;
        }
    }

    if (matches == 0) {
        std::cout << "No facility " << (byName ? "named" : "in category") << " '" << wanted << "' was found.\n";
    }
    std::cout << "Matches: " << matches << "\n";
}

// Option 3: complete-name search (case-insensitive, outer whitespace trimmed by promptLine).
void searchFacilityByName(const std::vector<Facility>& facilities) {
    std::string name;

    if (!promptLine("Enter complete facility name: ", name)) return;
    if (name.empty()) {
        std::cout << "Error: facility name cannot be blank.\n";
        return;
    }

    listMatches(facilities, name, true);
}

// Option 4: complete-category search (case-insensitive, outer whitespace trimmed).
void searchFacilityByCategory(const std::vector<Facility>& facilities) {
    std::string category;

    if (!promptLine("Enter complete category: ", category)) return;
    if (category.empty()) {
        std::cout << "Error: category cannot be blank.\n";
        return;
    }

    listMatches(facilities, category, false);
}

// Option 16: count and percentage per distinct category (grouped ignoring case, first spelling kept,
// categories listed in order of first appearance). Never divides by zero.
void printCategoryReport(const std::vector<Facility>& facilities) {

    if (facilities.empty()) {
        std::cout << "No facilities are available for a category report.\n";
        std::cout << "Total facilities: 0\n";
        return;
    }

    std::vector<std::string> categories;   // first accepted spelling of each category
    std::vector<int> counts;

    for (size_t i = 0; i < facilities.size(); i++) {
        bool found = false;

        for (size_t j = 0; j < categories.size(); j++) {
            if (equalsIgnoreCase(categories[j], facilities[i].getCategory())) {
                counts[j]++;
                found = true;
                break;
            }
        }

        if (!found) {
            categories.push_back(facilities[i].getCategory());
            counts.push_back(1);
        }
    }

    size_t width = std::string("Category").size();
    for (size_t j = 0; j < categories.size(); j++) {
        if (categories[j].size() > width) width = categories[j].size();
    }

    double total = static_cast<double>(facilities.size());

    std::cout << "Facility category report:\n";
    std::cout << "  " << std::left << std::setw(static_cast<int>(width)) << "Category"
              << "  " << std::right << std::setw(5) << "Count" << "  " << std::setw(10) << "Percentage" << "\n";

    std::cout << std::fixed << std::setprecision(1);
    for (size_t j = 0; j < categories.size(); j++) {
        std::cout << "  " << std::left << std::setw(static_cast<int>(width)) << categories[j]
                  << "  " << std::right << std::setw(5) << counts[j]
                  << "  " << std::setw(9) << (100.0 * counts[j] / total) << "%\n";
    }

    std::cout << "  " << std::left << std::setw(static_cast<int>(width)) << "Total"
              << "  " << std::right << std::setw(5) << facilities.size()
              << "  " << std::setw(9) << 100.0 << "%\n";

    // Restore default stream formatting for the rest of the program.
    std::cout << std::defaultfloat << std::left << std::setprecision(6);
}
