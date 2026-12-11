# Fourteen hull vertices: the unique step-four three-diameter path

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly three diameter pairs with one of cyclic hull step four.

The complete diameter graph is forced to the single type {(0,4),(0,5),(4,13)}, a path on four vertices. This is a one-type exclusion; it does not close other three-diameter paths or the full h14 branch.

## Why this is exactly one graph

The size-generic rank-nine cap bound gives cyclic span at most10 for any diameter cap. A step-four diameter on fourteen hull sites has a span10 cap. Its two near-full span9 subchords are also diameters. Up to dihedral symmetry, choosing (0,4) forces (0,5) and (4,13). Since there are exactly three diameter pairs, there are no other edges. These form the path13–4–0–5.

The independent Python and JavaScript generators also enumerate the full182-type necessary three-diameter census and identify exactly one type with a step-four diameter. Their chosen representatives differ by a hull rotation; the verifier explicitly compares dihedral canonical forms.

The inherited cap, strict diagonal-sum and ordered-anchor SSS framework is pinned at `bca87e43e3c0fd1560d83345fc525cd314965ecb`, `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `n19-nine-h16-direct2-7-1020/theorem.md`. No earlier population or enumeration result is reused numerically.

## A fresh global off-hull bound eight for the path

Write the diameter path as A–B–C–E, with diameter length Δ, and d<Δ for the second-largest distance. In the displayed representative take A=13,B=4,C=0,E=5. Every diameter edge has cyclic step at least4, so its endpoints are nonadjacent hull vertices. There are five nonextreme sites, and every nondiameter length occurs at least20 times in the counterexample.

Every inactive site has a radius-d disk containing the whole configuration. Strict convexity puts each nonextreme X strictly inside each such disk. Hence X's d-neighbors must be among A,B,C,E, and no d-pair joins two nonextremes.

If |X−A|=d, then X lies in the open ear at B: all hull vertices other than the unique diameter partner B lie in A's radius-d disk, and a nontrivial convex combination of them lies strictly inside. This ear is contained in the triangle formed by B and its two hull neighbors. Similarly, |X−E|=d forces X into the open ear at C.

The open ears at B and C are disjoint, because B,C are nonadjacent. Thus X cannot have A,E both as d-neighbors. Moreover B's ear triangle excludes its two diameter neighbors A,C, so the triangle is contained in B's radius-d disk and its nonvertex points are strictly inside. Hence X cannot have both A,B as d-neighbors. The symmetric argument forbids C,E.

The only possible pairs of d-neighbors are therefore AC,BC,BE. They form a triangle-free graph, so X cannot have three d-neighbors: every three-element choice contains one of the forbidden pairs. Every nonextreme has d-degree at most two, without invoking the general degree-two theorem.

For an AC double neighbor, X belongs to B's ear. Both diameter chords BA and BC have nonadjacent endpoints, so neither A nor C is among B's two hull neighbors. The three consecutive vertices of B's ear triangle lie on the same open AC arc and hence strictly on B's side of line AC. Equal-radius d-circles centered at A,C have at most one intersection in that open half-plane. Thus at most one nonextreme has d-neighbor pair AC. Symmetrically, at most one has pair BE.

For pair BC, put B=(0,0), C=(Δ,0), and A=(x,y) with y>0. Since |A−B|=Δ and A≠C, x²+y²=Δ² and x<Δ. If the two radius-d circles have intersections, they are X_±=(Δ/2,±s), where s²=d²−Δ²/4. The candidate opposite A satisfies

    |X_−−A|²−d² = Δ(Δ−x)+2ys > 0.

This remains strict at tangency s=0. But a nonextreme is diameter-inactive, so its distance to A is at most d. The opposite candidate is impossible, leaving at most one double neighbor of B,C.

There are thus at most three degree-two nonextremes, one for each allowed pair. Among five nonextremes the total d-degree is at most5+3=8, with no off-hull pair double-counted. Hence at least20−8=12 d-pairs are on the hull. This proof applies to the present path directly and does not use a transplanted h15 population or the newer general local degree-two lemma.

## Independent full-mask census and complete grouped closure

Enumerate every entire hull d-edge set of size at least12, including nonmaximal sets. Necessary restrictions are strict diagonal-sum inequalities against each diameter and each other proposed d-edge, diameter-cap rank8/rank9 proper-subchord bounds, and the span9 implications for inactive–inactive d-edges. A noncrossing disjoint d/D pair requires both diagonals to be diameters; a noncrossing disjoint d/d pair requires at least one diameter diagonal. Inactive–inactive d-edges cross every diameter, have diameter-free caps of span at most9, and at span9 force both near-full subchords to d.

Python and separately written JavaScript agree on exactly10,367 full masks. The rank engine has91 hull-pair variables: precisely the three diameters are rank9, each full d-mask rank8, and all other upper bounds7. Missing global hull ranks are allowed. Strict quadrilateral sums are propagated in all ten top-four-rank chambers together with ordered-anchor SSS identifications. Chamber walls lose no configuration because strict inequalities survive a sufficiently small order-preserving palette perturbation into an open chamber, keeping equal ranks equal.

The explicit circle dependency is the published n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). Equal diagonals and an equal opposite-side pair identify a cyclic strict quadrilateral by SSS. Circles merge only across three distinct hull vertices. Blocks of at least10 are excluded using the counterexample theorem, not as general geometric impossibilities.

Grouped propagation fixes mask intersections, permits their unions, filters unsupported masks, and retains both sides of every split. A surviving singleton would be explicitly unresolved. Here all10,367 masks close in all ten chambers in1636 grouped visits, with zero residual rows. There is no terminal search, no node budget and no accepted cutoff.

## Portable replay and separate triangle corollary

Run `python3 verify.py`. It regenerates the182-type census and exact one-type selection, compares the independent mask count, regenerates all10,367 masks and replays the full grouped closure with exact receipt comparison. Only Python's standard library and Node.js are needed. Masks are passed through stdin; no large disk expansion is stored. The Node process has a512MB heap limit and temporary residual files are cleaned.

`triangle-corollary.md` records a separate analytic consequence of the inherited cap-forcing lemma: the diameter triangle was already impossible at h14 and hence absent from the original182-type census. It is explanatory, not an additional newly excluded graph or an added search denominator.

This is an exact classical computational proof, not a Lean formalization, and covers only the unique step-four three-diameter path.
