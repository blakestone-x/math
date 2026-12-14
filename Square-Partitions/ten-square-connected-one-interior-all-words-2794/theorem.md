# A connected-label ten-square minimum with no corner components cannot have exactly one wall-free chamber (2794)

## Statement

Let \(Q=(0,1)^2\). Among partitions into ten measurable labeled sets of area \(1/10\), minimize internal perimeter \(L=\frac12\sum_i P(E_i;Q)\), counting each interface once and no square wall. Classical representatives and the stationary geometry of any minimizer are those of [2673][reg]. A geometric chamber is a connected component of the open representative of a label. Assume that every label of a putative global minimizer has exactly one geometric chamber, and that its interface graph (including wall tips, but not wall segments) has no component other than the one meeting all four sides. Then **exactly one wall-free chamber is impossible**.

Equivalently, in the notation \(x,q\) of [2700][top], the proof excludes \((x,q)=(0,1)\) under connected labels. It neither shows that labels must be connected nor identifies an optimizer. The comparison number throughout is \(4.229706\), strictly above the independently certified equal-area competitor of [2543][upper].

## 1. Reduction to the marked disk dual

By [2673][reg] all interior junctions are \(120^\circ\) triples with three distinct labels, open interface interiors remain in the square, open-side tips meet their wall perpendicularly, and corners carry no tips. By [2681][holes] chambers are Jordan disks and the augmented wall-and-interface graph is connected, without isolated circle interfaces. By [2700, §1][top], each geometric chamber has at most one open contact interval per side, four distinct chambers own the four corners, and the number of other chambers touching two adjacent sides equals \(x\). The opposite-wall exclusion of [2543][upper] is incorporated there. Thus \(x=0,q=1\) and connected labels give nine distinct, single positive wall runs: four owning a corner and five on one open side. Each wall-free or wall-adjacent classification concerns open runs; an isolated extra wall contact cannot occur under [2673][reg].

Suppress the four square corners as degree-two vertices in the augmented plane graph. Its new wall edges are precisely the nine runs. The plane dual has a vertex \(o\) outside the square joined once to each of the wall chambers; all other dual vertices represent the ten geometric chambers. There are no dual loops because every internal edge separates different chambers, and no parallel dual edges between chamber vertices by [2694][adj], which excludes two interfaces between the same pair of geometric chambers in an actual global minimizer. The primal vertices all have degree three, so the full sphere dual is triangular. At an interior junction the three chamber labels are distinct; at a wall tip its three dual labels are the exterior and the two distinct neighboring wall labels. Thus the link of \(o\) is a simple cycle visiting the nine wall chambers in their wall order. Deleting \(o\) and its open star leaves a disk with that boundary cycle, triangulated by the remaining dual edges. Equivalently, the standard embedded dual can be drawn by joining a marked point inside each Jordan face to distinct markers on its sides, disjointly except at its own point, and concatenating across primal edges. This also makes its cyclic orders explicit.

Label the boundary cycle \(0,\ldots,8\) counterclockwise, and put the unique interior vertex at label \(9\). The ten-node dual disk has 18 edges. A binary word \(w\) records whether each wall chamber owns a corner (one) or not (zero). Up to a cyclic shift and reversing the traversal it is a word of length nine and weight four. Choose the first side to be the bottom by a square rotation. Let the outward normals of the four cyclic sides be \((0,-1),(1,0),(0,1),(-1,0)\). If the current side is \(s\), label \(i\) occurs on side \(s\) and also on side \(s+1\bmod4\) if and only if \(w_i=1\); advance the side by \(w_i\). This is exactly the wall data in the certificate. Cyclic changes and reversal correspond to reindexing the starting chamber; on reversal use a square reflection and, if needed, a rotation to put the starting side back at the bottom. Therefore one may fix a canonical bracelet \(w\), then choose a representative graph modulo the induced stabilizer of \(w\). All comparisons are invariant under the corresponding isometries and relabeling.

## 2. Exact enumeration

Choose the \(k\ge3\) neighbors of the interior vertex from the nine boundary vertices. In their cyclic order, every consecutive pair together with vertex 9 is a triangle. Beyond its joining chord lies a polygon whose other edge sequence is the corresponding outer boundary interval. The remaining data are independent triangulations of these polygons, with a two-vertex interval meaning just its joining edge. This description is forced by planarity, exhausts all abstract disk triangulations, and has no duplicate graph: the graph determines the star, and the diagonals in each resulting sector determine that sector. The possible drawings of these graphs are not asserted to be stationary or even geometrically realizable.

