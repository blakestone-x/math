# Fixed extreme diameter rays and the four-diameter star at fifteen hull sites

**Theorem.** A nineteen-point Erdős–Pach132 counterexample with exactly nine distances and fifteen strict hull vertices cannot have its diameter graph equal to K1,4, a four-edge star.

The proof uses a general geometric strengthening: a diameter center supports at most one double second-distance contact in its ear, regardless of its diameter degree. The scoped computational step is a tiny dual-engine full-mask count. It needs no rank completion or ten-cocircular exclusion.

## 1. Fixed extreme diameter neighbors

Let B be a diameter-active site, D the largest distance, and L its set of diameter neighbors. All members of L lie on the radius-D circle about B and all their mutual distances are at most D.

**Arc claim.** Their rays from B lie in an angular arc of width at most60 degrees. Fix one ray as angle0. Every other ray has its unique representative in[-60,60], because its chord from the fixed neighbor is at most D. Differences of these representatives are at most120 degrees, hence are the minor angular differences. The chord bound applied to each pair then forces every such difference to be at most60 degrees. Thus the actual maximum minus minimum is at most60 degrees. If |L|≥2, its two extreme rays are fixed distinct leaves, independent of any auxiliary point.

Let d<D be the second-largest distance and Q a nonextreme site. No diameter involves Q: strict convexity of a radius-D disk about the other endpoint rules out a nonextreme on its boundary. Therefore |Q-L|≤d for every leaf L. Write q=Q-B, l=L-B. Then

    |q-l|²≤d²<D²=|l|²,

so q·l>|q|²/2>0. Relative to the ray q, all leaf rays consequently have angular representatives in(-90,90). These representatives preserve the order in the fixed short arc (no wrap is possible within the common open halfplane).

For fixed |q|, the squared distance from Q to a leaf ray at angle theta is

    |q|²+D²-2|q|D cos(theta).

It increases strictly with |theta| on[0,90). Its maximum on the finite set of leaf angles occurs at one or both extreme angles, and only those extremes can tie for the maximum. Since every leaf distance is at most d, if Q is at distance d from two leaves, they must be exactly the fixed two extreme leaves of L. A third d-contact to L is impossible.

## 2. General separated-ear strengthening

Suppose the diameter-active strict hull vertices are pairwise nonadjacent in hull order, and deleting any diameter-neighbor set leaves at least three hull vertices. Let k be the number of nonextremes and let t be the number of diameter centers of degree at least two. Then

    number of d-pairs with a nonextreme endpoint ≤ k+min(k,t).

There is no maximum-degree-two hypothesis.

For completeness, deleting any independent set of hull vertices makes precisely the simultaneous cuts along each deleted vertex's two-neighbor chord. None of those immediate neighbors is deleted. The remaining convex polygon is the intersection of the retained halfplanes, and its complement in the original hull is the union of the deleted vertices' mutually disjoint open ears. This includes sets whose members share a hull neighbor. The remaining-three-vertices condition avoids lower-dimensional conventions.

A nonextreme d-neighbor of a center A lies outside the convex hull obtained by deleting A's diameter neighbors, since all retained vertices lie in A's radius-d disk. Hence it belongs to an ear at one diameter neighbor of A. All active ears are disjoint. Every d-neighbor of a fixed Q therefore has the same diameter partner B whose ear contains Q; all of them lie in B's diameter-neighbor set.

Section1 shows that there are at most two such contacts, and a double contact uses B's fixed extreme leaf pair. As neither extreme leaf is a hull neighbor of B, the ear triangle at B lies strictly on B's side of the line through those two leaves. Their radius-d circles have at most one intersection on that side. Thus each of the t branching centers accounts for at most one double-contact Q. All other nonextremes have degree at most one; no d-pair joins two nonextremes because an inactive center's radius-d disk contains the whole set. Summing proves the bound.

This general lemma is purely geometric; it is not a claim that every graph satisfying its hypotheses is realizable.

## 3. Star variant without separation of leaves

