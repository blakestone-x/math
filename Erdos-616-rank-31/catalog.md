# The 2,784 possible projected set systems before further tests

12 December 2026 · Exact enumeration for the [rank-31 reduction](forced-34.md)

Take one side of a seven-companion star. Its seven projections are six-sets whose pair intersections have sizes three or four. As proved from the pivot tests, every used point has degree at least three and at most eleven points occur. We enumerate precisely this relaxation up to permutation of points and rows.

| Used points | Classes |
|---:|---:|
| 9 | 41 |
| 10 | 2,649 |
| 11 | 94 |

No other size occurs. Joining rows that intersect in four points gives 734 graphs up to isomorphism. At equality in the [199-vertex estimate](exteriors.md), every pair of rows must have intersections of sizes three and four in the two projections, in some order. Thus the other projection must realize the complementary graph. Exactly 522 graphs and 2,061 of the classes pass this test. This leaves many local possibilities. The enumeration does not construct a counterexample.

## Completeness

Represent each used point by the nonempty subset of row indices containing it. Grow the incidence matrix one row at a time. Choose any subset of existing columns for the row and pad to six with new columns. Within a group of identical columns, choosing an initial segment realizes every possibility up to exchanging points. Check each new pair intersection immediately. Reject any extension that would require more than eleven columns or whose remaining rows cannot raise the degrees to at least three, either for one column or by total remaining capacity.

For each candidate, minimize the sorted string of column masks over all permutations of the current row labels. This is a complete isomorphism invariant. Partial isomorphisms transport the entire set of future extensions, so it suffices to extend one representative of each class. The same argument for graph adjacency strings gives the final graph counts. Subtracting the maximum string from the all-ones string gives the minimum string of the complement.

Compile [catalog.cpp](catalog.cpp) with a C++17 compiler. Compare with [catalog.txt](catalog.txt).

    c++ -std=c++17 -O3 catalog.cpp -o catalog
    ./catalog > census.txt && diff -u catalog.txt census.txt

**Next filter.** At an adjacent pair of centers enumerate both projected systems together. A missing incidence forces two prescribed hits on the opposite side by the [pivot rule](forced-34.md). Preserve the identities of the extra points across rows. Treating each overlap independently loses this information.
