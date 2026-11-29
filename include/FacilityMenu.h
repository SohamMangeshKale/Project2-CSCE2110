/*
 * File:    FacilityMenu.h
 * Purpose: Declares the Final facility features: search by name, search by category, category report.
 * Author:  Member A (Soham Mangesh Kale)
 */
#ifndef FACILITYMENU_H
#define FACILITYMENU_H

#include <vector>
#include "Facility.h"

void searchFacilityByName(const std::vector<Facility>& facilities);      // Final menu option 3
void searchFacilityByCategory(const std::vector<Facility>& facilities);  // Final menu option 4
void printCategoryReport(const std::vector<Facility>& facilities);       // Final menu option 16

#endif