For a sector vertex list \(a_0,\dots,a_{g}\), the triangle on \(a_0a_g\) determines a unique index \(j\) with \(0<j<g\), and the two remaining sector triangulations recurse on lists ending and beginning at \(a_j\). The checker performs this exact same recursion, using one bit per unordered pair of the ten labels in lexicographic order. It orders the 5,005 graphs by increasing \(k\), lexicographic neighbor set, and the lexicographic-product order of the sector recursions (their indices \(j\) are increasing). It checks that all edge masks are distinct and have 18 edges. The numbers at \(k=3,\ldots,9\) are \(3003,1287,495,165,45,9,1\).

The checker explicitly canonicalizes every one of the \(\binom94=126\) words under the 18 symmetries of its cyclic index set. For each canonical word it keeps the lowest numerical edge mask in every stabilizer orbit. This yields six reflective bracelets with 2,514 graph orbits each, and four bracelets with trivial stabilizer and 5,005 each: 35,104 in all. The sorted raw mask hash by word is printed in the replay. Independently, no nonidentity rotation fixes a weight-four length-nine word; each reflection fixes six such words. Burnside then gives ten bracelets. The recursion is used for the graph orbit counts themselves, with no dependence on a numerical graph-fitting routine.

## 3. Lower bounds certified by integer polygons

For each chamber \(i\) select a nonempty compact convex polygon \(K_i\) (possibly a point or segment), not necessarily symmetric about any point. Write \(h_{K_i}(v)=\max_{x\in K_i}v\cdot x\). Anisotropic isoperimetry gives, with outward unit normal and all four walls included in the chamber perimeter,
\[
 \int_{\partial E_i} h_{K_i}(\nu_i)\,ds
       \ \ge\ 2\sqrt{|E_i|\,|K_i|}=2\sqrt{|K_i|/10}.                 \tag{1}
\]
One direct justification in this class: translating \(K_i\) does not change the integral because the integral of the normal on a closed boundary is zero. Translate it to contain the origin for this argument only. For a simple polygonal chamber, the first-order area of the external fringe of its Minkowski sum with \(\epsilon K_i\) is at most \(\epsilon\int h_{K_i}(\nu_i)\,ds+O(\epsilon^2)\): take the last boundary crossing along each displacement, then use an outer strip at its edge or an \(O(\epsilon)\) vertex neighborhood. The remaining displacement after the crossing still belongs to \(\epsilon K_i\) by convexity and the origin condition. The strip estimate does not require the chamber to be convex. Brunn–Minkowski on the same sum gives the opposite first-order lower bound \(2\epsilon\sqrt{|E_i||K_i|}\). For a regular Jordan chamber approximate each boundary arc by inscribed ordered chords. Sufficiently fine subdivisions give simple polygons: nonincident closed subarcs have positive clearance away from vertices, and the two incident pieces at each corner/junction lie in disjoint angular sectors near their shared vertex. Along each smooth piece the chordal velocities converge to the arc velocity in \(L^1\). Green area and the support integrals converge accordingly. A degenerate body is also covered by nonnegative support after translation. The calculation is equivalent to the direct asymmetric argument of [2634, §2][wulff], which even allows signed closed walks. No graph or certificate from that collapsed-Cox theorem is used here.

For each internal interface \(ij\) choose bodies satisfying \(K_i-K_j\subseteq \overline B(0,1)\). Its two costs paid in (1) sum to at most one per unit of length since
\[
 h_{K_i}(\nu)+h_{K_j}(-\nu)=h_{K_i-K_j}(\nu)\le1.
\]
On side \(s\) with outward normal \(n_s\) and the recorded incident labels \(I_s\), all wall contributions sum to at most \(z_s=\max_{i\in I_s}h_{K_i}(n_s)\): their nonnegative interval lengths sum to one. Negative supports are kept exactly. Only the proof of (1) uses translated bodies; edge compatibility and wall supports use the bodies at their actual recorded positions. Consequently
\[
       L\ \ge\ \sum_i 2\sqrt{|K_i|/10}-\sum_{s=0}^3z_s.            \tag{2}
\]
This support-polygon comparison is a known technique; see also the [external nine-region research draft, §7][nine]. Neither that draft's results nor its numerical comparisons are assumed.

A witness record contains graph indices and ten finite grid polygons on scale \(S=10^6\). Each polygon is the convex hull either of listed integer vertices (kind 0), or of the adjacent-pair intersections of its listed support lines (kind 4 or 8). The latter is only notation for an integer vertex construction: use the ordered normals \((1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1),(0,-1),(1,-1)\), or every second normal for kind 4. Every consecutive determinant is one, so the intersection coordinates from Cramer's rule are integers. The hull and every score are recomputed from the resulting vertex sets; no claims about the original support-line values or floating-point proposer are taken as proofs.

