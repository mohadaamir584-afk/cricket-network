# Cricket Player Network (CS250 Semester Project)

Domain A: teammates graph. Course: CS250 Data Structures and Algorithms, BSAI 2A. Instructor: Mr. Saud Kamran.

## Naming conventions
- Files: lowercase_with_underscores (record.h, graph.cpp)
- Types, structs, classes: PascalCase (Record, Graph)
- Functions and variables: camelCase (addEdge, playerId)
- Constants and macros: UPPER_SNAKE_CASE (MAX_PLAYERS)
- CSV headers: lowercase_with_underscores
- Commit messages: imperative and short ("Add record.h")

## File layout
| Path | Purpose |
|---|---|
| include/ | Header files (.h) |
| src/ | Implementation files (.cpp), main.cpp |
| data/players_sample.csv | 20-record sample for testing |
| data/players.csv | Full player list |
| data/edges.csv | Verified teammate edges |
| tests/ | Test inputs and expected outputs |
| docs/ | Report and viva notes |

## Edge definition
Vertices are players. An undirected edge connects players A and B if both
appeared in the playing XI of the same team in at least one international
match (Test, ODI or T20I). Each edge is stored once, with the team and a
verifying ESPNcricinfo scorecard URL. Squad membership alone does not count;
the player must have actually played.

## Roles
| Role | Owner | Responsibility |
|---|---|---|
| 1 | (name) | Data: record.h, CSV loading |
| 2 | (name) | Graph structure (adjacency list) |
| 3 | (name) | Algorithms (BFS/DFS, shortest path, etc.) |
| 4 | (name) | Menu/CLI and testing |
| 5 | (name) | Report, README, viva prep |

## Build and run
    g++ -std=c++17 -Iinclude src/*.cpp -o cricket
    ./cricket

Stats source: ESPNcricinfo, ODI career stats (matches, runs, batting average, wickets), collected on 5 December 2026.
