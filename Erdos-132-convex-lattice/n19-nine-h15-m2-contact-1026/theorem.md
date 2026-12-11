# Complete exclusion of two diameters at fifteen strict hull vertices

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have exactly two diameter pairs.

The new calculation here excludes the ten diameter-graph types not covered by the separated-endpoint matching theorem. The other ten were proved in [`../n19-nine-h15-m2-separated-1025/theorem.md`](../n19-nine-h15-m2-separated-1025/theorem.md), pinned at commit `80d9a53eedceb5c0a37a2dc2c523fb7642a630ad`. Thus the two independently frozen halves cover every two-diameter graph.

Together with the unique-diameter result [`../n19-nine-h15-m1-1024/theorem.md`](../n19-nine-h15-m1-1024/theorem.md), commit `acbdb1b9adb458cd36af60792dfe502dc1a02207`, any remaining h15 counterexample has3≤m_D≤11. This is not a closure of the larger multiplicities or the full nineteen-point problem.

## Global contact capacity rather than four times a local bound

Write D for the diameter and d for the second-largest length. There are four nonextreme sites, and every nondiameter class has at least20 pairs. A d-neighbor of a nonextreme is diameter-active: the radius-d disk about any inactive site contains the configuration, and strict convexity puts a nonextreme strictly inside. In particular no d-pair joins two nonextremes.

For a diameter-active vertex A with a unique D-partner B, any nonextreme d-neighbor Q of A belongs to the open hull ear at B. Every hull site except B is in the radius-d disk about A; if Q belonged to their convex hull, strict convexity and Q's being distinct from every hull vertex would make |Q−A|<d. Thus Q lies in conv(V)\conv(V\{B}), contained in the triangle of B and its two hull neighbors, beyond the base chord.

Open ears at nonadjacent vertices are disjoint: the three vertices of the ear triangle at C exclude a nonadjacent B, so that entire C-ear lies in conv(V\{B}). This observation also proves the previously published separated-endpoint case's local capacity1.

The important refinement here counts **distinct possible degree-two nonextremes**, not just their per-point degree. It is valid for the actual four different sites simultaneously.

### Two-diameter star

Suppose the diameter edges are AB and AC, with center A and leaves B,C. Each leaf has A as its unique D-partner. A nonextreme d-neighbor of either leaf therefore lies in the open ear at A.

The nine-rank cap rule and exactly two diameters imply each diameter chord has both cyclic spans at least6 on the fifteen-site hull: a span10 cap would force two additional diameter chords. Therefore neither leaf is an immediate hull neighbor of A. All three vertices of A's ear triangle are consequently within the radius-d disk about A. A nonextreme in that ear cannot itself be at distance d from A, again by strict convexity. The only possible degree-two contact pair is therefore the pair of leaves B,C; three contacts are impossible.

A's ear is wholly on A's side of the line BC. In cyclic order A and its two immediate neighbors lie on the same arc between B and C, with neither leaf adjacent to A. Thus a nonextreme in that ear lies in the corresponding strict half-plane. The two circles of radius d centered at B and C have at most one intersection in that strict half-plane: their two possible intersections are reflected across BC; a tangent intersection on BC is not in the ear. At most one nonextreme can have both leaf contacts.

Of four nonextremes, at most one contributes two d-pairs and each other contributes at most one. The total off-hull capacity is therefore **5**, not the naive4·2=8. At least15 d-pairs lie on the hull.

### Two-diameter matching with adjacent endpoints

Each contact of a nonextreme with an active center puts that nonextreme in the open ear of the center's unique diameter partner. Hence degree-two contact requires adjacent partner vertices. Three contacts would require three partner ears pairwise intersecting, therefore three pairwise adjacent distinct vertices in a fifteen-cycle; this is impossible. Nonextreme d-degree is at most two.

Fix an adjacent pair of partners C,D, with their respective diameter mates A,B. The diameters AC and BD cross, so C,D lie on the same open arc between A and B. Since C,D are consecutive in the full hull order, each immediate neighbor appearing in their ear triangles lies on the same closed arc, possibly meeting A or B at its endpoint. Both ears are consequently on the same closed side of line AB. Any nonextreme in their open-ear intersection is strictly on that side. Each ear triangle contains both consecutive vertices C,D strictly on that side, and its third vertex is on the same side or is one of A,B. Its intersection with AB is therefore empty or a single hull endpoint, never a nonextreme site.

The equal-radius d-circles about A and B have at most one intersection in this strict half-plane. Thus each adjacent partner pair supports at most **one distinct degree-two nonextreme**. If a is the number of adjacent pairs among the four active hull vertices, the total off-hull d-capacity is at most4+a.

