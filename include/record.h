#ifndef RECORD_H
#define RECORD_H

#include <string>

struct Record {
    int id;
    std::string name;
    std::string country;
    std::string role;        // Batter, Bowler, All-rounder, WK-Batter
    std::string battingHand; // Right or Left
    int odiMatches;
    int odiRuns;
    double odiBatAvg;
    int odiWickets;
};

#endif
