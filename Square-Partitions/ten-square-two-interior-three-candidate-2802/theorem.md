# Three remaining incidences with two interior chambers in the connected ten-square problem (2802)

Let \(Q=(0,1)^2\), and let a labeled BV partition into ten areas \(1/10\) minimize \(L=\frac12\sum_i P(E_i;Q)\), internal interfaces counted once and wall length excluded. A geometric chamber is a connected component of the regular open representative. Assume **one geometric chamber per label**, no internal graph component other than the dominant component meeting all four sides, and **exactly two wall-free chambers**. Equivalently, use \(x=0,q=2\) in [2700][top] with connected labels.

**Theorem.** Up to a square isometry and relabeling, the only possible marked geometric chamber adjacency incidences under these hypotheses are the following three. The wall chambers are \(0,\ldots,7\) in counterclockwise order starting on the bottom, the wall-free chambers are \(8,9\), and the wall corner word is \(01010101\). Each pair is one internal interface, with no other interfaces.
\[
\begin{array}{c|l}
14427&01,02,06,07,08,09,12,23,29,34,39,45,48,49,56,58,67,68,89\\
14428&01,06,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,89\\
14470&01,07,08,09,12,19,23,29,34,39,45,48,49,56,58,67,68,78,89 .
\end{array}
\]
The two non-Cox indices remain unresolved here. Index 14470 agrees with the incidence of the previously published [2544][cox] reference: before canonicalizing under the wall stabilizer, take wall order \(H_-,K_{+-},J_+,K_{++},H_+,K_{-+},J_-,K_{--}\) and interior order \(I_+,I_-\). This graph identification does not establish stationarity or realizability of any of the three surviving abstract types by this theorem, or identify a global minimizing graph or value. The theorem does not show connectedness of minimizer labels, decide \(x\ne0\) or \(q\ne2\), or claim an optimal perimeter or uniqueness.

## 1. The octagonal disk dual and marked words

The classical regularity/pressure assertion [2673][reg], the Jordan chamber and connected augmented graph assertion [2681][holes], and the no repeated geometric adjacency theorem [2694][adj] apply to this actual global minimizer. By [2700, §1][top], each chamber has at most one open contact interval per side, opposite-wall contact is excluded by [2543][upper], and four distinct chambers own the four corners. The number of other chambers with adjacent-side contacts is exactly \(x\). Thus \(x=0,q=2\) gives eight different single wall runs in cyclic order, four of them continuing through a corner. There are no closed interior circle components and no isolated extra wall contacts under these results.

Augment the graph by its wall, suppress the corners as degree-two vertices, and take its plane dual with the unbounded face as vertex \(o\). The wall edges after suppression are the eight runs, so \(o\) has eight distinct neighbors. Each primal vertex is trivalent: its dual face is one triangle with distinct chamber labels, or with the exterior label and its two incident wall labels at a wall tip. The dual has no loops and, by no repeated geometric adjacency, no parallel edges (between \(o\) and a chamber there was one wall run). Its link at \(o\) is a simple cycle in wall order. Deleting \(o\) and its open star gives a simple disk triangulation of an octagon with two labeled interior vertices \(8,9\). It has 19 edges; equivalently [2700][top] gives \(W=8,N=10\) and \(e=N+9=19\). These statements are necessary for an actual minimizer; they do not assert every combinatorial graph has a geometric realization.

A digit \(w_i=1\) means label \(i\) owns the next corner and continues on the next side; \(w_i=0\) means it touches just the current side. Starting at the bottom, determine the four lists of wall labels by advancing the current side by \(w_i\) at each label, retaining both sides when the digit is one. The physical outward normals are \((0,-1),(1,0),(0,1),(-1,0)\), in that order. The graph/word problem is invariant under any cyclic relabeling with appropriate square rotation putting the initial side back at the bottom; reversing the cycle uses a square reflection and that same starting-side normalization. Once a bracelet is fixed, take its dihedral stabilizer on the rim, independently permuting vertices 8,9.

## 2. Exhaustive graph enumeration

For any sector with its boundary vertices given in cyclic order and a marked closing edge, use the usual triangle-on-the-closing-edge recursion. A sector with two vertices has just its closing edge; otherwise the triangle's third index uniquely splits into the two smaller sector recursions. These polygons do not have interior vertices unless explicitly indicated.

