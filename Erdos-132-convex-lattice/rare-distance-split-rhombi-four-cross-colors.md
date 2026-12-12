# Two deep Eisenstein rhombi in distinct split cells need four cross colors

**Lemma.** Work in an independently normalized dyadic split norm, as in [the split-grid theorem](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). Suppose two disjoint Euclidean rhombi have sides of length \(r\), one diagonal of length \(r\), and the other of length \(\sqrt3r\). Each rhombus lies in a single digit cell; their cells differ in both coordinates, so all cross pairs are root. Suppose their internal squared lengths \(r^2,3r^2\) belong to the deeper palette. Then the cross pairs determine at least four distinct squared colors. This uses a higher digit of the split norm, not merely its first root norm residue.

## 1. Projection and first cross digit

The metric class is Eisenstein, since a rhombus of this form contains an equilateral triangle. Put \(\omega=(1+\sqrt{-3})/2\), and take an oriented model of each rhombus as a complex affine image of
\[
           \{0,1,\omega,1+\omega\}.
\]
A conjugation of this set would only relabel the four-point template and exchange the two primitive cube roots below. The complex multiplier is in the metric field: it is a quotient of corresponding nonzero differences. The split projections are conjugate choices of \(\omega\), followed by the independent scale and translation normalizations, which can be absorbed into their two affine multipliers.

For the two blocks \(A,B\), use \(a_A,b_A\) and \(a_B,b_B\) for these nonzero projected multipliers in the \(U,V\) projections, respectively. Let their valuations be \((\alpha_A,\beta_A)\) and \((\alpha_B,\beta_B)\). Each block's four template points reduce to the four distinct elements of the residue subfield \(\mathbb F_4\) in either projection. In particular projected template differences are units; each block therefore has constant internal coordinate-difference valuations \((\alpha_i,\beta_i)\), both positive since it is in one digit cell. The normalized internal norm valuations agree for both blocks and both lengths (3 is a dyadic unit), say
\[
       \alpha_A+\beta_A=\alpha_B+\beta_B=k.
\]
Index each block's first template residues by \(t,s\in\mathbb F_4\); the companion projection sends them to \(t^2,s^2\), since the two \(\omega\) projections reduce to the two primitive cube roots.

Let \(U_0,V_0\) be the coordinate differences of the two affine origins corresponding to template zero. They are units because the cells differ in both digits. Let \(m=\min(\alpha_A,\beta_A,\alpha_B,\beta_B)>0\). For a cross pair, subtract the common base product \(U_0V_0\) from its normalized squared norm, divide by \(\pi^m\), and reduce. Expanding the product gives the sum of one map in the \(A\)-index and one in the \(B\)-index: the quadratic product of the perturbations vanishes at this digit because its valuation is at least \(2m\). In block \(i\), the \(U\)-term is present exactly if \(\alpha_i=m\), with nonzero coefficient \(\overline{V_0a_i/\pi^m}\) multiplying its template digit; the \(V\)-term is present exactly if \(\beta_i=m\), with nonzero coefficient \(\overline{U_0b_i/\pi^m}\) multiplying the square of its template digit. Signs at block \(B\) disappear in characteristic 2.

If only one term is present in some block, its map is injective on the four digits when the other block's point is fixed, so there are at least four cross colors already. Thus if there are at most three, a block attaining the minimum \(m\) must have both terms present. Its exponents are both \(m\), giving \(k=2m\). The other block also has both exponents \(m\) by their common sum and the definition of \(m\). Both maps are therefore of the form
\[
       L_i(t)=p_i t+q_i t^2,\qquad p_i,q_i\ne0.
\]
They are additive on \(\mathbb F_4\). Each has at most two kernel elements because this nonzero polynomial has degree two, and its image must have size at most three under the palette assumption. Hence each has image of size exactly two. If the images differed, their sum as distinct one-dimensional \(\mathbb F_2\)-spaces would have size four, again forcing four cross colors. Instead their images agree, and each map partitions its block into two pairs. The cross digit has two possible values, each specifying two disjoint \(K_{2,2}\)'s between the corresponding pairs of the two blocks. If there are at most three actual cross colors, one digit class must be monochromatic across both its \(K_{2,2}\)'s.

## 2. Why that monochromatic class is impossible

Four equal cross lengths between two chords force their midpoints to coincide and their lines to be perpendicular: each chord lies on the other's perpendicular bisector. In that situation the common cross squared length is one quarter of the sum of the two squared chord lengths.

Every partition of a rhombus into two pairs consists either of its two diagonals or of two opposite sides. A diagonal partition has equal chord midpoints; an opposite-side partition has distinct midpoints. Therefore if the two matched \(K_{2,2}\)'s are both monochromatic, the two rhombi must have partitions of the same type, as corresponding chord midpoints must coincide.

- If both partitions are diagonals and the short diagonal is matched to the long one, the cross squared length is \((r^2+3r^2)/4=r^2\), forbidden at root since it is a deeper color. If both match lengths to themselves, their cross squared lengths \(r^2/2\) and \(3r^2/2\) differ, although the digit class was monochromatic.
- If both partitions are opposite sides, the two rhombi share the same center, because that center is the mean of the two side midpoints. Take this center as origin, and a paired common side midpoint \(m_0\); it has \(|m_0|=r/2\). The corresponding equal-length side of either rhombus, in unit direction \(e\), has endpoints \(m_0\pm (r/2)e\), one with squared norm \(3r^2/4\) and one with squared norm \(r^2/4\) (the long- and short-diagonal vertices). Taking their difference yields \(|m_0\cdot e|=r/4\), or \(|m_0\cdot e|/|m_0|=1/2\). The two possible unoriented side directions make angles \(60^\circ,120^\circ\) to \(m_0\), and are never perpendicular to one another. This contradicts the required perpendicularity of the matched chords.

Both cases contradict the assumed single color for that digit class. Thus the cross edges need at least four colors.
