# Rank 20 ordinary-order-22 triangle-free three-edge cuts

**Theorem.** A simple cubic triangle-free 3-edge-connected seed of ordinary order 22 with a nontrivial three-edge cut has an acyclic matching of size at least nine after any eight distinct seed links are subdivided once. The computed new case is the balanced 11+11 cut when exactly four marks are internal to each side. The higher-order problem without such a cut is not settled here.

The smaller shore of a nontrivial three-edge cut is odd and has order 5, 7, 9, or 11. Both shores are connected and have three distinct boundary vertices in a 3-edge-connected graph. The [portable 5- and 7-side profiles](../rank-eighteen-port-refinement.md) cover all marking allocations on those shores. The [portable 9-side proof used at ordinary order 20](../rank20-o20-cut-triangle-complete/README.md) concerns only the local triangle-free shore and all exterior profiles. Its projected square and pentagon gates leave at most five internal marks; its unique five-mark fixture has already been verified. It therefore applies to the 9+13 case as well. These transfers drop fictitious rank to 18 and increase the eight-edge rank-18 witness by one.

For an 11+11 cut, the [old 11-side cap-three certificate](../rank-eighteen-ordinary-twenty-two-eleven-side.md) covers any shore with at most three internal marks. The sole remaining allocation of the eight marks is (4,4,0) on the two shores and the crossing links. Complete either shore by adding an apex at its three distinct inside cut endpoints. The simple completion is bridgeless: a cycle in the ambient graph that crosses the cut can use the two corresponding apex edges instead. The underlying order-12 catalogue has 81 simple types and 972 rooted apex deletions. Requiring a connected triangle-free interior leaves 325. A square with a repeated non-dummy outside neighbor gives a five-side cut already settled by the earlier theorem. Every other internal square has the proven square conflict constraints. A pentagon with distinct outside neighbors may use the clean-pentagon conflict constraints because two exterior components would require six spokes in a 3-edge-connected graph. Only pairs of entirely internal edges are used, so ignoring marking constraints on links leaving the module cannot exclude a valid ambient marking.

There are 268 rooted candidates after the square-port check, including 124 active roots and exactly **1,912** admissible 4-markings. Replace an eligible shore by a three-arm tree with one center and seven inserted units, keeping its three exterior vertices as ports. The order drops (15-8=7) and ordinary cycle rank drops five, so fictitious rank drops two. Simplicity, connectedness and absence of bridges are preserved; the exterior joins all three distinct ports and the new tree can replace any former path through the shore. For every local marking, the original shore dominates **all 36** allocations of the seven tree units by at least one matched edge, keeping externally matched ports fixed, removing only local port occupancy, and introducing no new selected port connection. This exact 512-cell comparison is checked by both the forward matching/endpoint-forest evaluator and an independent reverse enumerator with literal DSU. All **68,832** local comparisons pass. Reattaching the local forest to the exterior preserves acyclicity by the incidence-forest argument.

```sh
set -eu
python3 size.py seed12.txt > rows.ndjson
python3 pack.py rows.ndjson > scope.txt
echo 'e25347fd2ee7c8e43e6ad5676da2a7463b0e3d09762c3cbaccf6a54296089db2  scope.txt' | sha256sum -c
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify.cpp -o verify
(ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify scope.txt) > fresh.txt
cmp fresh.txt verify.txt
```
