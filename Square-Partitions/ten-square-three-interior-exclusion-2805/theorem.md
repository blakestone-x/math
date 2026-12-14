# Three wall-free chambers cannot occur in a connected-label ten-square minimum (2805)

Let \(Q=(0,1)^2\). Among labeled BV partitions into ten equal areas \(1/10\), minimize \(L=\frac12\sum_i P(E_i;Q)\), counting each internal interface once and no wall length. A geometric chamber is a connected component of the regular open representative.

**Theorem.** If each label of an actual global minimizer is one geometric chamber, then at most two chambers are wall-free. The new polygon certificate treats exactly the connected-label branch with \(q=3,x=0\), where \(q\) is the number of wall-free chambers and \(x\) counts the internal components confined to a pair of adjacent walls in [2700][top]. The reduction of all \(q=3\) minima to this branch uses the already published [2676][ceiling] and [2747][pocket], as detailed below. No claim about label fragmentation, about which other incidence minimizes, or about the global perimeter or uniqueness is made.

## 1. Why the unknown three-interior branch has no corner component

The [2543][upper] exact rational partition has \(L<4.229706<4.24\). By [2673][reg] an actual global minimizer has the finite regular pressure-stationary embedded interfaces required by [2676][ceiling]. The assumption of one geometric chamber per label and the length cap therefore give \(q\le3\), and \(10-q\le W\le14-2q\) for its number \(W\) of wall tips. In particular \(q=3\) implies \(7\le W\le8\). The [2700][top] relation \(W=10-q+x\) gives \(x\le1\).

If \(x=1\), its corner disk contains at most three complete chambers by [2747][pocket]. Let \(q_D\) count the original wall-free chambers outside the disk, as in that source. If \(q_D=0\), the corner owner in the disk is not wall-free, so its at most three chambers cannot include three wall-free ones. If \(q_D\ge1\), the same result makes the disk a single-label quarter-disk and gives \(q_D\le2\), again contradicting \(q=3\). Thus \(x=0\) is the only case requiring a new proof. None of the corner-pocket arguments is applied to a nonminimizing competitor or used to assert connectedness.

## 2. The marked septagon and a boundary-triangle recursion

Use Jordan chambers and connected augmented interface graph from [2681][holes], and no repeated geometric adjacency from [2694][adj]. By [2700, §1][top] and the opposite-wall restriction in [2543][upper], in \(x=0\) each wall chamber has a single run, on one side or across its owned corner. Four distinct wall chambers own the four corners. With \(q=3\) there are seven different wall runs. Suppress the four corners as degree-two vertices in the augmented primal graph. Its plane dual is simple, has triangular faces, and the outer-wall face vertex has the seven wall chambers in its cyclic link with no repetitions. Deleting this exterior vertex and its open star leaves a disk triangulation with the seven wall chambers on its boundary and the three wall-free chambers inside. Each primal triple or wall tip yields a triangle before deletion, with the corresponding distinct labels. This is the same dual construction as in the [published one-interior case][one], with counts recomputed here. Now \(W=7,N=11\), and there are 20 internal interfaces. Label the rim \(0,\dots,6\) counterclockwise and the interior \(7,8,9\).

A marking word of length seven records whether a chamber owns the next corner and continues to the next side (digit 1) or touches just the current side (digit 0). Starting on the bottom, the side index advances by each digit and includes both old and new sides if the digit is one. Thus there are four ones and three zeros. Square reflection or rotation plus cyclic relabeling normalizes these data to a bracelet. After choosing the word, the graph actions allowed are its rim stabilizer and an independent permutation of the three interior labels. The wall normals, in order, are \((0,-1),(1,0),(0,1),(-1,0)\).

The checker exhausts disk triangulations by the following direct recursion. Keep a list \(P=(a,b,\ldots)\) of cyclic boundary vertices, and a list of remaining interior vertices. At its marked boundary edge \(ab\), the unique incident triangle has a third vertex \(z\).

