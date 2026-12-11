# At fifteen hull vertices four diameter pairs require at least seven active endpoints

**Theorem.** A nineteen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) with fifteen strict extreme vertices and exactly four diameter pairs must have at least seven diameter-active vertices. This leaves the seven- and eight-endpoint four-diameter classes open, as well as higher diameter multiplicities.

As in [batch 1094](../n19-h14-m3-complete-and-m4-1094/theorem.md), we use that a nineteen-point counterexample must have exactly nine distinct distances, with the second-largest distance occurring at least twenty times. The full nineteen-point result is not claimed.

## Complete active-endpoint partition at four diameters

The inherited crossing and nine-rank cap constraints admit 631 dihedral graph types. Their counts by active endpoints are 33 at five, 213 at six, 285 at seven, and 100 at eight; none has fewer than five. The five-endpoint types are all excluded by [1093](../n19-h15-m4-five-endpoints-1093/theorem.md). The six-endpoint types split as follows:

| Diameter graph | Active adjacency | Types | Proof |
|---|---|---:|---|
| Three-edge star and a disjoint edge | Present | 31 | [1094](../n19-h14-m3-complete-and-m4-1094/theorem.md) |
| Three-edge path and a disjoint edge | None | 8 | [1050](../n19-nine-h15-m4-separated-1050/theorem.md) |
| Two disjoint two-edge paths | None | 5 | [1050](../n19-nine-h15-m4-separated-1050/theorem.md) |
| Three-edge path and a disjoint edge | Present | 98 | Present replay |
| Two disjoint two-edge paths | Present | 71 | Present replay |

A four-edge graph with six active vertices has no cycle in this census. The two maximum-degree-two shapes are determined by distributing the four edges across two path components; the degree-three graph is the star and edge. The [scope ledger](scope.txt) accounts for every six-active graph by literal cyclic type.

## Proof and reproducibility

For each of the 169 new types, the [signed-ear triangle-or-cap bound](../n19-nine-h14-h15-m3-refined-contact2-1088/theorem.md) supplies a rigorous upper bound on the number of second-distance pairs meeting a nonextreme. Using this bound, the full-mark enumeration independently agrees in Python and JavaScript on 3,302,673 necessary hull masks. The exact grouped engine processes them in disjoint chunks of at most 20,000. Over 972,550 visits it produces 3,991 residual rows, deduplicating to 2,669 terminal masks. The inherited twelve-site cap excludes 42 explicit nine-cycle witnesses; the cycle is checked to be disjoint from a diameter cover of at most four vertices, leaving at least fifteen sites after the cover is removed. The other 2,627 masks close all 26,270 rank chambers in 130,064 forward visits, with no rank cutoffs or retries.

Run `python3 scope.py` to check exact receipt coverage and `python3 verify.py` for the full forward proof. The saved receipts are grouped by raw size below 60,000 and at least 60,000. The first small pass contained 154 fully closed types before it stopped on an inherited maximum-cover assertion of three. The assertion was corrected to four for this four-edge graph universe; the remaining five types were replayed in `resume.txt` and all closed. The completed small, large, and resume rows match the fresh exact type set with no overlap.
