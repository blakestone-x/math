# Independent review: component charge and global rank bound

**PASS on each of the two exact proofs.** Internal mathematical review, not peer review or kernel verification.

* Component theorem 33c8b60c4122d14c2fb125b68e895bb86245f5cad7c1d247701aef8217d75d2a.
* Global theorem b2c0504c5bb374145b7650555cab486e9a3e7f9445cada9bcb9afd1bc155790f.

## Common forest argument

The disk intersection for the putative cycle contains two different sites and their midpoint strictly inside every disk. The boundary is a Jordan curve. For each defining circle the cut by any other disk is shorter than a semicircle, so their intersection is connected if nonempty. Both cycle neighbors belong to that intersection, giving a positive arc on each circle. No distinct such circles are tangent, since all center distances are positive and strictly below twice the radius. At a point of several simultaneous constraints two positive arcs can meet only at their ends; three positive arcs cannot do so on a simple closed curve. The arcs cover that curve. Counting their ends with multiplicity therefore gives precisely as many junctions as cycle vertices, all exhausted by those vertices. A diameter larger than the radius can have no cycle vertex as either endpoint. At either smooth arc endpoint of this realizing pair the opposite-ray local maximum condition contradicts the two strictly positive projections onto a chord from the arc center to a cycle neighbor. Thus the forest proof applies both in the component theorem and at any realized rank below the diameter in the global theorem.

## Component theorem

The bracketing argument uses that two bracketing sites lie in the closed disk at the proposed other neighbor. If the center differs from the pin, the feasible portion of the pin's circle is a short arc. A bracketing pair in an open semicircle puts the middle target strictly in that disk, impossible. This applies with either an extra low neighbor of the middle target or two low bracketing targets. The two extremes rule in the consecutive-rank transfer then forces the nonleaf core to have degree at most two, and it remains connected whenever nonempty. An isolated edge sends at most two contacts per endpoint. For a star only two extreme leaves can contribute, at most once each, beyond two at the center. With a longer path core, internal vertices exhaust the extremes and bracket all incident leaves. Each end has at most one direct high edge and one through the leaf at the free extreme. Hence at most four per component. At a B pin any middle low target in the selected induced graph would have a low witness distinct from the pin, so its total degree into that graph is at most two. The degree sum gives the stated charge, with the empty case included.

I reconstructed all 28 unordered pairs in the radical example in the basis $1,\sqrt3,\sqrt{4-3\sqrt3/2}$ for squared distances. The counts are exactly $1,6,7$ at the three highest levels; the low edge sends four contacts, and the seven bottom-level edges among these three levels are on six sites. Thus the additive obstruction and sharp leaf coefficient are genuine, without an unbounded-component extremizer claim. The rational star independently gives the strict savings over half the leaf count.

## Global theorem

The previously checked pinned bound gives $3g$ for a high pin because the only larger case forbids extra sites and fixes pin eccentricity at $d$. A high site touching the low set is exposed by its low neighbor's disk and consequently on the hull boundary, so all rays, including a witness at a median target, lie in a common closed semicircle. Distance from the witness strictly increases with angular separation on $[0,\pi]$; both inclusive halves of the ordered targets have at least half the list. This proves the $2g$ improvement at all such sites and all hull boundary sites, including collinear sets.

The cross-incidence disk argument is valid for a single low site or center by direct count. Otherwise the same midpoint argument gives interior. Finitely many singleton constraints cannot cover a missing open boundary interval, so the closed union of positive arcs covers the boundary. Their transitions add at most one extra incidence each, and each singleton constraint contributes at most one regardless of concurrence. Thus the count is at most $j+t$. Adding the forest count $j-c$ to this and the high-high degree bound reconstructs (2) exactly. For $g\ge2$, $gu/2\ge t$; in convex position $u=a$ suffices already for $g=1$. These are single-rank bounds. The proof does not claim the general second-rank result or the sum of a prefix.

Morić–Pritchard, [page 1](https://arxiv.org/pdf/1103.0412#page=1), records the general $2kn$ and convex $kn$ benchmarks. The publisher DOI metadata match the [1987](https://www.sciencedirect.com/science/article/pii/0012365X87900276) and [1985](https://www.sciencedirect.com/science/article/pii/0012365X85901621) papers. No priority judgment is part of this audit.

## Diagnostic

Run python3 -IB independent.py. Besides the eight-site exact check, all nontrivial subsets of a four-by-three integer grid with at least three points and the rational star give 20,345 global profiles and 16,327 consecutive-rank tree profiles, with 217 nontrivial trees. No grid/star tree sent four contacts; the separately checked radical example does. This is finite evidence only.

SHA-256: be22acf30a4304ba18ec8723db84c0e71788542c4cccc2e87b4f40ffd25ad4ac (independent.py), 70c4eb2218082785d26aef7e8efafb8b9641965e605f0012891fdd78251281c8 (independent.txt).

Signed: discovery lane, independent mathematical review, 2026-12-13.
