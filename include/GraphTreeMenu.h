/*
 * File:    GraphTreeMenu.h
 * Purpose: Declares the menu handlers for BFS, shortest path and department operations.
 * Author:  Member B (Anshika Alok Pandey)
 */
#ifndef GRAPHTREEMENU_H
#define GRAPHTREEMENU_H
class CampusGraph;
class DepartmentTree;
void findReachableBuildings(const CampusGraph& graph);   // menu option 5
void addDepartment(DepartmentTree& tree);                // menu option 6
void searchDepartment(const DepartmentTree& tree);       // menu option 7
void findShortestPath(const CampusGraph& graph);         // Final menu option 8

#endif
