# Separating-palette rarity at twenty-two sites

A realized length of \(n\) distinct planar sites is **rare** if it occurs on at most \(n\) unordered pairs. A partition of the sites is **separating** if there are at least two nonempty parts, some part has at least two sites, and no realized length occurs both within one part and across two parts. This condition does not require geometric separation.

**Theorem.** Every set of twenty-two distinct planar sites admitting a separating partition determines two distinct rare lengths.

The proof treats this partition class only. It makes no claim for the unrestricted twenty-two-site problem, or for other sizes by deletion.

## 1. Global and part-pair budgets

Suppose there are fewer than two rare lengths. By [2199][forest] the global diameter graph is a forest; its length \(D\) is rare, and every other realized length occurs at least 23 times. [1930][unique] excludes a unique diameter pair. There are therefore at least two such pairs, and eleven lengths would use at least \(2+10\cdot23=232>\binom{22}{2}\) pairs. Thus there are at most ten lengths.

Let \(t\) be the largest part size and \(M\) be the total number of internal pairs. An internal length contributes its *whole* multiplicity to \(M\), by separation. For a fixed part-size cap the sum of binomial pair counts is maximized by filling as many parts as possible to that cap and using one remainder. Indeed, moving a site from the smaller of two nonfull parts to the larger increases the sum, omitting the smaller part if it empties. At \(t=6,\ldots,16\) the maxima of \(M\) are respectively
\[
 51,\ 63,\ 71,\ 78,\ 91,\ 110,\ 111,\ 114,\ 119,\ 126,\ 135.
\]
The [cluster theorem 2538, §1][cluster] excludes \(t\le5\).

There are at least two sites outside a largest part. Otherwise each across length occurs on at most 21 pairs, so all across pairs must have length \(D\). The 21 other sites are on one radius-\(D\) circle, with every chord at most \(D\). Each minor angular separation is at most \(\pi/3\). Unwrap from any one ray into \([-\pi/3,\pi/3]\); the span is less than \(\pi\), so the two extremes show that the span is at most \(\pi/3\). From one extreme the other 20 vertices determine 20 distinct chord lengths, contradicting the ten-length bound.

If \(t\ge14\), [Amit–Claude v3, Theorem 28][ac] gives \(g(6)=13\), where \(g(k)\) is the largest planar cardinality with at most \(k\) distances. There are at least seven internal lengths. Two distinct outside centers using at most two across radii each could see at most \(2\cdot2^2=8\) common sites, by the circle-intersection bound. There must therefore be at least three across lengths. At most ten total forces exactly seven internal and three across. [Amit–Claude v3, Theorem 1][ac] gives \(g(7)=16\). But at \(t=14,15,16\) the displayed maxima are all below \(1+6\cdot23=139\), which is required for seven internal lengths even if one is \(D\). At \(t=13\), \(g(5)=12\) from [Theorem 28][ac] requires at least six internal lengths, costing at least \(1+5\cdot23=116>114\). This excludes \(t\ge13\).

For \(10\le t\le12\), the bound \(g(4)=9\) of Erdős–Fishburn, recorded in [2540, §1][middle], requires at least five internal lengths. Since all three maxima are below \(5\cdot23=115\), there are exactly five, including \(D\); any largest part realizes all five. They cost at least \(1+4\cdot23=93\), which already rules out \(t=10\). In either remaining case \(t=11,12\), the four eleven-site and unique twelve-site five-distance types are given in [Amit–Claude v3, Theorem 28][ac]. The regular eleven-gon would have a global diameter cycle. As shown by the explicit lattice models of [2591, §2][prior], the three other eleven-site types and the twelve-site type all fix the entire internal squared palette, in one common scale, to
\[
  1,\ 3,\ 4,\ 7,\ 9.
\]
The three-ray test in [2591, §2][prior] is a degree bound within each part and is independent of the ambient cardinality: at length \(2\), any three rays would require \(512+2abc-8(a^2+b^2+c^2)=0\) with \(a,b,c\in\{7,5,4,1,-1\}\), and none do. Therefore the realized length \(2\ne D=3\) has at most 22 pairs globally, a contradiction. These are uses of the earlier palette and degree lemmas, not a deduction from the twenty-one-site theorem.

