# Exact rectangle partitions with one exceptional area

**Abstract.** When all but one of the prescribed areas exceed an explicit threshold, the global minimum in a free-wall rectangle reduces to a choice between parallel strips and one wall-attached cap. The number of labels is arbitrary, and disconnected measurable competitors are allowed. The proof cuts along pure transverse fibers and extends the resulting subrectangles by constant-label collars so that known two- and three-label profiles apply.

## Theorem

Let \(\Omega=(0,W)\times(0,1)\), and prescribe \(k\ge3\) positive label areas summing to \(W\). Distinguish one of area \(a\) and denote the others by \(a_1,\dots,a_{k-1}\). Minimize the internal interface length \(L=\frac12\sum_i P(E_i;\Omega)\) over finite-perimeter partitions, with no wall cost and equality of sets up to null sets. Put
\[
  K=\sqrt{4\pi/3-\sqrt3},\qquad a_* = K^{-2},\qquad
  \phi(b)=\min\{1,K\sqrt b\},\qquad L_*=k-2+\phi(a).
\]
If every \(a_i>L_*\), then the minimum is precisely \(L_*\). In particular \(a_i>k-1\) for every \(i\) is a simpler sufficient condition. Every minimizer has one of these geometries:
- For \(a>a_*\), one full-height strip per label in any order.
- For \(0<a<a_*\), order the \(k-1\) ordinary labels in full-height strips. Choose two consecutive ordinary labels, enlarge their starting strips by \(a/2\) each, and put the exceptional label in the cap centered at their common cut on either long wall. The two circular arms of the cap meet the remaining straight cut at \(120^\circ\); this is the cap of [3079, §2][R3].
- At \(a=a_*\), both families occur and there are no others.

In physical coordinates with short side \(h\), divide areas by \(h^2\) and lengths by \(h\) before applying the theorem. The cutoff and sufficient area conditions are not asserted necessary.

![Strip and cap families, schematic](geometries.svg)

## 1. Upper bound and pure transverse cuts

Full-height strips cost \(k-1\). For \(a\le a_*\), use the cap geometry in the theorem: its wall tips are each displaced by \(\sqrt a/K\) from the original cut, and its depth is \(\sqrt{3a}/K\). These are at most \(a_*<1/2\) and \(\sqrt3a_*<1\), respectively. The neighboring starting widths \(a_i+a/2\) exceed \(k-2\ge1\), so the geometry fits. Each neighbor loses \(a/2\) to the cap, and the cost of the modified cut is \(1+K\sqrt a\) by [3079, §2][R3]. The total cost is \(k-2+K\sqrt a\). Thus \(L\le L_*\) for any minimizer; existence follows from [2673][Reg].

For almost every \(x\), the vertical fiber \(\{x\}\times(0,1)\) has a one-dimensional finite-perimeter partition. Call it mixed if at least two labels have positive length there; otherwise it is pure for its sole label. Every mixed fiber has at least one internal jump. Integrating the jump count by BV slicing gives a bound of \(L\) on the measure of the set of mixed \(x\). For ordinary label \(i\), the area it occupies in mixed fibers is at most this measure. Its set of pure fibers therefore has measure at least \(a_i-L>0\).

Choose one pure cut for each ordinary label, avoiding the null exceptional set where the two traces are not the sliced values or where any perimeter measure charges the cut. For the latter condition, the perpendicular lines are pairwise disjoint, so at most countably many receive positive measure. The generic BV slicing and gluing convention is as in [2608, Slicing and reflection][R2]. Sort the chosen cuts. They divide \(\Omega\) into two end blocks and \(k-2\) interior blocks, and their relative interface lengths sum to \(L\). Consecutive cuts carry distinct ordinary labels.

## 2. Cost of a block

Write \(b\) for the amount of exceptional label in a block. In an interior block retain its right trace label and the exceptional label, and merge every other label into its left trace label. Add one pure collar of length \(b+2\) at each end, carrying the corresponding trace label. The matching traces add no interface, and merging never increases perimeter.

For \(b>0\) the three positive areas of this extended rectangle are \(b\) and two numbers at least \(b+2\). It has width greater than one. In [3079, §1][R3], the corner branch is unavailable because the middle area exceeds \(1/\pi\), and the three-wall branch is unavailable because the sum of the smallest two areas exceeds \(2\), whereas its inverse chart satisfies \(S<1+M(\pi/3)<1.41\) in §4. Its exact minimum is therefore the strip-or-cap value \(1+\phi(b)\); the only equality geometries are those of the active entry or entries. If \(b=0\), the two-label Euclidean instance of [2608][R2] gives cost at least one and only a full-height cut in equality, since both areas exceed \(1/\pi\) and the height-one direction is uniquely shorter. This is again \(1+\phi(0)\). Thus in either case that lower bound holds for the original interior block.

In an end block retain the exceptional label but merge all the rest. Append a pure ordinary collar of length \(b+2\) at its interior cut. For \(b>0\), [2608][R2] gives \(\min\{1,\sqrt{\pi b}\}\ge\phi(b)\); it is strictly larger if \(0<b<a_*\). If \(b\ge a_*\), it equals \(\phi(b)=1\) and only a full-height straight cut minimizes, since \(a_*>1/\pi\). If \(b=0\) the lower bound is zero.

Writing the block masses as \(b_j\), we obtain
\[
 L\ge k-2+\sum_j\phi(b_j)\ge k-2+\phi\!\left(\sum_j b_j\right)=L_*.
\]
For the second inequality and its strictness, if two or more masses are positive and any term is already 1, the sum exceeds 1. Otherwise the strict inequality \(\sum_{b_j>0}\sqrt{b_j}>\sqrt{\sum_j b_j}\) gives strictness before capping the right side. Therefore equality forces the entire exceptional label into a single block.

## 3. Equality before undoing the collars

For an equality partition, each coarsened extended block attains its indicated profile, and merging loses no interface. In particular every geometric chamber of the extended minimizer is a connected open carrier up to null sets. Inside such a carrier any two original labels would require positive relative interface: zero total relative variation of their indicators makes each indicator constant almost everywhere there. Keep the original labels on the block and use its actual pure trace labels in the appended collars; then the original label on a carrier meeting a collar is the collar label. The retained exceptional carrier requires no unmerging.

Consequently a zero-mass interior block has just the straight separating cut of its two trace colors; a zero-mass end block is monochromatic. A positive-mass interior block has the cap if \(b<a_*\), two straight cuts if \(b>a_*\), or either at the tie. If the positive block is an end block, \(b<a_*\) is impossible by the strict bound above; otherwise it has a straight cut and the collar puts the exceptional strip at the real end of \(\Omega\). Across the selected pure cuts, the ordinary chambers of the same label join without seams. This gives exactly the global strip and single-cap families in the theorem.

The classical cap geometry and the exact two- and three-label results are prior work. The present scope is the reduction to these profiles uniformly in the number of labels and without a connectivity assumption. The primary [channel-foam equilibrium work][Foam] concerns a different setting. This theorem received an internal independent proof audit, not human peer review or formal verification.

[R2]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/anisotropic-rectangle-bv-profile-2608/README.md
[R3]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[Reg]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[Foam]: https://doi.org/10.1098/rspa.2024.0151
