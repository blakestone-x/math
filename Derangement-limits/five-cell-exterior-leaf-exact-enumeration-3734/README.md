# An exact count for a five-cell permutation grid

Take two rows and three columns. The top row is decreasing, decreasing, empty; the bottom row is increasing, increasing, decreasing. How many distinct permutations can be cut into this pattern? This proof gives an exact algebraic generating function for every size. At size nine there are 66,954 distinct permutations.

- [The theorem, proof and cube ledger](theorem.md)
- [Internal audit and replay guide](audit.md)
- `node cube-check.js` checks every face series through degree 12.
- `g++ -std=c++17 -O3 direct-small.cpp -o direct-small && ./direct-small` enumerates the permutations independently through size 9.
- `python3 check-series.py` expands the stated algebraic formula exactly.

The grid is a 4-cycle with an attached leaf in its row-column graph. This is an exact unmarked count for the specified signing, not a theorem for every two-by-three or unicyclic grid.
