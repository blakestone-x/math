# A second verification of the rank 21 and 26 certificates

12 December 2026 · Internal review of two computer-assisted proof proposals

The [checker](cells.cpp) accepts both published certificates and reproduces their full first-phase counts. It also excludes all nine mandatory quartet types at rank 26 in a separate implementation of the recursive test. The review found no error in the mathematical reduction, the treatment of repeated edges or the refinement of avoidance requests. These conclusions are internal checks of [rank 21](../../Erdos-616-rank-21/README.md) and [rank 26](../../Erdos-616-rank-26/README.md). External review and proof-assistant verification remain outstanding.

The second implementation was written after reading both original verifiers. The new program uses the same mathematical strategy, event files and four final root requests. It imports no source or intermediate tables from them. It stores a complete Venn diagram of cell sizes and projects a diagram by merging cells. The original programs instead store selected joint intersection counts. This gives a separate check of enumeration, relabeling, projection, availability and the search itself. Both implementations could still share a conceptual error.

## Reproduction

From this directory run `sh check.sh` with a C++17 compiler, gzip, sed, grep, cmp and mktemp available. Set `CXX` to choose the compiler. The [script](check.sh) compares stdout with the [rank 21](expected21.txt) and [rank 26](expected26.txt) records. It then checks that three altered inputs fail with the expected diagnostics. Alternatively, run either verifier mode directly.

```sh
c++ -std=c++17 -O3 cells.cpp -o cells
gzip -dc ../../Erdos-616-rank-21/proof.events.gz | ./cells 21
gzip -dc ../../Erdos-616-rank-26/proof.events.gz | ./cells 26
```

| Quantity | Rank 21 | Rank 26 |
|---|---:|---:|
| Ordered initial quartets | 355 | 1,459 |
| Fifth-edge traces, one representative per class | 50,953 | 741,396 |
| Five-edge exclusions before permutations | 9,673 | 44,231 |
| Quartet deletions before permutations | 34 | 44 |
| First-phase overlap assignments | 3,556,196 | 219,245,477 |
| Of these, meeting the pair minimum | 2,899,005 | 181,656,378 |
| Distinct forbidden labeled five-edge diagrams | 861,260 | 4,643,220 |
| Ordered quartets after phase one | 0 | 835 |

For the negative controls we removed the last five-edge exclusion at rank 21, put the first quartet deletion ahead of its supporting events at rank 26, and asked for five points in a singleton cell at rank 26. The first two controls exercise the need for earlier exclusions. The third exercises point availability.

## Why these enumerations suffice

Let $x=4$ or $5$, $r=5x+1$, and $m=x+1$. Assume that every set of at most $x$ points can be avoided by an edge and that any nonempty subfamily of at most seven edges spanning at most $3r-3$ points has a common point. Repeated labels are allowed because removing duplicates preserves the union and intersection. We explain the reduction here so that the checker can be assessed independently of the two manuscripts.

### Forcing a quartet

A pair must meet. In a triple with empty intersection the three pairwise overlaps would be disjoint and nonempty, leaving at most $3r-3$ vertices. Thus every triple meets, and every pair intersection is a transversal of size at least $m$.

Cover one edge by six sets of at most $x$ points and avoid each. The least number $k$ of edges with empty intersection therefore belongs to $[4,7]$. Covering a pair intersection of size $u$ similarly gives $k\le 2+\lceil u/x\rceil$, so $u\ge x(k-3)+1$. Write $\rho$ for the sum of edge sizes minus the union size. In a minimum family each vertex has multiplicity $d\le k-1$. Summing $\binom d2\le(k-1)(d-1)/2$ gives

$$
k\bigl(x(k-3)+1\bigr)\le \rho\le(k-3)r+2.
$$

The left side exceeds the right by $x(k-3)(k-5)+1$ when $k\ge5$. Hence there is a quartet with empty intersection. Its repetition budget is $r+2$.

### All starting diagrams

In this quartet a triple intersection of size $t$ contributes $2t$ repetitions away from the fourth edge. On that edge the repetitions equal its three pair overlaps added together, at least $3m$. Thus $1\le t\le x$.

For **any** triple with $1\le t\le x$ let $a\le b\le c$ be the pair sizes. An edge avoiding all $t$ common points adds at least $\lceil 3m/2\rceil$ repetitions, as no vertex counts three times in the overlaps with this edge. An edge avoiding $x$ points of the smallest pair intersection including the $t$ common points adds at least $2m-(a-x)$ repetitions from that pair alone. Both choices form quartets with empty intersection. Since the starting triple contributes $a+b+c-t$, we get

$$
a+b+c+\lceil 3m/2\rceil\le r+2+t,\qquad b+c\le 2x+1+t.
$$

`enumerate` assigns the four triple cells and then the six pair-only cells. A triple cell costs two units per point and a pair-only cell costs one. For each pair, its intersection already includes the two incident triple cells, so the pair-only count need only bring the total up to $m$ or higher. Every remaining budget choice is tried. The singleton counts follow from the ranks. The program checks the two triple bounds above and nonnegativity. This covers every required quartet.

The remaining diagrams are called live. Every triple with common size at most $x$ must be a face of a live quartet, since its common part can be avoided. `faces` records its three ordered pair sizes and common size. The live set is closed under all label permutations, so all orders are available. Larger triples are unrestricted by this test.

### Catalogs and projections

