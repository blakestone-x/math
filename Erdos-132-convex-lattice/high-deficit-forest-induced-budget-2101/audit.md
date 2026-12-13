# Independent internal mathematical review, 2101: FINAL PASS, all four gates

Signed by the independent rectangle-audit worker, 2026-12-13 UTC. Reviewed the frozen six-file angular-rank-powers-0640/induced_budget_v1 with SHA-line aggregate 5339da9e2ef9fcba731ad14d12db44271b9cd79d75850e5fac6e3d9060005fc1. Digests:
15198cae5825259b34f61958c87652e7120f8b039efffcf2c1bc6d31c9c78e74  checks.md
5e6258afa6e676b1a587a888cbcc77a9b377c2d0d9edc2be251050673acc3268  consequences.md
10776d620a9735593a386f7583c5dd9d3519047cf3c5739342b117d686b5e551  geometry.md
1858ff960ffaa72e1fc4ad31a22957a55306735effb94d20e2a86ec6dcc8c1e8  replay.txt
15e1578f7e8c7f8209c97f16691b8e8d801283a2d4a31682efce8bc1f8dd4d06  theorem.md
622a27af1da836ff81b8b3a817ab158ca08f4348c8916653e7f16bc8f4aa0ca8  verify.py

## A. Population inequality: PASS

I checked the underlying 1964 half-period and active-unit mark arguments: the row/column order is on the full list, not on the compressed path, so a long run contributes its actual last or first leaf as turn endpoint and never a fictitious extra rank. Starting just beyond Z indeed puts the two coordinate ranges in disjoint blocks partitioning the active vertices; matching size is additive across those blocks of nontrivial components. In particular at a folded single t=3 component the middle diameter is a side, not a leg; t=1 and t=2 single-component closures are separately counted.

Geometry: the small hypotheses are precisely p<=delta<1, D<sqrt(2), x<=1. A common unit disk clips the D-circle in a short arc and is strict on its interior; for J, I read "within one of P,Q" as within unit distance of both (the subsequent diameter-mate cases are the complement). Its strictly covering estimate at any extra Q-mate follows by the forced inward rotation of QV, giving the exact negative term -2yt sin((alpha+beta)/2). The surviving centers not covered by a seam have a step witness: if all their mates are leaves, an active nonmate is within one of both endpoints of the step's full diameter, and the further-mate bound is strict by D<phi. Positive connected feasible arcs and strict center exposure preclude triple tightness. The seam leaf exclusion uses 2b*<H+A*, so includes delta=p. At a selected seam (5) forces every possible unit at U strictly between the two mates, forbidding both active and cut contacts (and H>1 forbids all). A lone star with a selected seam also bars E doubles touching U: D^2(2-D)>1 for 1<D<sqrt(2)<phi. Cuts on that star separate all leaves from the center, lose the active leaf pair and off-cut U/leaf doubles, and have at most four contacts total, two unavailable if selected. The a=2 saturation count from 1930 §1 requires no lower-order assumption.

At an ordinary jump, the step witness R_P excludes tilt toward Q even when PQ=D, since UQ<=1. For facing selected pivots the other mate is on the prohibited side, so it rules out the corresponding ordinary double. Opposed supported tilts give separation at least 2-D>d by (2-D)^2-d^2>=2(D-1)^2. For adjacent selected pivots the loss in horizontal separation is <(D-1)^2/3 whereas 2-D-d>(D-1)^2. This checks both strict exclusions independent of matching size. Occupied jumps have the two monotone lists, with supports restricted to four actual extreme positions by crossing; a cut blocks both opposed E doubles. At a vacant jump, if both selected endpoints are on the same leg, each of the two possible ordinary doubles touches one of them, paying the second loss. At an occupied jump the two lost contact positions are distinct. One star pivot can debit each facing arm, but each debit is against that arm's own allowance.

Finally the link graph is a step-3 subgraph of the integers; every interior linkless or linked component with a loose end is paid by its own blocked turns. If an unblocked component begins at r, its predecessor is a pendant center: r=2 uses the terminal leaf, and otherwise degree two forces a turn touching r, a loose end or a link to the left. Reflection gives the last successor. The L first predecessors plus that last successor are distinct, pairwise nonadjacent and carry private leaves; hence rho_j>=L+1. Together with the induced path matching t<=3rho_j this proves (1).

## B. Excess inequality and extreme profile: PASS

L+1 such pendant centers use at most the two end pivots for free. Equality R-a=1 forces all centers used; disjoint step-3 spans then concatenate at common bracket centers. For a bracket separation 2+3m one may add m spine edges at offsets 2+3k from the first center, leaving the necessary one-vertex buffers to both. Hence R<=3rho_j for a positive component. Combining one loss per positive component with N>=n+1 gives a+2i<=4rho-2. At W=4rho-2 there is exactly one positive component, an isolated edge. A neutral one with R=a=4r requires t=3r, k=L=r-1. A linked span would allow an additional edge at offset 2, and any pendant at 3s would permit that pendant plus r disjoint buffered spine edges. Thus all L singleton profitable positions are at the r-1 positive internal multiples of 3, needing 2(r-1) distinct nonterminal pendant centers. This rules out r>1. The stated profile is necessary only.

## C. rho<=3 application: PASS

In 1957 B, W=n-|B| and the cut is exactly a unit inside B, with inclusive W+32 floor(W/2)-3. At W=10,9 these are 167,134. In the no-cut case, a>=3 and two inactive sites suffice for 1937 (1) (both site conditions hold at the stated thresholds except the separately counted a=2 branch). The result 6a-1+i<=6W-1 gives 59,53. No prescribed second rare rank is warranted for the cut implication.

## D. All high-deficit forests: PASS conditional on published 2090

The actual 2090 hypotheses are induced matching at least four, forest, delta>=p, N>n; its nonnegative component excess yields the required other rare length. This is separate from A–C and asserts nothing about cycles or the low-deficit regime.

The frozen Python replay byte-matched under python3 -IB. Independent supplemental DP (independent.py) uses interval end states for the matching, different from the author's conflict graph recursion, and evaluates the full blocked-turn score rather than the relaxed allowance. It merges equivalent histories across 1,177,343,805,401,770 decorated/selected words through t=35, checking the core score, positive-cost and neutral-extreme implications. This finite diagnostic is not the proof and does not assert planar realization.
