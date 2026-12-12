# Eighteen points, nine distances, and eleven strict hull vertices are impossible

**Theorem.** An18-point counterexample to the two-rare-distance question cannot simultaneously have nine distinct distances and eleven strict hull vertices. The eight-distance h11 case is NOT excluded by this theorem.

## Palette, lens, and hull reduction

There are153 unordered pairs. Hopf–Pannwitz makes the diameter D rare; each of the other eight distances in a counterexample occurs at least19 times. Therefore D occurs exactly once and each nondiameter occurs exactly19 times. Write AB for the unique diameter and d for the second-largest distance. Every other site is diameter-inactive. Both A and B are strict hull vertices.

For an inactive center P, all sites lie in its closed radius-d disk. Every nonextreme site Q is strictly inside that disk by strict convexity, even if Q is in the relative interior of a hull edge. Thus every d-neighbor of a nonextreme must be A or B; nonextreme–nonextreme d pairs are impossible.

There exists an inactive–inactive d pair: otherwise all19 d pairs touch A or B. The16 other sites contribute at most one such pair each, except at most two sites at the intersections of the two radius-d circles. This gives at most18 pairs, a contradiction.

Put M=(A+B)/2 and R²=d²−D²/4. Every inactive point lies in B(M,R), by adding its squared-distance bounds to A and B. Here R>0, since R=0 would force all sixteen distinct inactive sites to coincide at M. Place AB horizontally. A point at distance d from both A and B is exactly M+(0,R) or M−(0,R). Either point uniquely maximizes the corresponding signed vertical coordinate among B(M,R); A and B themselves have vertical coordinate0. Therefore **every common d-neighbor of A,B is an exposed strict hull vertex**. No nonextreme has two d-neighbors. With seven nonextremes, at most7 d-pairs are off the strict hull, and **at least12 of the19 d-pairs lie on the hull**. This exposed-neighbor observation does not need an inactive d-pair and imports no n17 assumption.

