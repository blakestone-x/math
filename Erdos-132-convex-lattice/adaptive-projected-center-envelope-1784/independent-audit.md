# Independent audit of the adaptive center-pair telescope

**Verdict: PASS on the stated standalone radial lemma and union lower envelope.** This does not itself supply a rare-distance estimate or verify a later transfer. Independent internal review, 13 December 2026.

* theorem.md SHA-256 0f126193494dcc450c6c6502a98958c245f97e3cf5efda46b4702535b7242cfa
* verify.py SHA-256 9cac09aaa2c613ccba592a3e37e25680798aa5065a5cbbbc17c3c9da3bba5860
* replay.txt SHA-256 0a602deb01e52ba5e50403051611a91b7cceb827f1b08aaca84ab96c59c0f77e

Isolated Python output matched the last hash; the supplied exact ledger includes 1,137 transition ties. My separate independent.py, SHA-256 b8e5f909f0911dd91b6fa8bd31785499d173724fef0b1fd15fc20dbfd8027d0d, uses seven rational non-cardinal rotations, differing center multiplicities, off-site input center, three radial bins and two trim levels. It counts 189,702 trimmed and 93,422 retained opposite-center ordered overlaps and 3,352 double curves through site pairs, grouping **all** pulled centers of a fixed length before checking the two-curve cap. A one-center check is included. These diagnostics do not establish asymptotic powers.

## Incidence and pin inputs

I checked [Guth–Katz Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5) on equal positive distances of ordered pairs in an arbitrary finite planar set and [Sharir–Zahl Theorem 1.3, Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13). Circles lie in the projective 3-dimensional coefficient space spanned by $x^2+y^2,x,y,1$. They have degree 2 and no common component after coincident positive-radius copies are combined. At each integer weight level, the incidence bound for $b$ curves and $m$ sites has powers $(2/3,2/3)$ and $(6/11,9/11+\varepsilon)$ and linear terms. Summing by Hölder over at most $R$ layers of total count $W$ gives $R^{1/3}$ and $R^{2/11}$, with $W^\varepsilon\le n^{3\varepsilon}$.