Suppose the exact diameter graph is a star with center B and at least two leaves, and no leaf is adjacent to B in strict hull order. The leaves need not be pairwise nonadjacent. Then the off-hull d-pair count is at most k+1 (or k if k=0).

Each leaf has unique diameter partner B. A nonextreme d-contact to a leaf must lie in B's open ear. The triangle of B and its two hull neighbors lies in B's radius-d disk, since neither neighbor is a diameter leaf. Its nonextreme points lie strictly inside, so a leaf-contacting Q cannot also contact B. Outside this ear a nonextreme can contact only B. Within the ear, Section1 permits at most two contacts, and a double contact can only use the fixed extreme leaf pair. Since neither extreme leaf is adjacent to B, the ear is strictly on B's side of their line. The two radius-d circles have at most one intersection there. Thus at most one nonextreme has degree two; every other one has degree at most one.

This strengthens the earlier three-leaf-pair count: the identity of the double-contact pair is fixed globally, rather than selected separately for each Q.

## 4. The unique h15 four-edge star

The inherited nine-rank diameter-cap framework is pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, particularly [`../n19-nine-h16-m1-1020/theorem.md`](../n19-nine-h16-m1-1020/theorem.md) and [`../n19-nine-h16-direct2-7-1020/theorem.md`](../n19-nine-h16-direct2-7-1020/theorem.md).

It forces cyclic diameter step at least five. A step-five diameter has an opposite directed cap of span ten and forces the two near-full diameter chords sharing its respective endpoints. The resulting three edges cannot all belong to a star, regardless of how many further star edges are available. Hence every star edge has cyclic step at least six.

Normalize the center to hull label0. All leaves are among6,7,8,9. Four leaves therefore give the unique graph

    U={(0,6),(0,7),(0,8),(0,9)}.

All leaves are nonadjacent to the center, so the star lemma applies. With four nonextremes, at most five d-pairs are off the hull.

## 5. Exact hull-mask upper bound thirteen

For this fixed U enumerate every full hull d-mask satisfying the inherited necessary crossing and cap restrictions, including nonmaximal masks. In particular: d-edges disjoint from a diameter must satisfy the diagonal-sum crossing restriction; noncrossing disjoint d-edges require a diameter diagonal; proper high-span subchords of diameter caps have their forced top ranks; and inactive d-chords obey the corresponding cap/near-full-subchord rules. These are nine-rank geometric necessities, independent of the circle cap and of nonextreme population.

A streamed Python include/exclude recursion and a separate pure JavaScript recursion give identical counts:

|Minimum hull d-pairs|Compatible full masks|
|---|---:|
|13|183|
|14|0|
|15|0|

Thus a hypothetical configuration has at most13 hull d-pairs. The183 masks are necessary combinatorial survivors only, not claimed geometrically realizable. Adding the off-hull bound gives at most18 d-pairs in the entire configuration, whereas every nondiameter distance in a nineteen-point counterexample must occur at least20 times. This contradiction excludes K1,4.

No budget, floating-point calculation, terminal rank search, or circle-cap assumption is used in this final counting step.

## Replay, scope, and duplicate check

Run `python verify.py`. It reruns the pure JavaScript counts and independently generates the Python masks at all three thresholds, checking183,0,0 exactly. The star census is the explicit four-available-leaves argument above, not an inherited numerical graph list.

Six required files: `theorem.md`, `streamgen.py`, `independent.cjs`, `independent.json`, `verify.py`, `replay.txt`.

The published review tree at commit `e341bc511a417b4cc8540adc7b65b1fd09ac8c72` was checked before this calculation. Its nontruncated geometry subtree `732078d145f2403e1877bf89b4e23522105d4bf3` contains the earlier h15 three-edge star and separated P4 packets, but no n19 h15 four-edge-star packet. This is a new scoped extension, not a rerun of the old three-edge star.

The general contact lemmas are classical proofs; the small mask bound is an exact computational proof. Neither is a Lean formalization. No other four-diameter graph or broader h15 closure is claimed.
