# Nineteen points with eight distances cannot have twelve strict hull vertices

**Theorem.** A19-point Erdős–Pach #132 counterexample with exactly eight positive distances cannot have exactly12 strict hull vertices.

This packet is a fresh n19 calculation. It uses the n19 cover-six theorem, seven nonextreme sites, and multiplicity threshold20. It does not reuse an n18 hull enumeration as a proof. The generic geometric rank rules and the population-free circular terminal lemma are reused with their stated hypotheses.

## 1. Every diameter graph in scope contains the opposite perfect matching

The n19 eight-distance cover theorem gives tau(D)>=6. All diameter endpoints are strict hull vertices. The diameter graph is either a forest or an odd cycle with leaves directly attached to it; this follows from strict crossings and Hopf–Pannwitz, as proved in the cover packet.

In a forest, Konig's theorem gives a matching of at least6 edges. Since only12 hull sites exist, it is a perfect matching of all12 vertices.

For a cyclic graph of cycle length ell and nonempty leaf-parent set S, the cover formula is

    tau=|S|+sum floor(path_order/2)
       =(ell+|S|-number_of_odd_complementary_paths)/2.

Because ell+number_of_leaves<=12 and tau>=6, equality forces exactly one leaf per parent, no diameter-inactive hull sites, and every component of C minus S to have even order. Match each parent to its unique leaf and each remaining even path internally. This is again a perfect matching of all12 sites. If there are no leaves, a bare odd cycle with cover at least6 and at most12 sites must be C11. The published population-free C11 theorem excludes any nineteen-site extension with at most eight distances. Thus this bare case is absent.

Any two disjoint diameters cross properly. In the induced convex order of a six-edge perfect matching, each matching edge has exactly five other endpoints on either side, one from every other matching edge. Hence it joins opposite vertices. Label the twelve hull sites in cyclic order0,...,11. Every candidate contains

    M={(0,6),(1,7),(2,8),(3,9),(4,10),(5,11)}.

A further diameter must meet or cross every edge of M. If its endpoints belong to different matched pairs, it must cross the other four matching edges. Its shorter arc therefore has at least four internal hull vertices. Since it is not already an opposite chord, it has cyclic span5. There are exactly12 possible additional chords. The generator alternatively obtains this list directly by testing all66 pairs against M.

Enumerating all2^12 subsets, retaining pairwise crossing-or-incident edges and at most12 diameter edges, gives the following dihedral census:

    m:       6  7  8  9  10 11 12
    types:   1  1  5  9  14 10  5

There are45 types. All types with m<=11 are forests. A cycle with all12 sites active is connected and unicyclic by the leaf-only theorem, so has exactly12 edges. All five cyclic types are retained at m=12, including any redundant C11-containing overcoverage. No cycle sector is discarded by assuming a forest.

## 2. Explicit n19 second-distance population

The diameter is rare, so the other seven distances each occur at least20 times. Let d be the second-largest distance. A d-pair cannot join two nonextreme sites: if one endpoint is not diameter-active then all sites are in its closed disk of radius d, and strict convexity of that disk makes every distinct site on its boundary extreme. Thus any d-pair touching a nonextreme must join it to a diameter-active strict hull vertex.

For each of the45 diameter diagrams, the size-generic ear/wedge profile test gives at most two hull d-neighbors for any one nonextreme point. The pure Python generator independently recomputes this bound for each diagram, with no n18-specific assertion. The geometric premises are those of the earlier exact convex-rank framework: a boundary point of a strict convex disk cannot lie in the convex hull of other points in that disk; the resulting possible ears are cut out by consecutive diameter-neighbor blocks; angular wedges arise from disjoint diameter edges; and a pair of distinct circles has at most two common points. The implementation records the necessary side-of-chord sets for each ear/wedge and intersects them for a proposed neighbor set. All proposed sets of three or more neighbors are excluded in these45 diagrams.

There are exactly19−12=7 nonextreme sites, possibly on sides of the hull. Consequently at most7*2=14 d-pairs touch them, and at least

    20−14=6

d-pairs lie on the hull. This is the only population-dependent incidence threshold used in the rank enumeration. The actual expressions in both engines are `20-(19-n)*C` with n=12 and the independently checked C=2. No eight-diameter endpoint cap, n17 circle cap, or n18 nonextreme count is used. `circleOK` is identically true throughout search.

## 3. Complete marked hull census and rank search

