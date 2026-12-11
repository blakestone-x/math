# Nineteen points and eight distances: diameter cover at least six

**Theorem.** Let X consist of19 distinct planar points, determine exactly eight positive distances, and have at most one distance occurring between1 and19 times. Then:

1. The diameter graph has vertex-cover number at least6. Equivalently, every14-point subset of X contains a pair at the diameter of X.
2. X has at least12 and at most15 strict hull vertices.
3. If the diameter graph is a forest, it has a matching of at least6 pairwise crossing diameters. At h=12 every hull vertex is diameter-active and the matching is perfect on those12 sites.

This is a scoped n19 reduction, not a solution of the nineteen-point problem. No n18 population theorem is transferred. The fourteen-core extension enumeration is recomputed with FIVE additions and common-distance threshold TWENTY. The sole inherited cycle result used below is explicitly population-free.

## 1. Precise classification dependency

We use Amit–Claude, *The largest planar seven-distance sets*, v3,6 December2026, [primary source](https://hexagonmath.org/pdf/2610.00534v3): Theorem22 and the paragraph after its proof classify fourteen-point sets with at most seven distances into R14, R15 minus one vertex, R13 plus its center, and lattice subsets of E1,E2,F. Theorem28 gives g(6)=13. In triangular coordinates the metric is a²+ab+b²; the definitions of E1,E2,F appear on pages1 and12.

Both checkers reconstruct the three lattice parents explicitly. They have16,16,15 sites, giving120+120+15=255 fourteen-subset rows; repetitions up to similarity are harmless. The independently written Python checker also verifies that every such row has exactly squared palette{1,3,4,7,9,12,13}. The three polygonal types are checked separately. The redundant full regular15-gon with four additions is included as a supporting check, not needed for completeness.

The classification is an explicit external dependency, not re-proved here. Its14-point scope, rather than merely the classification of maximum16-point sets, is essential.

## 2. Why a cover of five would produce one of these cores

The Hopf–Pannwitz bound makes the diameter D occur at most19 times. Thus D is the permitted rare distance, and every other distance occurs at least20 times. If a vertex cover has at most5 sites, its deletion leaves at least14 sites avoiding D. Choose14 of them as K. It has at most seven distances and, by g(6)=13, exactly seven. These are necessarily all seven non-D distances of X. There are exactly five remaining points in X outside K. Their distances to K and each other may introduce only D, and all seven old multiplicities must reach20.

No assumption is made that these five sites form a cover of minimum size, nor that a matching was maximal or perfect. In particular the argument covers cover sizes smaller than5 by choosing any14 sites in the larger D-free remainder.

## 3. Complete modular candidate construction

Normalize K to one of the classified bases. Represent a plane point as(z,conjugate(z)); its squared distance to(a,b) is(z-a)(conjugate(z)-b). Each base is in an explicit cyclotomic number field. The selected primes admit primitive roots of the required orders. In each base the seven old squared values and zero have distinct residues, as asserted by both checkers.

Choose five anchors such that all ten triples have nonzero determinant modulo the selected prime. This proves actual noncollinearity and that every ensuing linear-solve denominator is invertible for reduction. An added point has at most one new anchor distance. Among five anchors, either three distances are old, or at least three are all equal to that one new value.

In the first case enumerate every triple and all7^3 assignments of old squared distances. Subtracting the three circle equations gives a unique candidate in the base number field; the remaining original equations are checked modulo the prime. In the second case the candidate is the unique circumcenter of an anchor triple, also obtained by a linear solve over that field. Retain only candidates whose distances to all14 sites have at most one residue outside the old palette.

The linear equations justify field membership before reduction, not an assumption that arbitrary real extra points already have algebraic coordinates. Every true candidate therefore maps to one of the finite residue candidates.

### Removing residues of existing base points

A candidate residue equal to a base point is removed only using the following lift. For an assigned-old triple, old-palette-plus-zero injectivity makes its three assigned actual squared distances exactly those of the base point, so the nonsingular linear equations identify the actual candidate with that existing point. For a circumcenter triple, the three distances from the base point are old values or zero; equality of their residues lifts to their actual equality by the same injectivity, making the base point the actual circumcenter. Thus no new actual site is lost by this removal.

### Repeated residues and the R15-minus-one exception

Distinct actual points may have identical residues. The general five-candidate enumeration therefore allows repetition. Pair distances of repeated residues, including residue zero, are not silently forbidden.

For R15 minus vertex0, the only surviving residues are its center and the missing vertex. This is a checked special case where both lift uniquely. The center has squared radius1, which is not an old residue; therefore it cannot arise from an old-assigned triple, and every circumcenter triple is the actual common circle center. For the missing vertex, the checker verifies that no anchor triple is equidistant from that residue. It must arise from an old-assigned triple, whose actual distances identify the true missing vertex by injectivity and uniqueness. Hence there are only two actual extension sites and no five distinct additions. Only this case uses combinations without repetition.

## 4. Extension test and independent reproduction

For each candidate multiset of size5, combine all candidate-to-base and candidate-to-candidate squared residues. Retain the multiset only if at most one residue lies outside the old palette. Compute the counts of all seven old residues and require every count to be at least20.

Every actual extension passes these necessary tests. In particular, if D reduces to an old residue, this can only increase an old count; it cannot cause rejection of a genuine extension. Thus a zero surviving-multiset result is an exclusion even though the modular test may otherwise admit false positives.

The JavaScript `cover19.js` adapts the established n18 candidate generator but recomputes the n19 parameters. The independently written standard-library Python `independent.py` regenerates candidates and enumerates ALL multiset combinations without the JavaScript's recursive compatibility pruning.

Both complete exactly255 lattice rows, with maximum12 candidate residues and no surviving extension. The Python checker explicitly examines111,310 lattice candidate multisets. The three required polygonal cases have respectively1,2,0 retained candidate residues and no five-point extension; the full R15 check likewise has none. No search cutoff is used. This proves the cover bound6.

## 5. Diameter-graph structure and small hulls

We use the standard geometric facts that diameter endpoints are strict hull vertices, disjoint diameter segments cross properly, and k plane points determine at most k diameter pairs.

For completeness the leaf-only structure is population-independent. A diameter cycle must be odd: deleting the endpoints of one edge of an even cycle forces the remaining path to alternate sides of that edge. The edge would therefore join opposite vertices of the cycle's convex order; the same holds for every cycle edge, impossible since each vertex has only one opposite vertex but two cycle neighbors. For an odd cycle C, a disjoint diameter edge would force an alternating two-coloring of all C edges by its supporting line, impossible. Extra edges among C vertices violate the diameter count on C. An external vertex joined to two C vertices violates that count on C together with the vertex. Thus if a cycle exists all other nonisolated sites are single-edge leaves directly attached to it; there is only one cycle.

Let its length be ell and S the cycle vertices carrying leaves. If S is nonempty, a minimum cover can be chosen to contain S: whenever a parent is absent, all its leaves are present, and replacing those leaves by their parent does not increase cover size and cannot uncover an edge. The remaining graph on C minus S is a disjoint union of paths. Consequently

    tau = |S| + sum floor(path_order/2)
        = (ell+|S|-number_of_odd_path_components)/2.

If there are L leaves and h strict hull vertices, L>=|S| and h>=ell+L, so tau<=floor(h/2). A diameter forest also has tau<=floor(h/2), by taking the smaller side in each bipartite component. A bare odd cycle has tau=(ell+1)/2.

Therefore tau>=6 forces h>=11, and h=11 forces the bare eleven-cycle, with no leaves or diameter-inactive hull vertices.

### Population-free eleven-cycle exclusion

The published batch1006 packet `Erdos-132-convex-lattice/n18-eight-c11-1006/theorem.md` proves the stronger statement: EVERY diameter C11 with at most eight distances is regular, and any eight-distance set containing that regular eleven-gon has at most12 points. Its proof first performs the stripped `verify.cjs` rank-only computation on eleven sites using only convex order, crossing inequalities, SSS and eight ranks; it uses no outside-population, multiplicity, or nonextreme count. The subsequent10,500-assignment saturation allows three new distances and yields only the common center as an additional site. Thus it excludes nineteen points just as it excludes eighteen. This precise stronger statement, not the population-specific concluding sentence, is the inherited dependency.

It eliminates h=11 and proves h>=12. In a forest, Konig's theorem gives a matching of at least6 edges. Any disjoint diameters cross, so this is a six-edge pairwise-crossing matching. At h=12 it occupies every hull vertex; in their induced convex order each matched pair consists of opposite sites.

### Optional h=12 cyclic shape filters

At h=12 a non-bare cyclic graph with tau>=6 must have tau=6, no inactive hull sites, exactly one leaf at each parent, and all components of C minus S of even order. Since the whole cycle is itself a cover, ell>=7. Excluding C11 by the inherited result leaves only:

- C7 with five distinct leaf parents; the other two cycle vertices are adjacent;
- C9 with three distinct leaf parents; the complementary six cycle vertices form even-length path runs.

These are necessary shapes, not geometric existence assertions or exclusions. `graph.py` independently verifies the cover formula by exhaustive cycle-mask minimization for every cycle-plus-leaf multiset through12 active sites, including repeated parents.

## 6. Upper hull bound

The general convex-position distance bound gives h<=17 for an eight-distance set. Its equality classification for h=16,17 makes the hull a regular16-gon, a regular17-gon, or a regular17-gon with one vertex missing. These classical facts are stated in Amit–Claude Theorem9. Normalize circumradius1. As X has19 points there is an additional nonvertex q with radius r<1. The center is impossible since radius1 is not a chord length of either polygon. Any other q has at most two occurrences of each distance to circle vertices. Seventeen vertices already demand nine distances. For sixteen vertices all eight old values must occur twice. In the regular16 case their squared sum with multiplicities is36, while the actual sum is16(1+r²)<32. In the regular17-minus-v0 case the required sum is34, while the actual sum is16(1+r²)+2q dot v0<34. Both are impossible. Thus h<=15.

## Files and scope

Run `node cover19.js`, `python3 independent.py`, and `python3 graph.py`. Outputs are `replay.json`, `independent.txt`, and `graph.txt`. The proof relies on the precise14-site classification and the population-free C11 theorem above. Neither the finished n18 theorem nor an n17 core/circle/forest bound is used. Remaining n19 exactly-eight cases have12<=h<=15 and are not resolved by this packet.