A nonzero mask gives exactly the labels containing a point. Slot zero is unused in a family diagram. In a trace of a further edge, slot zero counts points outside the entire previous union. `attach` splits each cell by membership in this edge. `project` removes labels by adding the counts of cells with the same remaining mask, discarding points outside all retained labels. Equality of full cell vectors is tested even when a hash table is used.

For each starting quartet `fifth` assigns trace counts in its triple, pair-only and singleton cells, leaving the residual outside. We require the trace to miss an entire triple cell. This is sufficient whenever a request covers one such cell. The trace must meet each old pair, and meet each old edge in at least $m$ points. Once the shared cell counts are fixed, the triple size $t$ involving a new edge and two old ones is known. If $t\le x$, every pair size in that triple is at most $x+t$ by $b+c\le 2x+1+t$ and $b\ge m$. This justifies shortening the singleton intervals. All other counts within the capacities and total rank are tried. The trace is checked against the live faces and every new quartet with empty intersection. The initial census checks that the input quartet representatives cover the complete live set up to permutation.

### The two events

Every exclusion is checked in file order. Rechecking a trace may reveal a previously proved exclusion. A trace discarded this way cannot reappear since the live set shrinks and the forbidden set grows.

For an E event, suppose the named fifth edge occurs. The input specifies $x$ points by their cells in the five-label diagram. The checker verifies capacities and that the points include a whole triple cell of the original quartet. Any edge answering this request has a trace $f$ in the original catalog. We need every way to split $f$ by membership in the fifth edge. In an old nonzero cell $j$, write $C_0,C_1$ for its two new sizes and $B_0,B_1$ for the requested point counts there. The number $v$ of answering points **outside** the fifth edge must satisfy

$$
\max(0,f_j-C_1+B_1)\le v\le \min(f_j,C_0-B_0).
$$

These are exactly the capacity bounds for $v$ and $f_j-v$. `Refinements::visit` takes the Cartesian product. In the exterior cell the intersection with the new edge can range from zero to the smaller exterior count. There is no upper bound on the supply of fresh points. No request contains exterior points. `finish` counts the whole exterior range and eliminates overlaps below $m$. It trims endpoints failing a face test, then checks every remaining value, including interior values. This requires no interval assumption about live faces.

The only new sublists to inspect contain both of the latest edges. Every other sublist was tested earlier. We check the pair, all small triples, all empty-intersection quartets and all five-label projections with empty intersection against previous exclusions. For E even one surviving split rejects the event. If none survives, this five-label diagram is impossible, and all permutations can be forbidden.

A rank-21 Q event requires the entire catalog to have failed. A rank-26 Q event names five available points including an entire triple cell and requires every possible answering trace to have failed. Either permits deletion of the named quartet under all permutations. This completes rank 21.

### The final nine types at rank 26

Choose a pair of minimum overlap $6+p$. Applying the repetition count to an empty quartet gives $4(6+p)\le28$, so $p\le1$. Within the minimum pair intersection choose two disjoint sets of size $p+1$ and avoid each one's five-point complement there. The new edges have disjoint traces. Each meets the original pair's union in at least $2(6+p)-(p+1)=11+p$ points. Thus the resulting quartet has at least $28+3p$ repetitions. Equality is necessary. In particular $p=0$, both traces are singletons, all four cross pair sizes are six, and the two new edges have disjoint parts outside the original pair's union.

The two new edges intersect in $i,j$ points on the two separate sides of the original pair. Triples meet and $i+j\ge6$, so after ordering the sides $1\le i\le j\le5$. `tight` builds these diagrams from the triple counts $1,1,i,j$, a zero pair-only cell for the two new edges, the five other pair sizes six and the four edge sizes 26. Exactly nine possibilities must be absent, five already excluded in phase one.

### Refining requests

The crucial invariant is universal over realizations **and over choices of points**. For each retained request and every choice of five distinct points of its stated cell counts in any realization, the answer list contains the trace of every edge disjoint from those points. Extra traces are harmless. At the root, `seeds` uses the catalog with the cell capacities reduced by the five counts.

Choose one request and fix a possible answering trace as a new label. In the resulting diagram, `locations` distributes the counts of each retained request between the split cells in every feasible way. Each distribution can be realized in every realization of that diagram. The points are chosen afresh, even for the request that provided the new label. The avoidance hypothesis applies to these new points. Any edge avoiding them has a parent trace on the old list by the universal invariant, and its refined trace is covered by the same capacity calculation as in E. This proves the invariant for the enlarged diagram.

A request with an empty complete list contradicts avoidance. A choice of new label can also fail by recursive application of this rule. Failure for every answer to one request refutes the parent. Caching this failure for a trace within the same node is valid because the enlarged diagram, the inherited lists and their new distributions depend only on that trace and the parent. The individual identities of previously requested points impose no further conditions.

The implementation ignores a request if an old edge already avoids it or if more than 60 answers succeed. It may also discard whole requests by sorting and limiting their number, or stop at a depth limit with no refutation. An incomplete list is never used to infer failure. The four final root requests and limits are those of the [rank-26 manuscript](../../Erdos-616-rank-26/proof.pdf). The number of recursive nodes at depths four to eight was 4, 34, 54, 83 and 28. The original program recorded 4, 34, 56, 91 and 25. The trace order changes which unresolved child is encountered first. Both checkers exclude the same four types and test every permutation of all nine required diagrams at the end.