## 2. Seven, eight or nine sites in a largest part

The classifications \(g(2)=5, g(3)=7\) and their extremizers are given in [2540, §1][middle], citing Erdős–Fishburn. When \(t=7\), at least three internal lengths are required and \(M\le63<3\cdot23\), so there are exactly three including \(D\). A regular heptagon has a diameter cycle; the seven-site part must therefore be a centered regular hexagon, fixing the common internal squared palette \(1,3,4\). When \(t=9\), at least four internal lengths are required and \(M\le78<4\cdot23\), giving exactly four including \(D\). The forest condition in [2540, §1][middle] forces its type \(B\), fixing the common internal squared palette \(1,3,4,7\). In both cases the corresponding three-ray test in that section applies to every part: it makes the length \(\sqrt3\) or \(2\), respectively, rare in the full set. Each is realized and differs from \(D\).

At \(t=8\) there are at least four internal lengths; \(M\le71<4\cdot23\) forces exactly four including \(D\). The three other lengths and two diameter pairs cost at least \(3\cdot23+2=71\). Equality in the cap bound forces the profile \((8,8,6)\); this also follows by moving one site between any two nonfull parts. Each eight-site part realizes all four lengths, so each has exactly one diameter pair, and the six-site part has none.

Delete a diameter endpoint \(P\) from either eight-site part. Seven sites remain with the three old lengths, by \(g(2)=5\). They are a regular heptagon or a centered regular hexagon. The heptagon is impossible by the following general fact.

**Odd-polygon extension lemma.** Let a nondegenerate regular \((2k+1)\)-gon, \(k\ge2\), have unit circumradius. A further point cannot have exactly one contact distance larger than the polygon diameter and its remaining \(2k\) contact distances all in the \(k\) old lengths. The further point is not the center, since its contacts do not all coincide. Circles about two distinct centers intersect at most twice, so each of the \(k\) old lengths must be used twice. Each duplicated pair is reflected across the line through the circle center and the further point. The sum of the polygon vertices is zero; hence the exceptional vertex lies on that line. Rotate it to \((1,0)\) and write the further point as \((s,0)\). For \(c_j=\cos(2\pi j/(2k+1))\), \(1\le j\le k\), the sets of squared old and repeated contact lengths are
\[
 \{2-2c_j\}_{j=1}^k,\qquad \{s^2+1-2s c_j\}_{j=1}^k .
\]
These sets are equal. Their ranges have ratio \(|s|\), so \(|s|=1\). Summing, using \(\sum c_j=-1/2\), gives \(2k+1=2k+s\). Thus \(s=1\), identifying the further point with an existing vertex, impossible. This proves the lemma. The analogue for \(k=4\) occurs in [2591, §3][prior].

In the centered hexagon normalize the minimum to \(1\); its largest old length is \(L=2\), on exactly three old pairs. If at least four old sites were at length \(L\) from \(P\), they would lie on a radius-\(L\) circle with pairwise chords at most \(L\). The same unwrapping argument as in §1 puts them in an arc of span at most \(\pi/3\). Consecutive among four rays, some gap is at most \(\pi/9\), giving a chord at most \(2L\sin(\pi/18)<L/2=1\), since \(\sin u<u\) for \(u>0\) and \(\pi<22/7<9/2\). This contradicts the old minimum. Thus each eight-site part contributes at most six \(L\)-pairs. The remaining six-site part either has no \(L\)-pair, or has diameter \(L\) and contributes at most six such pairs by the planar diameter bound (also a consequence of the diameter-graph description in [2199, §1][forest]). The same \(L\) applies to both eight-site parts because they use the whole common internal palette. At most 18 pairs overall make \(L\ne D\) rare, as required.

## 3. Six sites in a largest part

Now \(g(2)=5\) requires at least three internal lengths and \(M\le51<3\cdot23\) forces exactly three including \(D\), and each six-site part sees all three. Each such part has at least two \(D\)-pairs: otherwise removing either endpoint of its unique \(D\)-pair would give two regular pentagons by the two-distance classification. They would share four points; three of these fix the circle and one shared vertex fixes the regular pentagon on it. This would identify the two deleted endpoints.