The verifier checks every cross-vertex squared distance on every adjacency required by **any** of the listed graphs, using exact integers and threshold \(S^2\). This suffices because the difference of two hulls is the convex hull of all cross-vertex differences. All supporting values for wall maxima use exact integer dot products. If \(T_i\) is a shoelace doubled area in grid units, then the \(i\)-th numerator of the positive sum in (2), rounded **down** to denominator \(S\), is \(\operatorname{isqrt}(\lfloor T_i/5\rfloor)\). Thus the replay verifies an entirely integer numerator strictly greater than \(4{,}229{,}706\) for each covered graph. A polygon witness may support more than one graph; every recorded graph must be covered once, and may not be an index from a different word.

## 4. Coverage and inference

| Marked word | Graph orbits | Integer-body graphs | Separate 2775 | Polygon records | Literal leaves | Literal bytes | Weakest static floor numerator (scale $10^6$) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `000001111` | 2514 | 2514 | 0 | 136 | 3 | 94449 | 4231592 |
| `000010111` | 5005 | 5005 | 0 | 393 | 9 | 263512 | 4230732 |
| `000011011` | 2514 | 2514 | 0 | 242 | 6 | 161079 | 4229835 |
| `000100111` | 5005 | 5005 | 0 | 565 | 12 | 376224 | 4229777 |
| `000101011` | 5005 | 5005 | 0 | 922 | 20 | 618619 | 4229813 |
| `000101101` | 2514 | 2514 | 0 | 450 | 10 | 296997 | 4229942 |
| `000110011` | 2514 | 2514 | 0 | 411 | 9 | 267602 | 4230344 |
| `001001011` | 5005 | 5005 | 0 | 1129 | 25 | 789893 | 4229721 |
| `001010011` | 2514 | 2514 | 0 | 681 | 15 | 455063 | 4229722 |
| `001010101` | 2514 | 2513 | 1 | 936 | 24 | 714597 | 4229770 |
| **All** | **35104** | **35103** | **1** | **5865** | **133** | **4038035** | **4229721** |

Thus all 35,104 orbits have a physical lower bound at least \(4.229721\), strictly above the upper comparator.

The sole nonstatic case is the graph with index 4835 of the balanced word 001010101. The checker verifies its exact edge list matches [2775 v2][special]. The actual minimizer's circular/straight interfaces, volume stationarity, \(120^\circ\) junctions, wall transversality, and labeled Jordan chambers meet all hypotheses of that result; its bound \(L\ge4.234540355\) needs no additional pressure or length assumption. In no other word or graph is a missing record waived. Every candidate in the roster therefore exceeds the public upper comparator from [2543][upper], proving the theorem.

The result does not exclude one wall-free chamber if a label fragments, does not exclude \(x>0\), and does not decide two or more wall-free chambers. It is not a proof of the ten-cell optimal perimeter or its uniqueness.

## 5. Reproduction and provenance

Run \(\texttt{sha256sum -c SHA256SUMS}\) from the packet and \(\texttt{python3 -IB verify.py}\); compare standard output with \(\texttt{replay.txt}\). Normal replay reads the literal ASCII JSONL leaves in lexicographic order. In memory, \(\texttt{--stream}\) takes one JSON \([{\rm basename},{\rm text}]\) line per leaf, in the same order, then the literal \(\texttt{null}\). A row in a data leaf is \([{\rm graph\ index\ list},{\rm kind},{\rm array\ of\ 10\ integer\ geometry\ records}]\), all exact data. The replay prints the byte size, SHA-256, witness-row count and number of targets for every leaf, followed by the coverage and weakest integer numerator for each word. The floating-point convex optimization used to propose the witnesses is not used by the proof checker. No uploaded or unverified certificate from a different branch is an input.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[special]: https://github.com/blakestone-x/math/blob/bebcaa90b07fca61d1fc6797d832e497c8f8a8d2/Square-Partitions/ten-square-topology-4835-curvature-reversed-wulff-2775/theorem.md
[wulff]: https://github.com/blakestone-x/math/blob/b93a6f29c9be4ef1848d31d450d5a4bf98768cc9/Square-Partitions/ten-square-three-zero-asymmetric-wulff-2634/README.md
[nine]: https://github.com/aishvar/square-partition/blob/17450a039deaec61f5935451dff2e1f317875102/regular-polygons/source/square-nine.tex