* **8 and 9 nonadjacent.** Choose the \(k\ge3\) cyclic boundary neighbors of 8. Its star forces one triangle over each consecutive pair of neighbors. The complementary boundary sectors beyond their closing chords are all ordinary polygons except exactly one containing vertex 9. This follows by going around the star of 8: no triangular face incident to 8 can contain another vertex, and 9 is not on any of those faces because it is not adjacent to 8; the closing chords separate the remaining sectors. Choose the distinguished sector containing 9, and choose its three or more boundary neighbors within that sector; its remaining boundary sectors are ordinary polygons. The edge set determines all choices because different sectors share at most two boundary vertices, whereas 9 has at least three. A two-vertex sector cannot contain 9.
* **8 and 9 adjacent.** The two incident triangles on edge \(89\) meet two distinct other vertices \(a,b\) on the rim. There is no third common rim neighbor. Otherwise the three different paths from 8 to 9 through those common rim vertices form an embedded theta graph, where the outside face uses only two of its three internally disjoint paths; the remaining path's midpoint could not be on the rim. To justify the outside-face condition, every rim vertex remains incident to the outside face after all other graph edges are erased. The two true triangles now form a quadrilateral with cycle \(a,8,b,9,a\), divided by \(89\). The complementary disk sectors on its two sides are bounded by the \(a\)-to-\(b\) path through 8 or 9 and the respective outer arc. All additional neighbors of 8 lie on its outer arc, and those of 9 lie on the other. Choose ordered \(a,b\) to mark the rim arc of 8, choose all additional neighbors on each side, then triangulate the ordinary sub-sectors independently. If neither has an additional neighbor, the same closing edge \(ab\) would be required on both sides; this is impossible in a simple embedding, whether or not \(ab\) is itself a rim edge. The code rejects this exact case by its resulting 18-edge union. In every other case the side containing an additional neighbor determines the order of \(a,b\); neither the sector choices nor the edge masks are duplicated.

The checker implements these recursions with one bit per lexicographically ordered unordered pair of the ten labels. It verifies all masks are distinct and have 19 edges. The two counts before marked-word symmetries are 8,008 and 12,584. As an independent count check, for general rim size \(n\), writing \(C_j\) for Catalan numbers, the adjacent count is
\[
 n\sum_{t=1}^{n-1}(C_tC_{n-t}-C_{t-1}C_{n-t-1})
       = n(C_{n+1}-2C_n-C_{n-1}).
\]
Indeed each arc with \(t\) rim steps sums the products of \(C_{g-1}\) over all positive gap compositions of \(t\), making \(C_t\), whereas no extra spoke contributes just \(C_{t-1}\). For the nonadjacent count at \(n=8\), mark the sector containing 9 and use an ordered composition of 8 into \(k\) gaps; the marked one of length \(g\ge2\) has \(\binom{2g-1}{g-2}\) choices by the one-inner star recursion and the Catalan convolution; each other gap \(j\) has \(C_{j-1}\). With 8 choices for the initial end of the distinguished sector, the counts at \(k=3,\ldots,8\) are \(5720,1760,440,80,8,0\).

Enumerate the \(\binom84=70\) marking words and take the lexicographically smallest in each dihedral bracelet. For each keep the lowest numerical edge mask in the orbits under the word stabilizer and the interior-label transposition. This gives **45,294** distinct word/graph orbits, arranged by word in the replay.

## 3. Polygon floors and the pressure-defect improvement

For each chamber choose a body \(K_i\), any compact convex nonempty polygon (including a segment or point). If \(ij\) is an interface, require \(K_i-K_j\) to lie in the Euclidean closed unit disk. Let \(h_{K_i}\) denote support in the indicated direction, extended positively homogeneously in the direction vector. Along a CCW chamber boundary let its normal be the right-hand normal. On every internal interface the two supports cost at most one per unit length, since they sum to \(h_{K_i-K_j}(\nu)\). On each side \(s\) the wall costs total at most \(z_s=\max_{i\text{ touching }s}h_{K_i}(n_s)\), since the wall intervals have total length one even when some support values are negative.