Use the classical longest-side cap descent of [Altman1963, Lemmas1–2](https://doi.org/10.1080/00029890.1963.11990057), explained in the [cap-descent packet803](https://github.com/blakestone-x/math/blob/e36cfcb0fcc98269cfb2e0d203b4842b22958b70/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md). A maximal-side cap with nine distance labels has span at most10; a span10 cap forces both near-full span9 subchords to equal its maximum. Since D is unique, both spans of AB are at most9. On11 cyclic hull sites this leaves exactly the four dihedral types **AB=(0,2), AB=(0,3), AB=(0,4), and AB=(0,5)**.

## Complete hull marking census

Both independent generators enumerate all full hull d-edge sets of size at least12, not just maximal sets, using the following necessary conditions.

* Any d-edge disjoint from AB crosses AB. Otherwise the convex-quadrilateral diagonals are at most d but their sum exceeds D+d.
* Disjoint noncrossing d-edges require AB as a diagonal, since their diagonal sum exceeds2d.
* Proper span8 subchords of a diameter cap are d. For D step2, these force(0,3) and(2,10).
* An inactive-inactive d chord crosses AB. Its two caps omit D and have at most eight distance labels, hence span at most9. A span9 cap forces its two near-full span8 subchords to be d.

The bitset/color-bound generator and a separately implemented set-based generator compare their entire output sets. For D steps2,3,4,5 they give34,124,285,415 masks, respectively:858 total. Every surviving mask has exactly12 d-edges; no larger full marking was silently discarded.

## Exhaustive rank9 certificate

Each of the55 hull pairs has an interval of possible integer ranks1 through9. D has rank9, marked d-edges rank8, and other pairs rank at most7. Missing hull ranks are allowed. All10 chambers for the top four increasing lengths are checked. Palette-sum equality boundaries cause no gap: required diagonal inequalities are strict, so a sufficiently small rank-order-preserving palette perturbation preserves them while entering an open chamber. This is a necessary-condition argument, not a realizability claim for the perturbed palette.

Propagation uses strict convex-quadrilateral diagonal sums and ordered-anchor SSS consistency. An ordered pair of equal-length segments and a specified orientation determines one isometry. Triangle matches with equal ordered side lengths are injective and preserve all pairwise ranks. The generic rule is explained in [packet926](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md); the present code uses nine ranks,55 pairs, and no n17 counting premise.

The [scoped circle lemma](circle-lemma.md) forbids an at-most-nine-distance circle block of at least11 sites that contains BOTH unique-diameter endpoints. Equal-diagonal/equal-opposite-side convex quadrilaterals are cyclic trapezoids; blocks sharing three strict vertices merge. Blocks missing either endpoint are not rejected. Its finite-set Kneser proof and parameter check are included, not replaced with the n17 no-nine-circle theorem.

Grouped search forces the intersection of represented full masks and forbids edges outside their union. Filtering and splitting preserve every realization. At a singleton mask, exhaustive branching covers every integer rank in each remaining interval. A fully assigned word is retained for the exact terminal arguments below, never silently rejected as nongeometric. A budget exit is unresolved; the final run has none.

## Exact terminal arguments

### Step2: ten circular anchors and one center

The two terminal chamber occurrences have the same word. The hull site1 is distance d from all ten other hull sites. In cyclic order 2,3,...,10,0, their mutual distances are label |i-j| (labels1 through9); the eighth chord is d. There are exactly12 hull d-pairs.

All ten anchors lie on the circle centered at site1. Let theta be the smaller angular gap corresponding to their common adjacent chord. Circular order forces all nine successive gaps to be theta: a gap 2pi-theta together with the other eight positive gaps would already exceed2pi. Thus 0<9theta<2pi. The strict increase between the eighth and ninth chords forces cos(17theta/4)>0, hence theta<2pi/17. As the eighth chord equals the radius, 2sin(4theta)=1; the preceding bound gives 4theta<8pi/17<pi/2, so theta=pi/24. This handles the major-gap/wrap ambiguity, not merely a guessed regular-polygon embedding.

By the exposed-neighbor lemma, each of the seven nonextremes has at most one d-spoke. Exactly19-12=7 off-hull d-pairs are needed, so every nonextreme must have exactly one d-neighbor among A,B.

Normalize d=1, C=0 and the relevant endpoint at1. Reflection of the anchor arc interchanges its two endpoints, so this handles either A or B. Set zeta=exp(2pi*i/48); the anchors are 1,zeta,...,zeta^9. For any nonextreme Q, its distance from C must be one of chords1 through7; rank8 is forbidden by strictness, and rank9 by unique diameter. If |Q|=|1-zeta^i| and |Q-1|=1, direct subtraction of squared equations gives Q=1-zeta^(+i) or1-zeta^(-i), for1<=i<=7. For every one of these14 candidates, the squared distance to the anchor zeta is absent from all nine squared chord lengths. `arc-terminal.py` checks this with integer coefficient remainders modulo Phi48=x^16-x^8+1. It also checks the exact residual word and12-edge count. Irreducibility of the cyclotomic polynomial turns distinct remainders into distinct actual algebraic numbers. Thus no additional site exists, contradicting the seven required nonextremes.

### Step4: Ptolemy contradictions

Four distinct rank words survive interval propagation. For each,30 convex quadrilaterals have equal diagonals and an equal opposite-side pair. Each such quadrilateral is a cyclic isosceles trapezoid, hence Ptolemy gives

    x_ac*x_bd - x_ab*x_cd - x_ad*x_bc = 0.

Here x_j denotes the positive distance of rank j, normalized x8=d=1; these are lengths, not squared lengths. `ptolemy.py` generates precisely these equations from each word. Exact rational S-polynomial construction and polynomial reduction produce x9=0 for sorted word indices0,1,3, and x2=0 for index2, impossible for positive distances. The respective receipts (number of stored basis rows, processed S-pairs) are(31,19),(31,18),(23,10),(31,18).

Every generated polynomial stays in the ideal of the input equations: only rational scaling, subtraction of monomial multiples, and S-polynomial formation are performed. Therefore the attained single nonzero monomial is enough for contradiction. No completeness assumption about the selected S-pairs, external symbolic algebra package, or floating-point computation is needed. Skipping relatively prime leading-monomial pairs only shortens the search; it cannot invalidate an attained consequence.

### Step5: eight more Ptolemy words

The eight distinct words in step5 likewise each yield30 cyclic-trapezoid Ptolemy equations. In sorted word order the exact rational checker attains monomials x3*x9, x3*x9, x9, x9, 1, 1, x9, x9, respectively. Each is nonzero for positive lengths, so each is a contradiction. The stored-basis/processed-pair receipts are(12,0),(12,0),(25,10),(37,28),(28,16),(28,16),(37,30),(37,30). The small file `ptolemy-words.json` lists all twelve Ptolemy words from steps4 and5, with their sector labels; the verifier compares these full words with the exhaustive output. The step2 arc word is separately fixed and checked in `arc-terminal.py`.

## Final exact ledger

|D step|Full masks|Grouped visits|Terminal cases|Terminal nodes|Max nodes|Word occurrences|Distinct words|Cutoffs|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|2|34|70|2|2|1|2|1|0|
|3|124|170|10|362|39|0|0|0|
|4|285|1,610|347|35,551|2,029|13|4|0|
|5|415|3,298|1,130|2,143,959|116,240|38|8|0|

Totals:858 full masks,5,148 grouped visits,1,489 terminal chamber/mask cases,2,179,874 terminal nodes. Terminal cases involve1,5,76,246 distinct full masks in the four sectors, respectively. All53 complete-word occurrences are among the13 distinct words handled above. Every branch completes below the1,000,000-node safeguard; there are no unresolved cutoffs. The full terminal-record hashes are frozen in `expected.json`. Completed pure JavaScript and native executions agree byte-for-byte on every terminal record in all four sectors; the final assembled accelerated verifier also passes end-to-end.

## Replay and scope

Run `python3 verify.py` with Python3 and Node.js. It regenerates all masks, compares independently generated full sets, exhausts all rank branches, compares full-record hashes and receipts, then applies the exact terminal arguments. Optional `--accelerated` builds the C++17 interval/SSS/circle hot loops. Native arrays use11 vertices,55 pairs,121 ordered image slots, and10 rank slots(0–9). The default pure JavaScript implements the rules separately; complete-record comparison is stronger than aggregate agreement. No third-party Python package is needed. For a quick standalone check of all twelve listed Ptolemy words, run `python3 ptolemy.py`.

No external data, floating-point geometry, Gram step, global diameter forest, nine-point-core input, or n17 circle ceiling is used. The result excludes exactly-nine-distance18-point counterexamples with11 strict hull vertices. It does not exclude the eight-distance h11 case or prove the unrestricted18-point theorem. This is a classical exact finite certificate, not a Lean formalization.
