# Symmetric four-point gaps: all algebraic degrees are at most six

**Theorem (computer-assisted).** In a planar set with at least 17 points and at most eight distinct positive distances, any four collinear points with successive gaps \(a,b,a\), \(a,b>0\), have \(t=b/a\) algebraic of degree at most six.

This sharpens the [degree-12 bound](symmetric-sum-row-degree12.md). It does not classify the remaining ratios of degrees one through six. The [explicit 941 affine roots](symmetric-affine-exception-index.json) are a separate subset of a projection, not the complete set of candidate ratios.

## Generic radius palettes suffice at high degree

A set with a five-point line anywhere already has a quadratic ratio by the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) and the squared-spectrum argument in the degree-24 note. Suppose then that there is no five-point line, and the hypothetical ratio \(\tau=t\) is transcendental or of algebraic degree at least seven. It avoids the [941 affine roots](symmetric-affine-projection-degree24.md), all of which have degree at most four. Its realized affine palette has full rank, with two independent sum rows by the degree-12 proof. The ratio is in \((1/43,14)\) by the [real-tail exclusions](symmetric-four-real-tails.md).

Choose a Cramer basis including those two sum rows and at most two difference rows. With a common denominator \(\Delta(t)\) of degree at most 2, the palette numerators have degree at most 4. Substitute them into any realized radius tuple. Its two residual numerators have degree at most 5: the sum row has constant coefficients and the difference row has linear coefficients. Since they vanish at \(\tau\), both vanish identically. Thus at a degree at least seven there is no exceptional radius relation to track. The actual configuration comes from a generic full-rank critical palette in the prior [specialized affine enumeration](symmetric-four-finite-algebraic.md).

## A finite list of geometric nonedges to protect

The verifier reuses that exact modular affine enumeration, and for each critical full-rank palette reconstructs a formal Cramer basis from its active tuples, taking as many independent sum rows as possible. If there are fewer than two independent sums, the palette cannot be the realized one by the degree-12 lemma. If it has four independent sums, its denominator is constant and its palette and horizontal numerators have degree at most 2. The canceled pair-vs-color polynomial below then has degree at most six, so none of its nonzero specializations can vanish at \(\tau\). The previous modular rejection suffices for this branch.

For the remaining palettes, test each required strict palette inequality and each stationary profile height. Write their signs as signs of polynomial numerators, using the square of the Cramer denominator when needed. For the upper ratio side substitute \(t=(1+14u)/(1+u)\); for the lower side use \(t=(1+u)/(43+u)\). The relevant \(u\) is positive. Multiplying by the denominator to the polynomial's degree gives a polynomial in \(u\) with the same sign. If all resulting coefficients are nonpositive, strict positivity is impossible. This discards some full palettes and some impossible profiles; it does not discard a palette just because of its numerical or modular order.

Form the graph of remaining stationary sign and reflection slots in the certified field \(\mathbb F_{p^2}\), using the eight specialized colors as allowed squared lengths. As in the earlier proof, coincident slots are kept and no sign is assumed to transfer. The clique search uses an ordinary increasing-index enumeration: a branch is skipped if too few slots remain, or if the first forbidden edge to a previously chosen slot is found. It records each such forbidden edge that actually prunes an attempted extension. There is no clique of size 13. To imply the same rejection for a real set it is enough to protect these specific nonedges, not every entry of the full graph.

For each recorded nonedge and each palette color form the [canceled polynomial](symmetric-sum-row-degree12.md)
\[
 P=\Delta\big((R+S-E)^2-4RS\big)-(R+S-E)XY+RY^2+SX^2.
\]
Here \(R,S\) are the first radius numerators, \(X,Y\) the horizontal numerators over \(2\Delta\), and \(E\) the palette numerator. The polynomial vanishes at each actual equality of that signed pair square with the color. If it vanishes identically and the actual heights are positive, the two square-root signs give distinct values at the real ratio. Thus an actual signed equality must hold identically for the corresponding lifted roots and must then appear as an edge after modular specialization. A field nonedge used against the actual configuration can therefore be restored only at a zero of a **nonzero** \(P\). This argument keeps both sign labels at all stages.

For nonzero \(P\), take its primitive square-free part and remove factors of \(\Delta\), since \(\deg\Delta\le2\). Polynomials of degree at most six cannot vanish at the hypothetical \(\tau\). For the others apply the same fractional-linear substitution. If all its transformed coefficients have the same weak sign and the constant coefficient is nonzero, it cannot vanish for positive \(u\). No polynomial survives these tests.

| Side | Critical full-rank palettes by sum rank 2 / 3 / 4 | Rejected by order | Rejected by height count | Geometry graphs searched | Guarded nonedges | Surviving polynomials |
|---|---|---:|---:|---:|---:|---:|
| \(t>1\) | 20 / 3,762 / 2,016 | 3,595 | 19 | 168 | 1,714 | 0 |
| \(t<1\) | 25 / 2,766 / 1,747 | 2,647 | 17 | 127 | 1,309 | 0 |

An actual configuration at \(\tau\) lifts and specializes to the same labelled graph as in the previous proof, with every guarded nonedge preserved by the preceding polynomial check. It cannot reach a 13-clique. This excludes every ratio of algebraic degree at least seven and every transcendental ratio.

**Replay:** [verify_symmetric_degree6_projection.js](verify_symmetric_degree6_projection.js) uses Node.js 18 or newer, without dependencies. It replays the exact modular traversal with the additional decisive-nonedge guard projection. The earlier finite-field and affine-projection verifiers are unchanged.
