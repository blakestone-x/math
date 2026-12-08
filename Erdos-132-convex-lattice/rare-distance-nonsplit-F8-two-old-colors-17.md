# A proper threshold cannot have two colors in the nonsplit residue-F8 norm

**Reduction.** Suppose an Erdős–Pach #132 counterexample on 17 points has an unramified nonsplit metric \(L/K\) at a dyadic completion with residue field \(\mathbb F_8\). Then no nonempty proper valuation threshold can have exactly two actual colors. This builds on the [proper-tier reduction](rare-distance-nonsplit-F8-proper-tiers-17.md), which excludes all proper thresholds except the diameter alone or the diameter plus one frequent color. The present note does not exclude all-one-valuation configurations or the separate two-valuation case with diameter alone deeper. No restriction is imposed on the ramification index of the base \(K/\mathbb Q_2\) or the global degree of the ratio field.

## 1. The two deeper colors force three rhombi

Suppose a proper threshold has two actual colors, necessarily the diameter \(\Delta\) and a frequent smaller color of length \(r\). Every threshold cluster holds at most four points, since five points at two distances would form a regular pentagon and force the impossible \(\sqrt5\) in residue-\(\mathbb F_8\) \(K\). The total number of within-cluster pairs is at least 22. The only partitions of 17 with cap four achieving that are \(4+4+4+4+1\) and \(4+4+4+3+2\): with at most two size-four groups the pair cap is \(2\binom42+3\binom32=21\); with three groups of four the remaining five must split \(3+2\) to obtain 22.