The independent pin statement of [1752 §2](https://github.com/blakestone-x/math/blob/3c5ccb8e7d91c9d4f63826524d9df4c7879f3fbf/Erdos-132-convex-lattice/terminal-rich-shell-class-overlaps-1752/theorem.md) needs only $f\le n^2$, relative mass $n^{-o(1)}$, the union cap and the distance list of $P$. In a dyadic high-multiplicity layer $V$ carrying subpolynomial fraction of full mass, write $B_i=D_i\cap V$. Cauchy on the $B_i$ gives $\sum |B_i|^2\ge fm^2n^{-o(1)}$. The uniform multiplicity scale implies that $|V|n^{-o(1)}$ points retain subpolynomial relative density in their incident frames. Distinct pairs co-occurring in a frame have at most $n$ distances, hence by the quadruple bound at most $\sqrt{n|V|^3}\,n^{o(1)}$ such pairs, plus diagonals. One of those good points has at most $\sqrt{n|V|}\,n^{o(1)}$ partners. Pin it and restrict to $V$, giving the stated count and union estimates. The argument uses no original parameter restrictions of 1752's marked case; no nonzero displacement bound is needed for the pin.

## Radial alternative

Use distinct radii, deleting repetitions if necessary. At each stage keep a whole multiplicity bin before new restrictions. A subpolynomial fraction of incidence mass retains the frame-count exponent, since each individual mass is at most $m$. The common input center, positive-radius list and occupancies do not change. At normalized center $z$ and image $y\ne z$ the input points for different frames are all distinct: equality would determine the inverse direct isometry on two points. Thus at most $\min(n^{c+o(1)},2H)$ frames can contribute at that site and center. Their ordered overlap sum, including diagonals, is $O(fm n^{\min(c,\tau)+o(1)})$, negligible against (6) since $a-U\ge\Lambda+U$ and (5) is strict.

For different fixed centers $z,z'$, the possible pulled centers $h_i^{-1}z'$ are distinct on one nondegenerate circle about $u$. Each possible incidence curve has one of at most $m/H$ listed radii, and two sites determine a bisector meeting the pulled-center circle in at most two points. Each such center fixes the radius. Distinct incidence curves intersect at most twice. In the crossing argument remove one cyclic arc per nonempty circle, including a loop for a singleton and one of two arcs for a two-point circle. Each edge pair now has multiplicity at most two, and local perturbations cost at most a constant per pair of intersecting circles. This proves (8) via the simple crossing lemma; equal radii are not being assumed. For any fixed frame pair the preimage map on common images is injective, and for a given pulled center only the second frame needs to be charged with multiplicity $n^{c+o(1)}$.

Multiplying by the number of center pairs and comparing to (6) gives relative exponents
$$
 (1+3U-c-2\tau)/3,\quad U-c,\quad U-\tau.
$$
**Equality** $\min(c,\tau)=\Lambda+U/2$ belongs to the contradiction branch: even then the first numerator is at most $1+3U/2-3\Lambda<0$. The other two are strictly negative by (3). Thus the complementary case has a strict inequality before pinning. A further pin retains exponent at least $a-U\ge\Lambda+U$, halves the union exponent and cannot increase any individual center multiplicity. Consequently a newly selected bin has $c'\le c$, proving strict propagation. The finite subsequence choices do not require a uniform gap for infinitely many stages. If $E=0$, the initial invariant already holds at the terminal scale.

## Independent terminal trim

For the $Z$ distinct normalized centers, their own positive ordered-distance counts satisfy $\sum N(t)^2\ll Z^3\log(2Z)$ with **no distance-list restriction on these centers**. Discarding distances of count greater than $Z n^{U+\delta}$ removes at most $Z^2 n^{-U-\delta+o(1)}$ ordered center pairs, each charged at most $mn^{2c+o(1)}$. Their total is lower than (6) by a power $\delta$. This is a trim on center distances, not on distances in $P$ or on the radial list. A singleton center already contradicts the same-center comparison.

Among retained pairs, fixing $b\ne u$ fixes the positive distance $|b-u|$. Each permissible ordered center pair determines at most one first frame because it specifies images of $u,b$, then allows at most $n^{c+o(1)}$ choices of the second frame. A fixed radius is counted once per index pair. Thus $R\le n^{a+U+\delta+o(1)}$ and $W\le f^2m/H\le n^3$ eventually by $a\le A<1$. Each common image gives a pulled incidence, with injectivity within its ordered frame pair. Subtracting the overlap exponent $2a+1-U$ in the four terms, scaling by $3,11,1,1$, yields
$$
 1-a-2\tau+4U+\delta,\quad
 4-2a-9\tau+13U+2\delta+33\varepsilon,\quad
 2U+\delta-a,\quad U-\tau.
$$
Inserting the lower bound on $a$ gives exactly (9). Its parameters can be chosen in advance from the strict gaps in (3), with finitely many pins. This establishes the radial lemma without (1).

## Return to arbitrary frames

Failure of the lower bound permits a fixed $E$ strictly below all four barriers since relative average size excludes a negative limiting exponent. Then $\Lambda>A/2>E$, $\Lambda>4/11$ and $3\Lambda>1+3E/2$. Consequently $T$ slightly below $\Lambda$ satisfies every inequality of (10). Two distinct direct isometries agree on at most one input point. Thus pair counting among frozen classes gives $I^2/r\le I+(I/n^T)^2$, so $I\le2r$ because $A<2T$. Uniform $o(dm)$ in (1) is applied **before** subpolynomial mass losses; also $1=o(dm)$. Hence the removal of heavy sites and center images is legitimate.

Unmarked incidences of substantial mass would cap all inverse classes after one pin. Further pins preserve the cap. For fixed $i,j,k$, pulling an overlap pair back to $P$ uses the conjugate $h_k^{-1}h_i h_j^{-1}h_k$. A nontrivial translation costs at most $mn^{-\beta}$ possible inputs. For a rotation about $w$, the conjugates have the same linear part (planar direct rotations commute); different inverse centers $h_k^{-1}w$ give outputs differing by a nonzero fixed translation, while equal inverse centers have multiplicity at most $n^T$. Cauchy on common inputs gives the 1752 motion inequality $n^{-2U-o(1)}\ll n^T/f+n^{-\beta/2}$, impossible by the chosen stage and $T<\Lambda$. No marked-case restriction from that earlier theorem is imported.

Assign each remaining marked incidence to one witness. In a common dyadic occupancy layer the preimage rows have total size $rm n^{-o(1)}$ and count at most $2r$. Cauchy on the input sites gives one row meeting all rows with aggregate mass $rm n^{-o(1)}$. Intersect with it and unite rows within each frame: because of unique assignment, no mass is lost to double counting. The resulting sets lie on a common system of input circles of the chosen row's center. Occupancy exponents at either endpoint $T\le\tau\le G$ suffice: (10) supplies strict lower conditions and $G<A-E$ the strict upper one. If $G\le T$ no marked witnesses occur. This completes the contradiction and verifies (2).