Use signed anisotropic isoperimetry as proved in [2775, §1][signed]: the cost of a piecewise smooth closed walk with support \(K_i\) is at least \(2\sqrt{|K_i|\,|A'|}\) for signed Green area \(A'\). In particular it applies to the original CCW Jordan chamber of area \(A'=1/10\), giving the static bound \(L\ge2\sum_i\sqrt{|K_i|/10}-\sum_s z_s\). This is independent of whether a candidate graph's stationary configurations can be found.

For three special masks use the following additional debit, with the original real pressure distribution. A chamber \(i\) of graph degree \(d_i\) has sum of smooth signed turns \(b_i\) along its arcs, by the turning theorem. Its triple turns are all \(+\pi/3\); each perpendicular wall tip contributes \(+\pi/2\), as does an owned square corner. There are \(d_i\) triples on an interior chamber and \(d_i-1\) on the internal boundary path of a single-run wall chamber. Hence
\[
 \frac{b_i}{\pi}=
 \begin{cases}
 (6-d_i)/3&\text{interior},\\
 (4-d_i)/3&\text{single side},\\
 (5-2d_i)/6&\text{corner owner}.
 \end{cases}
\]
Since \(N=10\), [2700, §2][top] supplies strict pressure oscillation less than \(K=779/100\) in this minimizing setting. For any negatively oriented arc of magnitude \(\tau\), reverse its tangent order in the *signed comparison walk only*. This preserves its oriented integrated supports, but adds \((\tau-\sin\tau)/(p_i-p_j)^2\) to its signed area by [2775, §1][signed]. Its length is positive and its nonzero turn gives a nonzero pressure difference. Each such computation can be made independently for each chamber: the support integral remains the original one, so the edgewise support compatibility and wall costs still refer to the original embedded partition. Reversed paths need not themselves describe a partition.

The sum of negative magnitudes is at least \(g_i=\max(0,-b_i)\). Clip the magnitudes at \(\pi\), padding with zero terms to \(d_i\). Their sum is then at least \(\min(g_i,\pi)\), since either no term was clipped or one reaches \(\pi\). Because \(f(t)=t-\sin t\) is nondecreasing for \(t\ge0\) and convex on \([0,\pi]\), Jensen gives after reversals
\[
 A'\ \ge\ \frac1{10}+\frac{d_i}{K^2} f\big(\min(g_i,\pi)/d_i\big).
\]
There is no need for a major-arc exclusion. Put \(t_i=(314159/100000)\min(g_i/\pi,1)/d_i\). The comparison \(\pi>314159/100000\) is verified by Machin's formula with explicit arctangent bounds. The sine Taylor bound on \(0\le t_i\le\pi\) gives the rational lower enclosure
\[
  a_i^*=\frac1{10}+\frac{d_i}{K^2}
                 \left(\frac{t_i^3}{6}-\frac{t_i^5}{120}\right)>0.
\]
This uses the upper sine truncation through the quintic, whose following terms alternate with decreasing magnitudes. Thus the strengthened floor is \(L\ge 2\sum_i\sqrt{|K_i|a_i^*}-\sum_s z_s\). It is used only on the three named pressure-defect records, not on unproved global competitors.

## 4. Literal exact witness replay

A polygon certificate records ten integer hulls at scale \(D_0=10^6\), addressed to one or more explicitly listed graph indices under a single wall word. Kind 0 records integer vertices; kinds 4 and 8 record integer offsets on ordered axis or axis/diagonal support lines, understood as the hull of consecutive-line intersections. Consecutive determinants are one, so Cramer's rule is exact in integers. The script recomputes all hulls, areas, wall maxima and geometric compatibilities; a displayed support-line offset is not substituted for an unchecked hull support. The Euclidean disk compatibility is checked for every cross-vertex difference in every required adjacency; convexity then covers all differences of hull points. With shoelace doubled area \(T_i\) in integer grid units, the contribution to a lower numerator is \(\operatorname{isqrt}(\lfloor 2a_i T_i\rfloor)\), \(a_i=1/10\) for static records and \(a_i=a_i^*\) for pressure-defect records. Wall support maxima are subtracted exactly in the same numerator.

| Marked word | Graph orbits | Static | Pressure-defect | Explicit residual | Polygon records | Literal files | Literal bytes | Weakest certified numerator (scale $10^6$) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `00001111` | 5157 | 5157 | 0 | 0 | 257 | 6 | 183837 | 4231592 |
| `00010111` | 10296 | 10296 | 0 | 0 | 881 | 19 | 598208 | 4229727 |
| `00011011` | 5207 | 5207 | 0 | 0 | 627 | 14 | 414974 | 4229712 |
| `00100111` | 5207 | 5207 | 0 | 0 | 723 | 16 | 493769 | 4229844 |
| `00101011` | 10296 | 10296 | 0 | 0 | 2117 | 48 | 1516308 | 4229728 |
| `00101101` | 5157 | 5157 | 0 | 0 | 1057 | 25 | 761802 | 4229748 |
| `00110011` | 2613 | 2613 | 0 | 0 | 465 | 10 | 301322 | 4229789 |
| `01010101` | 1361 | 1355 | 3 | 3 | 525 | 14 | 412825 | 4229722 |
| **All** | **45294** | **45288** | **3** | **3** | **6652** | **152** | **4683045** | **4229712** |

Every certified graph gives \(L>4.229706\), contrary to the independently verified equal-area upper bound \(L<4.229706\) from [2543][upper]. Only the three explicitly listed masks are left out of the cover. The checker prints their exact edge strings; no result for those masks is inferred from absence of a witness. No witness file, coverage assertion or archive from a different topology branch is an input.

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\) on the packet and compare \(\texttt{replay.txt}\). The optional \(\texttt{--stream}\) mode reads one JSON \([{\rm basename},{\rm text}]\) line per literal ASCII file, then literal \(\texttt{null}\); it enforces the same checks. The file index gives raw per-leaf byte counts and hashes. Every data row is plain integer JSON \([{\rm graph\ IDs},{\rm kind},{\rm ten\ geometry\ records}]\), and no numerical proposer is called at proof time.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[signed]: https://github.com/blakestone-x/math/blob/bebcaa90b07fca61d1fc6797d832e497c8f8a8d2/Square-Partitions/ten-square-topology-4835-curvature-reversed-wulff-2775/theorem.md
[cox]: https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md