* If \(z\) is already on the boundary, the triangle splits the remainder into two disks along its other edges. Recurse on their two boundary cycles with every allocation of the remaining interior vertices. A two-vertex boundary list means just its edge and admits no interior vertices.
* If \(z\) was interior, its removal from the interior list and promotion between \(a,b\) gives the remaining disk with boundary \((a,z,b,\ldots)\). Recurse on it, rejecting an occurrence of \(ab\) in that child, since \(ab\) is the outside edge of the removed triangle and the graph is simple.

These steps cover every actual embedding by peeling its specified triangle, and conversely the subdisks are glued along the stipulated incident edges. In the boundary case each child has smaller total size; the interior case decreases the remaining interior count without changing total size. The checker uses exact bitmasks of unordered pairs, verifies distinct resulting masks, and verifies that all have 20 edges. Before marking symmetries there are 97,020 masks. It canonicalizes all \(\binom74=35\) words under the 14 rim symmetries, then takes the least mask in all orbits of its stabilizer times interior permutations. This gives four bracelets and 40,548 marked graph orbits. As a scope diagnostic, the checked representative counts by number of interior–interior adjacencies are \((369,3054,2658,2045)\) for each of the three reflective words, and \((728,6090,5271,4081)\) for the remaining word. Roster hashes are in the reproducible output. No assertion of geometric realization of these combinatorial masks is needed.

## 3. Polygon floors and the pressure-defect improvement

For each chamber choose a body \(K_i\), any compact convex nonempty polygon (including a segment or point). If \(ij\) is an interface, require \(K_i-K_j\) to lie in the Euclidean closed unit disk. Let \(h_{K_i}\) denote support in the indicated direction, extended positively homogeneously in the direction vector. Along a CCW chamber boundary let its normal be the right-hand normal. On every internal interface the two supports cost at most one per unit length, since they sum to \(h_{K_i-K_j}(\nu)\). On each side \(s\) the wall costs total at most \(z_s=\max_{i\text{ touching }s}h_{K_i}(n_s)\), since the wall intervals have total length one even when some support values are negative.

