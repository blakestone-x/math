# Nine strict hull vertices: the two-step diameter sector is excluded

**Theorem.** An18-point exactly-nine-distance counterexample to the two-rare-distance question cannot have nine strict hull vertices whose unique diameter endpoints have cyclic hull step2. Normalize the strict hull order0,...,8 and diameter AB=(0,2). This is not a closure of the remaining h9 steps3 and4, nor of the eight-distance branch.

## Counting and analytic mask restrictions

The153 pairs and planar diameter bound force a unique diameter D and exactly19 pairs at each of the eight nondiameter distances. Write d for the second-largest distance.

A diameter-inactive site P has every site in its closed radius-d disk. By strict convexity, a nonextreme Q has |PQ|<d. Thus the only possible d-neighbors of a nonextreme are A,B. Moreover, every common d-neighbor of A,B is exposed: put AB horizontally, M its midpoint, and R²=d²-D²/4. All inactive points lie in the disk B(M,R); R>0 because sixteen distinct inactive points cannot coincide. The common d-neighbors are M+(0,R),M-(0,R), uniquely extreme in the corresponding vertical direction, while A,B have height0. Hence each nonextreme has d-degree at most1.

There are nine nonextremes, so at least10 d-pairs lie on the hull. The included [degree-eight theorem](degree-eight.md), with two independent exact saturation checks, gives deg_d(A),deg_d(B)<=8 and therefore at least three d-pairs avoiding A,B. Such inactive-inactive d-pairs must lie on the strict hull by the strict-disk observation.

The two full-mask generators impose only necessary conditions: every inactive-inactive d-edge crosses AB; two noncrossing disjoint d-edges require AB as a diagonal; the usual maximal-side cap bounds and their forced near-full subchords hold. The cap rules use eight nondiameter labels on caps excluding AB and nine total labels otherwise. These are the classical convex-quadrilateral/Altman cap-descent inputs used in the earlier rank packets, not n17 counting hypotheses.

`masks.py` and the independent set-based `independent.py` produce exactly the same10 full hull markings with at least10 d-edges and at least3 inactive-inactive d-edges. Every marking has exactly10 d-edges. Consequently all nine nonextremes must have exactly one d-neighbor in{A,B}. No maximal-only marking shortcut is used.

## Exhaustive rank branches

The36 hull pairs have increasing distance ranks1,...,9; D has rank9,d rank8, and all other pairs rank<=7. All10 top-four-gap chambers are checked, including equality boundaries by small perturbation preserving every strict diagonal-sum inequality. Missing hull ranks are allowed. Convex-quadrilateral diagonal sums and ordered-anchor SSS isometry consistency propagate interval bounds. Grouped masks use their intersection and union, followed by exact filtering/splitting; singleton interval states branch over every integer rank. A complete word is retained for the arguments below, not rejected without proof.

The engine's inherited circle-block cutoff requires at least11 vertices and cannot trigger on nine vertices; no circle ceiling is used here.

Exact ledger:10 masks,94 grouped visits,22 terminal chamber/mask cases,2,114 terminal nodes,max406,zero cutoffs. These cases involve4 full masks and358 word occurrences, comprising87 distinct words. The complete pure and native terminal records agree byte-for-byte.

## Eight-anchor circle-star words

In86 distinct words, hull site C=1 is at distance d from each of the other eight hull vertices. Normalize C=0,d=1. Since C itself is a strict hull vertex, all eight circular anchors lie in one open semicircle, in the hull order2,3,...,8,0. Therefore their angle differences are strictly increasing functions of their chord lengths; there is no wrapped-gap ambiguity.

For each used rank j, let alpha_j be its chord angle divided bypi/3. Then alpha_8=1. If the first anchor has angle0, the other angular coordinates are alpha_rank(first,j); every pair supplies the exact linear equation

    position_j-position_i=alpha_rank(i,j).

The rational Gaussian elimination in `terminal-proof.py` shows that all used angular values are uniquely determined in every word. One word violates their strict rank order and is impossible. The other85 yield the following exact circle grids:

|Root order|Number of words|Known circle lengths K|Maximum additional points after test|
|---|---:|---:|---:|
|36|21|7|8|
|42|42|8|4|
|48|21|9|0|
|54|1|9|0|

The known circle lengths include d and D. Every nonextreme Q has |QC|<d and one d-spoke to A or B. If |QC| is a known circle chord, with angular difference delta, and the spoke endpoint is represented by zeta^a, elementary circle intersection gives

    Q=zeta^a(1-zeta^(+k)) or zeta^a(1-zeta^(-k)),

where delta=2pi*k/N. The checker tests all these finitely many candidates. For each it reduces the known squared chord lengths and squared distances from Q to every hull site modulo12097, using a primitive Nth root obtained from5. Each candidate produces at least12,13,14,14 distinct residues in the four grid classes respectively, hence more than nine actual lengths. Primitive-order checks and primality are asserted. These tests use integral polynomials in the roots; distinct residues certify distinct algebraic numbers.

Thus no nonextreme can have a center-distance already present among the K circle lengths. There are at most9-K other global lengths. Each such radius about C intersects each of the two radius-d circles about A,B in at most two points, hence permits at most4 sites. Therefore there are at most4(9-K)<=8 nonextremes, contradicting the required nine. This count does not assume unknown lengths have fixed values.

## The one remaining word: a three-chord triangle contradiction

In the last word, sites4,5,6,7 lie on a circle centered at strict hull site1, with equal consecutive chords of rank1. These four circle sites occupy an open semicircle. Their equal successive angular gaps theta satisfy0<3theta<pi. Therefore

    |4-7|/|4-5| = sin(3theta/2)/sin(theta/2)
                 = 3-4sin²(theta/2) > 2.

But the word has |2-4| of rank4>|4-7| of rank3, while |2-3|=|3-4|=|4-5| has rank1. The triangle inequality for2,3,4 contradicts these inequalities. The checker verifies all required rank equalities and orderings directly.

## Replay and scope

Run `python3 verify.py` (Python standard library and Node.js). Optional `--accelerated` compiles C++17 hot loops. The verifier regenerates both mask sets, checks the degree-eight certificates, exhausts the rank branches, matches the frozen complete record hash, and verifies every terminal word by exact rational and finite-field arithmetic.

No floating-point geometry, Gram certificate, n17 core/forest premise, or unproved circle ceiling is used. The result closes only the h9 cyclic-step2 unique-diameter sector in the exactly-nine-distance n18 branch.
