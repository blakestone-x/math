# Exact eventual quintuple packings at odd Steiner-local orders

Refinement of the pinned [rank-five cyclic-flat theorem](https://github.com/blakestone-x/math/commit/87ebf9331956b551d3c0880fb0acce2998d5e678), and companion to the exact all-even packing result.

For all sufficiently large n≡3 or 5 mod6:

- If n is not 4 mod5, the classical Steiner-admissible answer is A₅(n)=binom(n,4)/5.
- If n is 4 mod5, the exact answer is A₅(n)=(binom(n,4)−36)/5.

The new finite theorem proves that the smallest simple four-uniform hypergraph with even triple degrees, pair degrees divisible by 3, vertex degrees divisible by 4 and edge count congruent to 1 mod5 has exactly 36 edges. The proof reduces to bounded high-vertex cores via a local link classification and vertex splitting. Two disjoint exact enumeration programs rule out every smaller candidate; a nine-vertex matching gadget is explicitly supplied and verified.

Reproduce (Python 3 and C++17 compiler; no third-party solver needed):

    python small-link-check.py
    g++ -O3 -std=c++17 small-core-check.cpp -o small-core-check
    for e in 16 21 26 31; do ./small-core-check "$e"; done
    python large-core-check.py
    python witness-check.py

The scope is eventual orders n≡3,5 mod6, not n≡1 mod6, not a numerical threshold, not higher ranks. The classical Steiner case and prior rank-five matroid theorem are credited. No claim of a second independent resolution of the same rank-five question.