Use signed anisotropic isoperimetry as proved in [2775, §1][signed]: the cost of a piecewise smooth closed walk with support \(K_i\) is at least \(2\sqrt{|K_i|\,|A'|}\) for signed Green area \(A'\). In particular it applies to the original CCW Jordan chamber of area \(A'=1/10\), giving the static bound \(L\ge2\sum_i\sqrt{|K_i|/10}-\sum_s z_s\). This is independent of whether a candidate graph's stationary configurations can be found.

For one special mask use the following additional debit, with the original real pressure distribution. A chamber \(i\) of graph degree \(d_i\) has sum of smooth signed turns \(b_i\) along its arcs, by the turning theorem. Its triple turns are all \(+\pi/3\); each perpendicular wall tip contributes \(+\pi/2\), as does an owned square corner. There are \(d_i\) triples on an interior chamber and \(d_i-1\) on the internal boundary path of a single-run wall chamber. Hence
\[
 \frac{b_i}{\pi}=
 \begin{cases}
 (6-d_i)/3&\text{interior},\\
 (4-d_i)/3&\text{single side},\\
 (5-2d_i)/6&\text{corner owner}.
 \end{cases}
\]
Since \(N=11\), [2700, §2][top] supplies strict pressure oscillation less than \(K=67/10\) in this minimizing setting. For any negatively oriented arc of magnitude \(\tau\), reverse its tangent order in the *signed comparison walk only*. This preserves its oriented integrated supports, but adds \((\tau-\sin\tau)/(p_i-p_j)^2\) to its signed area by [2775, §1][signed]. Its length is positive and its nonzero turn gives a nonzero pressure difference. Each such computation can be made independently for each chamber: the support integral remains the original one, so the edgewise support compatibility and wall costs still refer to the original embedded partition. Reversed paths need not themselves describe a partition.

The sum of negative magnitudes is at least \(g_i=\max(0,-b_i)\). Clip the magnitudes at \(\pi\), padding with zero terms to \(d_i\). Their sum is then at least \(\min(g_i,\pi)\), since either no term was clipped or one reaches \(\pi\). Because \(f(t)=t-\sin t\) is nondecreasing for \(t\ge0\) and convex on \([0,\pi]\), Jensen gives after reversals
\[
 A'\ \ge\ \frac1{10}+\frac{d_i}{K^2} f\big(\min(g_i,\pi)/d_i\big).
\]
There is no need for a major-arc exclusion. Put \(t_i=(314159/100000)\min(g_i/\pi,1)/d_i\). The comparison \(\pi>314159/100000\) is verified by Machin's formula with explicit arctangent bounds. The sine Taylor bound on \(0\le t_i\le\pi\) gives the rational lower enclosure
\[
  a_i^*=\frac1{10}+\frac{d_i}{K^2}
                 \left(\frac{t_i^3}{6}-\frac{t_i^5}{120}\right)>0.
\]
This uses the upper sine truncation through the quintic, whose following terms alternate with decreasing magnitudes. Thus the strengthened floor is \(L\ge 2\sum_i\sqrt{|K_i|a_i^*}-\sum_s z_s\). It is used only on the one named pressure-defect record, not on unproved global competitors.


## 4. Exact literal certificate coverage

A witness records ten integer polygon hulls on scale \(D_0=10^6\). Kind 0 gives literal integer vertex lists. Kinds 4 and 8 give the integer offsets of support lines with cyclic axis or axis/diagonal normals, interpreted only as adjacent-line intersections before taking their integer hull. The consecutive determinants are one, so the vertex reconstruction is exact. A witness can cover several graph indices under the same wall word. The script computes the convex hulls, checks every cross-vertex squared distance on **every** needed edge with the unit threshold \(D_0^2\), computes every wall support from the hull, and uses exact shoelace doubled area \(T_i\). For either the static \(a_i=1/10\) or the pressure-debit \(a_i=a_i^*\) the \(i\)-th positive contribution rounded downward is \(\operatorname{isqrt}(\lfloor2a_iT_i\rfloor)/D_0\). Wall maxima are subtracted with their exact signs.

| Marked word | Graph orbits | Static | Pressure-defect | Polygon records | Literal files | Literal bytes | Weakest certified numerator (scale $10^6$) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `0001111` | 8126 | 8126 | 0 | 479 | 11 | 337526 | 4230872 |
| `0010111` | 16170 | 16170 | 0 | 1389 | 31 | 958685 | 4229711 |
| `0011011` | 8126 | 8126 | 0 | 973 | 21 | 644899 | 4229870 |
| `0101011` | 8126 | 8125 | 1 | 1519 | 35 | 1068876 | 4229758 |
| **All** | **40548** | **40547** | **1** | **4360** | **98** | **3009986** | **4229711** |

The sole pressure-defect graph is ID 92945 of the word \(0101011\), included via the new signed-area debit detailed above. No mask is left undecided within this named three-interior branch. Every graph exceeds \(4.229706\), contradicting [2543][upper]. Part 1 then rules out three wall-free chambers entirely under the connected-label assumption. No previously staged two-interior or unpublished corner-pocket certificate is used.

Run \(\texttt{sha256sum -c SHA256SUMS}\), then \(\texttt{python3 -IB verify.py}\), and compare \(\texttt{replay.txt}\). Normal replay uses the actual literal ASCII JSONL data leaves in lexicographic order; the optional \(\texttt{--stream}\) format takes one JSON \([{\rm basename},{\rm text}]\) per leaf followed by literal \(\texttt{null}\). Each row contains a list of graph indices, a kind number, and the ten integer geometry lists. The replay and data index include raw byte counts, per-leaf SHA-256 and exact coverage. There is no optimizer, approximate arithmetic or external data fetch at proof time.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[signed]: https://github.com/blakestone-x/math/blob/bebcaa90b07fca61d1fc6797d832e497c8f8a8d2/Square-Partitions/ten-square-topology-4835-curvature-reversed-wulff-2775/theorem.md
[ceiling]: https://github.com/blakestone-x/math/blob/920e922e36953f261d55f0050ed06b9dfb15af53/Square-Partitions/ten-square-connected-label-20-interface-2676/theorem.md
[pocket]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
[one]: https://github.com/blakestone-x/math/blob/ab333e424f4e3138be2e53b715b815fb5711f1f9/Square-Partitions/ten-square-connected-one-interior-all-words-2794/theorem.md
