# Separating partitions with parts of size at most nine

For a set of \(n\) distinct planar sites call a realized length **rare** if it occurs on at most \(n\) unordered pairs. A partition is **separating** if it has at least two nonempty parts, some part is nonsingleton, and no realized length occurs both within one part and across two parts. Geometric separation by lines is not required.

**Theorem.** For every \(n\ge5\), if a planar \(n\)-site set has a separating partition with every part of size at most nine, it has two distinct rare lengths.

The size bound is on the parts, not on the ambient set or its total number of lengths. This is an all-order result in the indicated partition class, not an unrestricted solution of Erdős–Pach #132. The classifications of few-distance sets cited below are prior results; the deductions combine them with full-set multiplicity counts.

## 1. Common internal palette

Suppose there are fewer than two rare lengths. By [2199, §1][forest], the diameter graph is a forest, so the diameter \(D\) is rare and every other realized length has multiplicity at least \(n+1\). If \(D\) were exclusively across parts, the largest internal length would be distinct from \(D\) and would be a diameter of every part in which it occurs. The planar diameter bound of at most as many pairs as points (also from the diameter-graph description in [2199, §1][forest]) would then make that length rare. Therefore \(D\) occurs internally, and separation makes all its pairs internal.

Write \(t\) for the largest part size and \(M\) for the number of internal pairs. Each internal length contributes its whole multiplicity to \(M\). Also
\[
 M=\sum_P\binom{|P|}{2}\ \le\ \frac{t-1}{2}n.
\]
The all-order [cluster theorem 2538][cluster] excludes \(t\le5\). By the Erdős–Fishburn bounds recorded in [2540, §1][middle], a largest part requires at least three internal lengths if \(t=6,7\), and four if \(t=8,9\). The preceding inequality makes these numbers exact: four internal lengths at \(t\le7\) would need at least \(1+3(n+1)>3n\) pairs, and five at \(t\le9\) at least \(1+4(n+1)>4n\). Every largest part therefore realizes every internal length.

For \(t=7\), the regular heptagon is excluded by the global diameter forest, leaving the centered regular hexagon, with the common internal squared palette \(1,3,4\) after scaling. The three-ray test at \(\sqrt3\) in [2540, §1][middle] gives degree at most two in *every* part at that length. It is realized and distinct from \(D=2\). For \(t=9\), the same source's type \(B\) is the only nine-site four-distance type with acyclic diameter graph. Its common internal squared palette is \(1,3,4,7\), and the three-ray test now uses length \(2\ne D=\sqrt7\). Both results are local degree bounds in the fixed numerical palette, regardless of the order of the overall set. By separation no across pairs contribute to the tested length, so each case contradicts richness.

## 2. Maximum size six

The two non-diameter internal lengths require at least \(2(n+1)\) pairs. A part of size \(u\le5\) contributes at most \(\binom u2\le2u\) such pairs. A size-six part with at least three \(D\)-pairs also contributes at most \(12\). Thus some size-six part has at most two \(D\)-pairs. It has at least one by §1, and if it had exactly one, deleting either endpoint would leave a five-site set with two lengths, hence a regular pentagon by [2540, §1][middle]. Those two pentagons share four vertices, making their circles and the full regular pentagons identical, impossible. It follows that a six-site part has precisely two \(D\)-pairs.

If they meet, deleting their common vertex gives a regular pentagon with precisely the two old internal lengths. The **incident-pair exclusion** in [2610, §3][twentytwo] uses only this six-site local situation, not order twenty-two or its pair budgets. Here is the short argument. Normalize the circumradius to one. The common endpoint is not the center; its two \(D\)-neighbors are reflected across its line to the center. That reflection fixes the pentagon's unique axial vertex, which can be put at \((1,0)\); write the endpoint \((x,0)\). If \(x<0\) the axial vertex is uniquely farthest. If \(x>0\), the axial vertex and nearer off-axis pair must occupy the old squared side \(A=2-2\cos(2\pi/5)\) and diagonal \(B\), respectively. Their difference gives \(B-A=Ax\). Since \(B/A=\phi^2\), where \(\phi=(1+\sqrt5)/2\), this requires \(x=\phi\), but the axial square \((\phi-1)^2<1<A\). Hence the two \(D\)-pairs are disjoint.

### Finite six-site gate

