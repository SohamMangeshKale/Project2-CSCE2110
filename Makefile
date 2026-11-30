# Build file for Project 2 (Smart Campus Navigation and Facility Analytics System)
# make          -> builds ./campus      (Final menu, 18 options)
# make m1       -> builds ./campus_m1   (Milestone 1 menu, 10 options)
# make clean    -> removes executables and object files
CXX      = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -pedantic -Iinclude
SRC      = $(wildcard src/*.cpp)

campus: $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o campus

m1: $(SRC)
	$(CXX) $(CXXFLAGS) -DMILESTONE1 $(SRC) -o campus_m1

clean:
	rm -f campus campus_m1 *.o src/*.o

.PHONY: m1 clean
