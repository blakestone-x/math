# Dependency and multiplicity checks

The complete argument is in [theorem.md](theorem.md), [selection.md](selection.md), [incidences.md](incidences.md), and [conics.md](conics.md). None of the previously proposed intermediate prefix exponents is an input.

## Dependencies

* The repository input is [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md): with at most $\lfloor n/128\rfloor$ rare distances, take $Q=n^{1/6}/2^{16}$, so $2^{96}Q^6=n$. The circle occupancy cap is $2^{16}n^{5/6}$. The new shell argument removes all circles larger than $C n^{3/4}$ at the cost of deleting only $O(n^{11/12})$ sites **from the owner pool**, not from the original distance set.
* [Mathialagan, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2) covers all two-part cardinalities $\ge2$. Two-circle intersection bounds each size by $2J^2$ before replacing the logarithm by $O(\log(2J))$. [Chan–Har-Peled, Lemma 3.12](https://arxiv.org/pdf/2112.14829#page=9) applies to the two copies of a subset in the point-halfspace incidence graph; there are no self-incidences. This proves the hereditary bound without requiring a global maximum-degree estimate.
* [Csikós–Mustafa, Theorem A](https://drops.dagstuhl.de/storage/00lipics/lipics-vol189-socg2021/LIPIcs.SoCG.2021.28/LIPIcs.SoCG.2021.28.pdf#page=2) is used for the existence of matchings, not an algorithm. Disk traces have quadratic dual shatter function and both applications have even sizes.
* [Pach–de Zeeuw, Theorems 1.1–1.2](https://arxiv.org/pdf/1308.0177#page=2) applies respectively to quadratics without line or circle components and to distinct nonconcentric circles. The constants are uniform in the curves. The exceptional components are handled separately.
* The crossing estimate, concentric-shell summation, real-line projection, conic-overlap lemma and rectangular frame estimates are proved in this packet. The additional historical links in the theorem are not needed as black boxes.

## Points to check when reconstructing

1. Each unordered pair gives two incidence-graph edges. Degrees are global in $F_J$, never degrees after deleting heavy-circle sites. At a fixed vertex there are two choices of witness half, according to horizontal side. Each half is common to all violations on its side. One does not assume the same witness half for the two sides.
2. The low-crossing argument counts rank cuts, not physical interval lengths. The $O(\sqrt B)$ bound per disk is only for usable triples. Disjointness of the selected triples bounds the number of unusable owners for a fixed test site by $B$.
3. A test record can have two preimages for collinear sites. A failed congruence can likewise cut out a line or circle; the line cap and heavy-circle deletion are needed. After shape selection, both possible normalized orientations must be separated before using the common frame.
4. In (C4') the support is the minimum of two bounds. Three distances are needed **before** selecting a shape; two suffice **after** selection. Keep the ratio $\lambda=r/m$ of frames to test sites. Replacing $r$ by $m$ prematurely in the upper moments loses the power claimed here.
5. In (I3) count classes of multiplicity at least two. A generic projection only needs to separate the finite set of original intersections and the parallel intercepts. Extra incidences in the real image are safe. For $E_w^s$ there is no assumption of one class per $w$.
6. For (C7) the source pair $i,j$ belongs to a single large class. The conjugating frame $k$ ranges over **all** $r$ indices. Ordered pairs $k,l$ of distinct centers can repeat a displacement for different source pairs, but at fixed $w$ the rotation multiplicity is at most $W_w$: the rotation matrix and $i$ determine the full second frame. Angle summation costs $O(r^2 W_w m^{4/3})$ before the final Cauchy step. Equal centers are paid for separately by $R Z_{ij}$.
7. The conclusion is an asymptotic estimate with unevaluated constants. In particular the bounded number of nonrare distances in the shorter prefix is not asserted to be zero.