Normalize the old squared lengths to \(1,T>1\). Retaining one endpoint from each \(D\)-pair and the two sites not on either pair gives a four-site set with just the two old lengths. Four distinct planar sites cannot be equidistant. Assign the two possible values to its six pairs. The 62 nonconstant assignments give exactly nine determinant polynomials for twice the \(3\times3\) anchored Gram matrix. Each determinant must vanish. Direct coefficient arithmetic in [verify.py](verify.py) gives the following list up to the indicated multiplicity (an overall nonzero scalar in a row does not change its roots):

| Polynomial up to nonzero scalar | Multiplicity |
| --- | ---: |
| \(T(T-3)\) | 6 |
| \(T^2-4T+1\) | 12 |
| \(3T-1\) | 4 |
| \(T^2(T-3)\) | 4 |
| \(T^2(T-2)\) | 3 |
| \((T+1)(T^2-3T+1)\) | 12 |
| \(T(T^2-4T+1)\) | 12 |
| \(2T-1\) | 3 |
| \(T(3T-1)\) | 6 |

The only possible \(T>1\) are \(2,3,2+\sqrt3,(3+\sqrt5)/2\). All are below \(4\), so any three original sites are noncollinear by strict triangle inequality. Put the two retained diameter endpoints at \((0,0),(1,0)\) in coordinates with a diagonal metric. The next anchor has coordinates \((u,1)\); the metric coefficients are the actual squared length of the first edge and the resulting squared orthogonal height. Obtain \(u\), the height, and the fourth site's coordinates from the anchored inner products. Positive height and the fourth-site norm equality check the four-site realization. For each missing endpoint, the three original anchors other than its known diameter mate are at squared distances in \(\{1,T\}\). For each of eight choices for those contacts the two subtracted equations give a unique displacement in the basis of the 3-anchor triangle. Check its squared norm, then require its mate distance to exceed \(T\), the two proposed \(D\)-labels to agree, and the pair of new endpoints to have an old length. This procedure includes both geometric orientations up to one initial reflection: no untested circle-root branch is needed for three noncollinear anchors. The checks use rational or quadratic number-field arithmetic, with exact signs.

The verifier finds exactly these two possible normalized squared palettes (eight labeled reconstructions each): \(\{1,3,4\}\) with multiplicities \(9,4,2\), and \(\{1,2+\sqrt3,4+2\sqrt3\}\) with multiplicities \(5,8,2\). The first is already covered by the three-ray degree bound of [2540, §1][middle].

For the second palette, the shortest length \(1\) is rare. Inside every part, rays at length one from a site have minor mutual angles \(60^\circ\) or \(150^\circ\): their neighbor separation is at most two, so only squared separations \(1\) and \(2+\sqrt3\) are possible, both in the common internal palette. Once one ray is oriented at zero, the other directions in units of \(30^\circ\) lie in \(\{2,5,7,10\}\). Among these, the only admissible pairs are \((2,7),(5,7),(5,10)\). They contain no triangle, so at most three rays can occur at one site; in any admissible triple at most one ray pair has \(60^\circ\). Consequently two equilateral unit triangles cannot share a vertex.

Orient the first edge of a unit cycle at zero. Each successive edge direction differs modulo twelve from its predecessor by \(1,4,8\), or \(11\), by these same angle constraints. The verifier lists all those walks of lengths four, five, and six, testing closure, distinct vertices and allowed pair separations in \(\mathbb Q(\sqrt3)\); none is a cycle in this palette. It includes both triangle orientations at length three. A connected component inside a part of size at most six could thus have two cycles only by containing two disjoint triangles connected directly by a unit edge. But at each endpoint of that edge the \(60^\circ,150^\circ,150^\circ\) angles then force the two triangles on the opposite sides along the edge direction. Orient the first triangle's other edges from its endpoint at directions \(0^\circ,60^\circ\); the connecting edge must have direction \(210^\circ\), and the other two triangle rays at its far endpoint have directions \(180^\circ,240^\circ\). The first triangle's point at \((1,0)\) and the other triangle's point reached along \(180^\circ\) then have squared distance \(5+2\sqrt3>4+2\sqrt3=D^2\). Thus each unit component contains at most one cycle, and each part has at most as many unit pairs as sites. The global unit length is rare by separation, a contradiction.

## 3. Maximum size eight

Here the three non-diameter internal lengths need at least \(3(n+1)\) pairs. Every smaller part contributes at most \(\binom u2\le3u\), and an eight-site part with at least four diameter pairs contributes at most \(24\). Some eight-site part therefore has at most three \(D\)-pairs. It realizes all four internal lengths.