The generic geometric rules are inherited from the independently checked twelve-hull framework, not from its population conclusion: convex arc bounds, strict quadrilateral diagonal sums, diameter/d crossing and ear implications, the equal-diagonal isosceles-trapezoid rules, their ordered-product consequences, and ordered SSS propagation. These rules concern only the convex hull's ordered distances and do not depend on total point count. The highest three labels are8,7,6; all ten exact gap chambers are included.

The independent Python generator and JavaScript census agree on all45 diameter types and the complete d-mask counts:

    m:       6     7     8     9     10    11    12
    masks: 2510  1024  2568  2832  3459  2398  1422

Total:16,213 exact marked hull graphs. The grouping stage makes127,800 visits. It uses a bounded preliminary search only to classify work: every unresolved mask is retained, never excluded on a budget. The subsequent bounded retry likewise retains every unresolved row.

Exactly66 rows remain for the full word-collecting replay, partitioned by m as22,1,10,19,12,2,0. Their ten chambers all finish without cutoff, in71,293 total visits. They produce537 full-word visits and171 rank words counted distinctly within rows; all171 words are distinct globally. Counts by m:

    m:           6  7  8  9  10 11 12
    full words: 72  1 10 34  32 22  0

In particular the full m12 cyclic sector has no word. It was not omitted or inferred from a forest run.

All native arrays and loops are the original12-site implementation:66 chord slots. There is no dimension-changing C++ port. The independently implemented pure JavaScript propagation is replayed against the native ledgers and every complete word-collecting receipt. The hash-checked compact receipt archive freezes every native ledger and all66 terminal records. The terminal checker asserts that all ten completion flags are true; a budget exhaustion cannot be mistaken for a proof.

## 4. Every surviving word forces all twelve hull sites onto one circle

`words.py` reads each of the171 full rank words. In a strictly convex quadrilateral ABCD, equality AC=BD together with AB=CD or AD=BC forces an isosceles trapezoid and hence cocircularity. For example with AB=CD, SSS across the common base BC and same-side convex order makes A,D mirror images across the perpendicular bisector of BC. Two circles sharing three distinct hull sites are identical. The checker constructs all such quadruples and repeatedly merges blocks sharing three sites. In every word the resulting block contains all12 sites.

This is a deduction from complete words only; no circularity premise was used for search pruning.

## 5. The circular terminal lemma is population-free

The earlier twelve-circle saturation argument has the following precise statement, sufficient here: any set with at most eight positive distances containing twelve distinct cocircular points has at most17 points. We re-run its modular checker in `saturation.py`.

Normalize the circle to radius1 and write its twelve angular coordinates as S in R/Z. Then |S−S|<=17. If H is the stabilizer of the finite difference set, Kneser's inequality gives

    |S−S| >=2|S+H|−|H| >=24−|H|,

so |H|>=7. If S meets at least two H-cosets, the same inequality gives at least3|H|>=21, impossible. Thus S lies in a single coset and its differences fill H; it is a twelve-site subset of a regular N-gon with12<=N<=17.

The checker covers all296 dihedral omission patterns, in counts1,1,7,19,72,196 for N=12,...,17. Each selected twelve-site subset determines every chord length of that polygon. Put b=8−floor(N/2). Among2(b+1)+1 fixed anchors, every additional point either has three old distances, or three equal distances at one new value, in which case it is the common center. Old assignments give unique points by three noncollinear anchors. Reduction to a prime field checks all determinants and injectivity of old squared distances together with zero. Only residues of existing/omitted vertices and, when allowed, the center remain. Injectivity and the unique old-distance solve lift every retained grid residue to the actual grid vertex. The center is handled by the common-circle argument, or by its old radius when N=12.

Hence the only extra points are omitted vertices and the center when b>0. For N<=15 the total is at mostN+1<=16; for N=16,17 there is no new length available and the center's radius is not an old chord, giving at mostN<=17. No nineteen-point extension is possible. This statement does not involve n18 multiplicities or a chosen hull size outside the twelve-point circle.

All171 terminal words are therefore excluded. Together with the exhaustive marked search this proves the theorem.

## Reproduction and dependencies

Run `python3 verify.py` for the full independent pure-JavaScript enumeration, all complete terminal replays, independent input census, circle deductions and saturation. Run with `--accelerated` to build the h12 C++17 module and reproduce the native ledger. `--recorded-ledgers` compares saved pure/native ledger files if those have been generated locally and reruns all terminal proofs; `--terminals-only` deliberately skips the initial ledger comparison and is labeled as such in its final output.

Geometric/source dependencies: the n19 eight-distance cover-six theorem; the population-free batch1006 C11 theorem; the prior generic convex-rank rules; Kneser's theorem and the rechecked population-free regular-grid saturation. No finished n18 population theorem is an input.
