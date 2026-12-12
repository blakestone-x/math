# The all-monochromatic all-root F64 palette cannot have proper binary span

**Restricted scope.** Consider the split unramified residue-\(\mathbb F_{64}\) model for a hypothetical 17-point Erdős–Pach counterexample, **all pairs root**, with **eight active product residues**, so that every residue has just one actual squared color. The palette has full binary affine span. This note does not exclude the seven-residue case (one doubled hue), the full-binary-span case, or any deeper layer.

By the preceding [binary-span bounds](erdos132-f64-all-root-binary-span-bounds.md), a proper binary affine palette is a linear hyperplane, and the translated span \(W\subset E^2\), \(E=\mathbb F_{64}\), of the residue sites has binary dimension six and is maximal totally singular for \(Q_\ell(x,y)=\operatorname{Tr}(\ell xy)\) for some \(\ell\ne0\). Rescale the second coordinate to take \(\ell=1\), changing every product by one common scalar but not its multiplicity. We show that a proper-span configuration cannot have seven frequent monochromatic hues and an eighth active hue.

## A difference-multiplicity upper bound

For a nonzero difference \(w\in W\) with \(q(w)=w_x w_y\ne0\), let \(m_w\) be the number of unordered site pairs at that binary difference. These pairs are disjoint, hence \(m_w\le8\).

In fact every \(w\)-pair is contained in one single affine \(E\)-line of direction \(Ew\). For otherwise two distinct \(w\)-pairs can be represented as \(p,p+w\) and \(p+z,p+z+w\) with \(z\notin Ew\). The four sites give a binary parallelogram. All three pairs of opposite real lengths are equal because every product hue is monochromatic. The four distinct real points are therefore a rectangle by the centered orthogonal-vector argument of the earlier parallelogram obstruction. Its squared lengths satisfy the Pythagorean relation, which passes to the commonly scaled products and then to residues. This forces
\[
       q(w)+q(z)+q(w+z)=w_x z_y+w_y z_x=0.
\]
But the last equality would make \(w,z\) \(E\)-dependent, a contradiction.

The affine line intersects \(W\) in one coset of \(W\cap Ew\). We have proved the necessary cap
\[
       m_w\le \min\!\left(8,\frac{|W\cap Ew|}{2}\right).
\]
For each hue \(r\ne0\), sum this over all nonzero \(w\) with \(q(w)=r\), defining its capacity \(C_r\). This overcounts possible edges and uses no assumption about which sites of \(W\) are occupied. Every frequent hue must have \(C_r\ge18\).

## Complete trace-hyperplane parameterization, with both projection ranks checked

Let \(X\) be the first projection of \(W\), of binary rank \(j=5\) or 6 because it contains 17 distinct digits. The vertical kernel is \(X^\perp\) for the absolute trace pairing, by inclusion (isotropy) and dimension (maximality). When \(j=5\), normalize \(X=H=\ker\operatorname{Tr}\) by opposite scalars on the two coordinates; this preserves all products. Then \(X^\perp=\{0,1\}\). When \(j=6\), \(X=E\) and its orthogonal kernel is trivial.

The graph modulo the vertical kernel is specified by a linear map \(X\to E/X^\perp\). Via the trace pairing this is a bilinear form on \(X\), and \(Q_1\) vanishing makes it alternating. Conversely each alternating form supplies a unique such graph and hence \(W\). Enumerate all \(2^{10}\) forms for \(j=5\) and \(2^{15}\) for \(j=6\). The checker constructs every vector of \(W\), including both vertical choices in the rank-five case, then counts the **actual** second projection by taking a set of values. Reject it if its rank is less than five.

The two projection ranks of an eligible form are in fact equal. The image modulo \(X^\perp\) has the rank of its alternating form, which is even; the actual second projection has dimension \(\operatorname{rank}A+(6-j)\). For \(j=5\), that dimension is at least five only at rank four, and is then five. For \(j=6\), it is at least five only at rank six. The checker independently asserts both second-projection sizes, rather than treating them as the first ranks.

## Exact capacity check

All operations below are in the binary polynomial model \(\mathbb F_2[Z]/(Z^6+Z+1)\). For each eligible \(W\), the nonaxis vectors on each \(E\)-line through zero are grouped by the slope \(y/x\). Within such a group of \(g\) nonzero vectors, \(|W\cap Ew|=g+1\); the capacity calculation uses exactly the displayed cap. The complete census is:

| First/second binary projection rank | Eligible alternating forms | Number of hues with capacity at least 18: form counts |
|---:|---:|:---|
| \(5/5\) | 868 | \(0:862,\ 1:3,\ 2:3\) |
| \(6/6\) | 13,888 | \(0:13{,}692,\ 1:189,\ 7:7\) |

Thus the only forms with capacity for seven frequent monochromatic hues are seven rank-six forms. The checker verifies each is the scalar norm graph \(y=a x^8,\ a\in\mathbb F_8^\times\), whose entire nonzero product palette in \(W\) is \(\mathbb F_8^\times\). It supplies only seven hues in total, not the required eight active monochromatic hues. This completes the exclusion.

The standalone \(\texttt{node verify_f64_all_root_trace_hyperplane_mono_17.js}\) checks the form census, both actual projection ranks, capacity histograms, and identification of the seven norm graphs. This search is over just \(2^{10}+2^{15}\) alternating forms, not ambient palettes or site subsets. The monochrome assumption is essential to the parallel-pair argument; no inference is made here when one hue carries two colors.