We use [Amit–Claude v3, Propositions 5 and 24][ac] for the exact catalog of eight-site sets with at most six lengths. This is only a catalog input for the eight-site part, independent of the order of the entire set. The authors' immutable [pattern file][patterns] at commit \(\texttt{c2b14bc8c617fbcb1ef8eea993b1185acc4d5642}\) has blob SHA-1 \(\texttt{809cfc07fe0d00eb76d8014f479d848981466b1a}\); the accompanying [solution file][sols] has blob SHA-1 \(\texttt{b5fe35e99b15c041b1b843955c3cca9b3de252a2}\). Exactly 14 of its 1,565 pattern rows use four labels. The verifier embeds these 14 indexed records; in upstream mode it authenticates both files, extracts every four-label row with its solution records, and checks exact equality to the embedded list. Nine of the 14 already have at least four pairs of **every** color and cannot supply the part found above. The other five normalize as follows, with \(T=2+\sqrt3\):

| Zero-based catalog row | Possible common squared palette |
| --- | --- |
| 0, 741, 999 | \(1,3,4,7\) |
| 494 | \(1,T,2T,T^2\) |
| 495 | \(1,2,T,2T\) |

For the two nonrational rows the generator satisfies respectively \(\alpha^2-14\alpha+1=0\) and \(\alpha^2-4\alpha+1=0\). The verifier evaluates the listed length polynomials at both possible real roots in \(\mathbb Q(\sqrt3)\): \(T^2,T^{-2}\), or \(T,T^{-1}\), respectively. Both roots in a row give the same normalized palette, so the deduction does not require identifying a numerical root or making an unproved choice of large-distance color. The 8-site classification was also given by [Shinohara, Theorem 1.2(a)][shino]; the argument here uses the accessible primary Amit–Claude pattern and solution records, not a numerical reading of a figure.

The lattice palette \(\{1,3,4,7\}\) is handled by the degree bound at length \(2\) already used in §1. For \(\{1,T,2T,T^2\}\) use length \(\sqrt{2T}\). At any site the cosines between rays at that length have numerators \(T,3,2,T^{-1}\) over 4 by the cosine rule. Three such rays would have zero Gram determinant, or \(64+2abc-4(a^2+b^2+c^2)=0\) for three numerators from that list. The exact \(4^3\) evaluations in \(\mathbb Q(\sqrt3)\) reject all choices. So degree at most two again holds in every part, and the realized non-diameter length is rare.

For the remaining palette \(\{1,2,T,2T\}\), an exact triangle atlas gives rarity of length \(\sqrt2\). A part of size one or two has at most one pair, and a part of three has at most three. Any part of size at least four is noncollinear: four collinear sites at minimum separation at least one would have diameter at least three, but \(\sqrt{2T}<3\). Choose a noncollinear triangle in the part. Its three squared lengths have one of the unordered triples in the palette. The verifier uses all such triples with positive Gram determinant, exactly 18, and selects any ordering on the three edges (all edge permutations of a triangle arise from vertex relabeling). In the two sides from one anchor as a basis, subtract squared-distance equations to solve the \(2\times2\) Gram system for each of the \(4^3\) prospective triples of squared contacts. The determinant is positive; the point is unique if the squared norm agrees. All arithmetic is in \(\mathbb Q(\sqrt3)\). Put an edge between two candidate positions if their squared separation lies in the palette. Every possible rest of the part is a clique among those candidates; no distinct candidate can coincide, since its distance triple identifies it. List cliques of size up to five (three anchors already placed). Counting \(\sqrt2\)-pairs on the resulting 3–8 site boards gives these maxima:
\[
\begin{array}{c|rrrrrr}
\text{part size}&3&4&5&6&7&8\\ \hline
\text{maximum }\sqrt2\text{-pairs}&3&4&4&4&2&2.
\end{array}
\]
Thus the realized non-diameter length \(\sqrt2\) again has at most \(n\) pairs globally. This excludes the final case \(t=8\).

## Reproduction

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). For a cold upstream extraction check, download the two pinned JSON files and run **`python3 -IB verify.py L8.json solutions8.json`**. This also validates their Git-blob hashes and reconstructs the 14 embedded records; the printed mathematical checks are unchanged. The finite local certificates are recomputed, while the cited published and preprint classifications are dependencies rather than re-proved. No claim of external peer review or priority is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[cluster]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[twentytwo]: https://github.com/blakestone-x/math/blob/c3b9a4b41384b6dfe559e36c1d1c74a9c9114a1e/Erdos-132-convex-lattice/twentytwo-separating-exclusion-2610/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/certificates/L8.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fourteen/solutions8.json
[shino]: https://doi.org/10.1016/j.disc.2007.08.028
