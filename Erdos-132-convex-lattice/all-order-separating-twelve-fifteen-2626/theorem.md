# Separating partitions whose largest part has twelve to fifteen sites

A length of \(n\) distinct planar sites is **rare** if at most \(n\) unordered pairs realize it. A partition is **separating** if it has at least two nonempty parts, some part is nonsingleton, and the realized lengths occurring within parts and across distinct parts are disjoint.

**Theorem.** At any order, if a separating partition of a planar point set has largest part of size \(12,13,14\), or \(15\), the set has two distinct rare lengths.

Only those largest-part sizes are asserted here. No geometric separation by lines is assumed. The result does not address nonseparating configurations or resolve Erdős–Pach #132 in general.

## 1. Counting and a palette test

Under failure the [diameter-forest theorem 2199][forest] gives a rare diameter \(D\), with every other length realized on at least \(n+1\) pairs. If \(D\) occurred across parts, the maximum internal length would be distinct from \(D\) and be diametral in every part realizing it. The planar diameter bound, obtained also from the graph description in [2199, §1][forest], would make it rare. Hence all diameter pairs are internal. Every internal length contributes its full multiplicity internally.

Let \(s\) be the largest part size and \(M\) the total number of internal pairs. We have \(M\le(s-1)n/2\). The known bounds \(g(4)=9\) (Erdős–Fishburn, as in [2540, §1][middle]) and \(g(5)=12,g(6)=13\) (Erdős–Fishburn and Wei, as in [Amit–Claude v3, Theorem 28][ac]) require at least five internal lengths for \(s=12\), at least six for \(s=13\), and at least seven for \(s=14,15\). Combining \(M\le(s-1)n/2\) with the \(n+1\) cost of every nondiameter length forces the number of internal lengths to be five or six for \(s=12\), exactly six for \(s=13\), exactly seven for \(s=14,15\).

We use the following test with a common complete internal squared palette \(\Lambda\). Choose a realized squared radius \(R<\max\Lambda=D^2\). Between rays from any one site to neighbors in its part at length \(\sqrt R\), the cosine rule gives numerators \(2R-\lambda\) over \(2R\) for \(\lambda\in\Lambda\). Denote three such numerators by \(a,b,c\). Three rays require zero determinant of their planar Gram matrix:
\[
  (2R)^3+2abc-2R(a^2+b^2+c^2)=0.
\]
If no such triple exists, the radius has degree at most two in every part. Then its total within-part multiplicity is at most \(n\), and separation excludes across pairs at that radius. This yields the second rare length. In the tests one may ignore proposed cosines outside \([-1,1]\), or conservatively keep them.

## 2. Largest part twelve

If there are exactly five internal lengths, a twelve-site part uses all five. The unique type of [Shinohara][shino], also certified by [Amit–Claude, Theorem 28][ac], has normalized common squared palette
\[
 \Lambda_0=\{1,3,4,7,9\}
\]
as in [2591, §2][prior]. The above test at squared radius \(4\) has no zero in its 125 combinations, giving rarity at length \(2\).

Now suppose there are six internal lengths. The five nondiameter lengths require at least \(5(n+1)\) internal pairs. Each part with \(u\le11\) contributes at most \(\binom u2\le5u\); a twelve-site part with at least six \(D\)-pairs would likewise contribute at most \(66-6=60\). Hence there is a twelve-site part with **at most five** \(D\)-pairs.

### A. The selected part uses six lengths

Take the primary exact enumeration underlying [Amit–Claude v3, Theorem 28][ac] at pinned [commit \(c2b14bc8c617fbcb1ef8eea993b1185acc4d5642\)][commit]. The [pattern data][patterns], [solution data][sols], and [exact replay routine][fewdist] have Git-blob identities \(\texttt{b49a49d183e5d6a8187af99674c472ea651765d8}\), \(\texttt{1846a0723a220a7f1db69ff42a62055ca57402cb}\), and \(\texttt{0beea0805d687670e8ecae5c9e04b10ac6771131}\), respectively. The optional upstream mode in our [verifier](verify.py) authenticates those exact files and performs the 12-site part of their [six-distance growth routine][six]: it places every one of the 282 real ten-site cores from their Propositions 5–6, grows exact two-site extensions under the six-length budget as in Theorem 28, and counts all fourteen resulting twelve-site six-distance similarity types. This uses their completeness theorem and tested exact growth routine, not numerical matching of pictures or a new proof of the catalog. Every twelve-site six-distance set has one of the ten-site cores because every one of its ten-site subsets has at most six lengths.

For each embedded set the replay counts its exact largest squared length's pairs. The types with at most five \(D\)-pairs have exactly these possible normalized palette shapes:
\[
 \{1,3,4,7,9,12\},\qquad \{1,3,4,7,9,13\},\qquad
 \{1,T,2T,3T,4T-1,4T\},\quad T=2+\sqrt3 .
\]
The third is an equivalent scaling of the regular twelve-gon with center and one rim vertex removed: after division by \(T\) its palette is
\[
 \{2-\sqrt3,\ 1,\ 2,\ 3,\ 2+\sqrt3,\ 4\}.
\]
The other circular catalog types have too many diameter pairs for the budget: a regular twelve-gon has six, and the regular thirteen-gon minus a vertex and the regular eleven-gon with center each have eleven. We only use the three palettes above, since the selected part uses every internal length.

The Gram test is nonzero at squared radius \(9\) for either rational palette, and at squared radius \(2\) for the third palette in the center normalization. Each computation tests 216 triples exactly. The rare length obtained is not the diameter.

### B. The selected part uses five lengths