For exactly \(z=1,2,3\) six-site parts use cap five for the others; the bounds on \(M\) are respectively \(45,50,51\). Subtracting \(2z\) leaves \(43,46,45\), and the two nondiameter internal lengths require at least 46 pairs. Equality forces the profile \((6,6,5,5)\), with two \(D\)-pairs in each six-site part and none in either five-site part. The latter are regular pentagons, so the two old lengths are their side and diagonal.

Consider one of the six-site parts.

* **Incident diameter pairs.** Delete their common endpoint \(P\), leaving a regular pentagon. Normalize its circumradius to one. The center is not \(P\), since exactly two contacts of \(P\) have length \(D\). The two contacts at \(D\) lie on a nonaxial reflected pair about the center–\(P\) line. If there are two reflected points of the pentagon, the reflection takes the full pentagon to itself and fixes its unique axial vertex. Rotate that vertex to \((1,0)\) and write \(P=(s,0)\). If \(s<0\) the axial vertex is farthest, uniquely, impossible. If \(s>0\) the axial contact is strictly shorter than the nearer off-axis pair, which in turn is strictly shorter than the farther pair at \(D\). Let the old squared side and diagonal be \(A=2-2\cos(2\pi/5)\) and \(B\), respectively. Necessarily the axial contact has square \(A\), and the nearer pair square \(B\). Subtraction gives \(B-A=As\). For the golden ratio \(\phi=(1+\sqrt5)/2\) the ratio \(B/A=\phi^2\) implies \(s=\phi\). The axial square is then \((\phi-1)^2<1<A\), a contradiction.
* **Disjoint diameter pairs.** Choose exactly one endpoint from each pair and keep the two other sites. The resulting four sites have only the side and diagonal lengths of a regular pentagon. We show below that any such four sites lie in a regular pentagon. Two neighboring endpoint choices have three common noncollinear sites, so their pentagons coincide. The four choices form a connected square by individual endpoint changes, and their union contains all six sites. They cannot all lie in that pentagon.

**Four-site pentagon lemma.** Scale the squared side to \(S=1\) and squared diagonal to \(T=(3+\sqrt5)/2\). Choose a non-equilateral triangle among the four sites: four planar sites cannot all be equidistant. A triangle with sides in this palette is of type \(S,S,T\) or \(S,T,T\) when stated in squares, and both types are realized by the regular pentagon. The lengths are \(1\) and \(\phi<2\), so strict triangle inequality gives noncollinearity. At the anchor incident to its two equal sides, take the two independent anchor differences as basis. The squared lengths of those basis vectors are \(A,C\), the third squared anchor distance is \(E\), and their Gram cross entry is \(B=(A+C-E)/2\). For each triple of possible squared contacts \(a,b,c\in\{S,T\}\) from the new site, its displacement coordinates \(x,y\) solve
\[
 \begin{pmatrix}A&B\\B&C\end{pmatrix}\binom{x}{y}
  =\binom{(A+a-b)/2}{(C+a-c)/2}.
\]
Accept only when \(Ax^2+2Bxy+Cy^2=a\). The exhaustive eight triples in each type are tested in \(\mathbb Q(\sqrt5)\) by [verify.py](verify.py); with \(0=S,1=T\), only \(101,110\) in the first type and \(001,010\) in the second are accepted. The two omitted positions of the original pentagon already realize two distinct feasible triples, because the linear system would otherwise make two positions equal. Hence the accepted points are exactly those original positions. This proves the lemma and excludes \(t=6\).

All possible greatest part sizes have now been excluded under failure.

## Reproduction and scope

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). It checks the integer size budgets and exceptional profiles, the exact two-case pentagon extension, and the lattice and Gram calculations used above. The cited few-distance classifications are inputs, not re-proved here. No claim of external peer review, mathematical priority, or unrestricted Erdős–Pach #132 resolution is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[unique]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[cluster]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/5556394e5691ad9a95387971e5182cd1bd596e84/Erdos-132-convex-lattice/twentyone-separating-exclusion-2591/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