The short color contributes at least 18 pairs. On groups of size three or less it contributes at most the population, so some size-four group has at least five short edges. Six would be a planar equidistant \(K_4\), impossible. The five-edge shape is two equilateral triangles on opposite sides of their common edge (the two circle intersections for that edge), hence a rhombus with four unit-side edges and a short diagonal of length \(r\), and long diagonal \(\Delta=\sqrt3r\). In particular the old squared ratio is 3. At ratio 3 the [pinned exact four-point shape check](https://github.com/blakestone-x/math/blob/936069450557cfa76826faad8ea5778cdb3ec0f3/Erdos-132-convex-lattice/verify_f16_two_deep_shapes_17.js) leaves only this rhombus or the centered equilateral triangle with the three short radii. Their short-edge counts are five and three respectively.

For \(4+4+4+4+1\), hitting 18 short edges requires at least three rhombi. For \(4+4+4+3+2\) all three size-four groups must be rhombi, since otherwise the short count is at most \(5+5+3+3+1=17\). Thus up to relabeling the root child populations have one of three types, where an \(R\) marks a required old rhombus:
\[
 (4_R,4_R,4_R,4_R,1),\qquad
 (4_R,4_R,4_R,4,1),\qquad
 (4_R,4_R,4_R,3,2).
\]

Both old squared colors have the same difference valuation \(j\) because their ratio 3 is a local unit. They are the deepest colors in the proper threshold. There must be a shallower occupied valuation; if there were at least two shallower occupied valuations, the threshold containing \(j\) and the next shallower occupied level would be proper with at least three colors, contradicting the preceding proper-tier theorem. Hence there are two occupied levels, separated by a possibly empty interval of integer depths. The old groups are precisely the children at the shallower occupied level.

## 2. Four cross colors for every pair of old rhombi

Fix two rhombi in distinct old children, and let their common cross valuation be \(k<j\). Work in the unramified norm field \(L\), with a base uniformizer \(\pi\). Let \(\zeta=(1+\sqrt{-3})/2\). A rhombus is a complex affine image of \(\{0,1,\zeta,1+\zeta\}\); orienting and labeling appropriately absorbs conjugation into its multiplier. The equilateral subtriangle gives \(\zeta\) by a quotient of side vectors in the metric field. It reduces to a primitive cube root and the four template digits in each rhombus range exactly over the subfield \(\mathbb F_4\) of \(\mathbb F_{64}\). All nonzero differences of those template digits are units, and the actual multipliers have valuation \(j\) because the internal difference valuation is \(j\).

Choose the two affine origins \(z_0,w_0\), put \(T=(z_0-w_0)/\pi^k\), and put \(m=j-k\ge1\). Write the multipliers as \(\pi^j a,\pi^j b\) with \(a,b\) units. After division by \(N(\pi)^k\), a cross squared color is the norm of
\[
                T+\pi^m(a u-b v),
        \qquad u,v\in\{0,1,\zeta,1+\zeta\}.
\]
The order-\(m\) digit after subtracting \(N(T)\) is the sum
\[
      f(\bar u)+g(\bar v),\qquad
      f(x)=\operatorname{Tr}_{\mathbb F_{64}/\mathbb F_8}(\alpha x),\quad
      g(x)=\operatorname{Tr}_{\mathbb F_{64}/\mathbb F_8}(\beta x),
\]
with nonzero \(\alpha=\overline{T^\sigma a}\), \(\beta=\overline{T^\sigma b}\), and the minus sign annihilated by characteristic two. The norm term quadratic in the perturbation has valuation at least \(2m>m\), and so vanishes at this digit. Since \(\sigma\) acts as eighth power on residues and restricts to squaring on \(\mathbb F_4\), these trace maps on \(\mathbb F_4\) are \(x\mapsto\alpha x+\alpha^8x^2\) and similarly for \(\beta\). Each is additive with at most two kernel elements. If either has rank two over \(\mathbb F_2\), fixing the opposite point gives four distinct varying digits and hence four colors. If both have rank one and distinct images, their sum has four values and gives the same conclusion.

In the remaining rank-one case their images coincide; each map partitions its four vertices into two pairs, and there are two cross digit classes. Each class consists of two disjoint \(K_{2,2}\) blocks between the matched pairs. At most three exact cross colors would make one digit class monochromatic across both of its \(K_{2,2}\) blocks. The geometric argument here is the same elementary chord argument as in [the pinned split-rhombi lemma](https://github.com/blakestone-x/math/blob/936069450557cfa76826faad8ea5778cdb3ec0f3/Erdos-132-convex-lattice/rare-distance-split-rhombi-four-cross-colors.md), and does not need a split metric:

- Four equal cross distances between two nondegenerate chords force the chords to have a common midpoint and perpendicular directions (each chord lies on the other's perpendicular bisector). The common squared cross length is one quarter of the sum of squared chord lengths.
- A rhombus pairing into two chords is a diagonal pairing, whose two chords have the same midpoint, or an opposite-side pairing with distinct midpoints. The two rhombi must use the same type if both corresponding chord midpoints coincide.
- If both use diagonals and match long to short, the cross squared length is \((3r^2+r^2)/4=r^2\), impossible at a shallower level. If both match like lengths, one cross square is \(r^2/2\) and the other \(3r^2/2\), not the single color required in this digit class.
- If both use opposite sides, their centers coincide as means of the two corresponding side midpoints. Put this center at the origin and let \(m_0\) be a common paired midpoint, \(|m_0|=r/2\). A side direction \(e\) has \(|m_0\cdot e|/|m_0|=1/2\), by subtracting the squared norms of its two endpoints, whose distances from the center are \(r/2\) and \(\sqrt3r/2\). Such unoriented directions have angles \(60^\circ,120^\circ\) to \(m_0\), and no two are perpendicular. This contradicts a monochromatic \(K_{2,2}\).

Hence every pair of old rhombus children needs at least four actual cross colors in its one ordinary root norm residue.

## 3. Exact occupation and frequency impossibility

There are six actual colors above this two-color old threshold, all frequent. A root color belongs to one norm residue, because every root pair has the same difference-valuation level. If different rhombus pairs had different norm residues, they would require at least eight distinct cross colors in total. Thus **all pairs of old rhombus children have one common norm residue**, which must carry at least four of the six frequent colors and at least 72 pairs.

Normalize the first two rhombus digits to \(0,1\) by affine change in \(\mathbb F_{64}\), scaling all norm residues by the same nonzero scalar; the distinguished residue becomes 1. A third rhombus digit \(x\) has \(N(x)=N(x+1)=1\) for the norm \(N:\mathbb F_{64}\to\mathbb F_8\), so its trace is 1 and it is a root of \(X^2+X+1\). It can be taken to be one chosen root \(\omega\), because Frobenius swaps the two roots while preserving the necessary norm frequency tests. If a fourth rhombus occurs it occupies \(\omega^2\). The other child digits are arbitrary distinct elements of \(\mathbb F_{64}\) not already occupied.

The [standalone checker](verify_nonsplit_F8_two_old_colors_17.js) validates the polynomial field \(\mathbb F_2[X]/(X^6+X+1)\), the seven nonzero norm values and their size-nine fibers, and the two solutions to \(N(x)=N(x+1)=1\). It tests every remaining child digit for each weight type. For each nonzero norm residue \(\lambda\), its exact weighted pair count is \(E_\lambda=\sum_{i<j:\,N(a_i-a_j)=\lambda} w_iw_j\). We require \(E_1\ge72\), every occupied residue to have \(E_\lambda\ge18\) (every root color is frequent), and \(\sum_\lambda\lfloor E_\lambda/18\rfloor\ge6\). These are only necessary frequency counts; no geometric boards are inferred from intermediate counts.

| Old child type | Digit boards | Root pairs | Distinguished residue at least 72 | All active residues at least 18 | Six-color capacity pass |
|---|---:|---:|---:|---:|---:|
| \(4_R,4_R,4_R,4_R,1\) | 60 | 112 | 60 | 0 | 0 |
| \(4_R,4_R,4_R,4,1\) | 3,660 | 112 | 150 | 0 | 0 |
| \(4_R,4_R,4_R,3,2\) | 3,660 | 114 | 192 | 0 | 0 |

This excludes the two-color proper threshold, independently of the unexamined all-one-valuation and diameter-alone deeper cases.

Replay with Node.js 18 or later, no packages or data:

    node verify_nonsplit_F8_two_old_colors_17.js