The same unique size-twelve type fixes the five squared lengths \(\Lambda_0\). The six-length common internal palette is \(\Lambda_0\cup\{z\}\), with \(z>0\) distinct from those five, potentially on either side of \(9\). It is not assumed that the selected part realizes the full internal palette in this case.

The radius 2 (squared radius 4, always distinct from the full diameter) has cosine numerators in \(C\cup\{x\}\), with \(C=\{7,5,4,1,-1\}\), \(x=8-z\), and cosine denominator 8. A triple using no \(x\) has nonzero Gram determinant by the five-label test. If \(z>16\) it cannot occur between two radius-2 neighbors, so that test already suffices. Otherwise a zero involving \(x\) forces exactly one of the following forms:
\[
 \begin{array}{ll}
 x=(bc\pm\sqrt{(64-b^2)(64-c^2)})/8 &\text{for }b,c\in C,\ \text{one }x,\\
 x=\pm2\sqrt{8+c} &\text{for }c\in C,\ \text{two }x,\\
 x=8 \text{ or } x=-4 &\text{for three }x.
 \end{array}
\]
These follow by solving \(512+2abc-8(a^2+b^2+c^2)=0\) with the indicated repeated variables; in the last case it factors as \(2(x-8)^2(x+4)\). The exhaustive exact values \(z=8-x\), retaining only \(0<z\le16\) distinct from the original five and removing duplicates, are 34 quadratic-number-field values. For 33 of them the verifier exhibits by finite search a radius in the augmented palette strictly below its maximum with no possible zero Gram determinant. All coefficient comparisons, including positivity and the permissible cosine range, use exact quadratic signs.

The only exception is \(z=8-4\sqrt3\). For this palette a small exact triangle atlas proves that length \(\sqrt z\) is rare instead. Collinear parts at any size already have degree at most two at any fixed positive length. For a noncollinear part choose three noncollinear anchors. For every unordered triangle squared-length triple from the palette with positive Gram determinant, use any edge ordering (all edge permutations arise by relabeling the three vertices). For each triple of squared contacts of another site to those anchors, the two subtracted inner-product equations in the anchor-difference basis have a unique solution, which is kept only when its squared norm checks the first contact. The retained positions uniquely identify their contact triples. Join positions whose mutual squared distance lies in the palette; any part extending that triangle is a clique in this graph. Enumerate all cliques through size 12, including the anchors in the count. The exact multiplicity maxima for length \(\sqrt z\) at sizes \(3,\ldots,12\) are
\[
 3,\ 4,\ 0,\ 0,\ 0,\ 0,\ 0,\ 0,\ 0,\ 0.
\]
Sizes one and two are immediate. The whole atlas uses \(\mathbb Q(\sqrt3)\). Thus within each part \(\sqrt z\) occurs on at most as many pairs as there are sites. This length is realized internally and distinct from \(D\), and is therefore globally rare.

## 3. Largest parts thirteen, fourteen, and fifteen

For \(s=13\), the largest part uses all six internal lengths. By [Amit–Claude v3, Theorem 28][ac] it is a regular thirteen-gon, the regular twelve-gon with center, or their triangular lattice set \(H\). The first is excluded by its diameter cycle. The second has the center-normalized palette above, so squared radius \(2\) works. The third has squared palette \(\{1,3,4,7,9,12\}\); the verifier obtains it directly from \(H=\{(a,b)\in\mathbb Z^2:a^2+ab+b^2\in\{0,1,3\}\}\). Squared radius \(9\) works.

For \(s=14,15\), the largest part uses every one of the seven internal lengths. [Amit–Claude v3, Theorems 16 and 22][ac] give the lattice palette \(\{1,3,4,7,9,12,13\}\) or the listed circular types. For the lattice palette squared radius \(9\) again gives no zero among the 343 Gram triples. A regular fifteen-gon at \(s=15\) is excluded by the diameter forest. The remaining circular types at \(s=14\) are the regular fourteen-gon, regular fifteen-gon minus a vertex, and regular thirteen-gon with center. Normalize the circumradius to one. With \(\zeta\) a primitive \(m\)-th root of unity the chord squares are \(2-\zeta^k-\zeta^{m-k}\) for \(1\le k\le\lfloor m/2\rfloor\); include \(1\) in the centered thirteen-gon. Deleting one vertex of \(R_{15}\) retains every length (or use that it is a seven-distance type). Use the first chord for squared radius \(R\). The verifier calculates all 343 Gram numerators for each palette exactly modulo the cyclotomic polynomial \(\Phi_m\), the minimal polynomial of \(\zeta\). None is zero, even without discarding out-of-range cosines. Each relevant radius is strictly below the diameter and thus gives the second rare length.

This proves the theorem for all four largest-part sizes.

## Reproduction

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). For the pinned twelve-site catalog extraction, download the [pattern file][patterns], [solution file][sols], and [fewdist.py][fewdist] and run **`python3 -IB verify.py L10.json solutions.json fewdist.py`**. The script first validates all three Git-blob hashes and then replays the exact 282-core growth and checks its fourteen shapes and three possible surplus palettes. Standard output for the local gates is unchanged; the successful upstream replay is noted on standard error. The authors' classification and completeness proofs are credited dependencies, not re-proved here. No claim of priority, external peer review or unrestricted Erdős–Pach #132 resolution is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/5556394e5691ad9a95387971e5182cd1bd596e84/Erdos-132-convex-lattice/twentyone-separating-exclusion-2591/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[shino]: https://doi.org/10.1016/j.disc.2007.08.028
[commit]: https://github.com/alonamit1729/planar-distance-sets/commit/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[fewdist]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
[six]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/six/six_distances.py