The six remaining matching types have a=1 or2. Their capacities are therefore5 or6, giving at least15 or14 hull d-pairs, respectively. The ten previously excluded matching types have a=0. This argument does not assume arbitrary geometric points reduce injectively or that different contact pairs are independent; it is an upper bound on the number of distinct degree-two sites.

## Fresh complete census and exact mask counts

The generic cap/diagonal/SSS framework is pinned to commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, with sibling references [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md). Only their population-independent lemmas are inherited.

Fresh Python and JavaScript generators enumerate all full two-edge diameter graphs on fifteen strict cyclic hull sites. Disjoint diameters cross, diameter caps have span at most10, and a span10 cap forces its two near-full span9 chords to be diameters. There are exactly20 dihedral graph types. The structural capacity formula above selects exactly the ten types in the following table; the other ten are precisely the separated-endpoint half.

For a graph of capacity off, enumerate every full d-mask of size at least20−off, including nonmaximal masks. The necessary mask restrictions are exactly the audited strict diagonal-sum and diameter/inactive-cap rules stated in the separated half: disjoint d/D chords cross for m_D=2, noncrossing disjoint d/d chords require a D diagonal, proper span8/9 diameter-cap chords have their forced high ranks, and inactive d-chords have caps of span at most9 with the stated near-full d-subchords.

|Diameter edges|Off-hull cap|Full d-masks|Grouped visits|Unresolved chamber rows|
|---|---:|---:|---:|---:|
|(0,6),(0,7)|5|542|544|0|
|(0,6),(0,8)|5|339|318|0|
|(0,6),(0,9)|5|183|90|0|
|(0,6),(1,7)|6|18,831|1,068|0|
|(0,6),(1,8)|5|23,609|2,290|2|
|(0,6),(1,9)|5|32,442|5,934|0|
|(0,6),(1,10)|5|21,366|996|0|
|(0,7),(0,8)|5|632|908|56|
|(0,7),(1,8)|6|41,780|25,426|28|
|(0,7),(1,9)|5|37,066|24,260|41|
|Total||176,790|61,834|127|

Both independently implemented generators agree on these complete counts. At most41,780 masks are held for one graph; no full mask list is permanently shipped.

## Complete ranked exclusion

The engine has exactly105 pair variables for n=15 and nine ordered distance ranks. The chosen diameters are9, each full d-mask is8, and all other pairs have upper bound7. Missing hull ranks are permitted. Propagate strict quadrilateral diagonal sums and ordered-anchor SSS equalities in all ten top-four-gap chambers; strict palette perturbation covers chamber boundaries.

The explicit circle dependency is the n19 exactly-nine counterexample cap9 from [`../n19-nine-circle10-1022/theorem.md`](../n19-nine-circle10-1022/theorem.md), commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`. Equal fixed diagonals and one equal fixed opposite-side pair produce a cyclic quadrilateral. Circle blocks merge only over at least three distinct hull sites. A block of at least10 sites is rejected by that counterexample theorem, not by a blanket restriction on all nine-distance sets.

Grouped search fixes mask intersections, permits mask unions, deletes unsupported masks and explores both branches of every split. Surviving singletons are unresolved. The127 unresolved chamber rows above consist of57 distinct full masks. The terminal engine fixes each such full mask and branches over every rank of each remaining interval; a complete unexcluded rank word remains unresolved.

All57 terminal inputs close in all ten chambers, using6,198 visits in total. Reversing rank-value order also closes all570 graph/chamber cases in6,198 visits. Both terminal traversals are unbudgeted. The alternate traversal is not presented as an independent geometry implementation; the mask/cap census is independently implemented.

This closes all ten remaining graph types. Together with the separated half, the full m_D=2 proof covers594,318 full masks, with231,910 grouped visits and77 complete terminal masks. The two halves are separate replayable packets, not a reliance on unfinished broad rank searches.

## Replay and files

Run `python verify.py`. It regenerates the twenty-type diameter census, selects exactly the ten types by the explicit contact-cap formula, checks the independent JavaScript mask counts, regenerates all full masks one graph at a time and replays the grouped searches. It derives all57 terminal inputs from the returned residuals, then replays both unbudgeted terminal orders and compares every receipt. Temporary files are cleaned.

Fourteen files: `theorem.md`, `generate.py`, `independent.cjs`, `independent.json`, `rank-masks.cjs`, `grouped.json`, `grouped.txt`, `terminal-inputs.json`, `rank-terminal.cjs`, `rank-terminal-alternate.cjs`, `terminal.txt`, `alternate.txt`, `verify.py`, `replay.txt`.

This is an exact classical computational proof, not Lean. No n18 uniqueness, n17 forest/nine-core, n19 eight-distance cover, or unfinished higher-diameter case is used.
