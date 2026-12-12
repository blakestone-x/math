# The congruent axial–nonaxial residue, and the complete diameter-square exclusion

**Theorem.** No counterexample to the 17-point Erdős–Pach problem can have exactly four disjoint diameter edges with midpoint partition \(2+1+1\) when the four endpoints at the paired midpoint form a square. The corresponding nonsquare rectangles and all other open diameter geometries are not covered by this theorem.

The square proof has the following scoped reductions, all needed for the complete statement.

1. [Both side-parallel singletons](../two-one-one-square-two-side-parallel/README.md) are excluded by the axial-center lemma and two exact quartic support checks.
2. [One side-parallel singleton](../two-one-one-square-one-side-parallel-complete/README.md) is excluded even when the other is oblique.
3. In the all-oblique case, [a near/far anchor band of size at most two](../two-one-one-square-two-label-band-exclusion/README.md) is excluded. Thus exactly \(3+3\) near and far squared labels occur from the four singleton endpoints to the square, plus the square side and diameter levels 4 and 8 in the normalization \((\pm1,\pm1)\).
4. The [3+3 shape normal form](../two-one-one-square-all-nonaxial-exclusion/shape-normal-form.md) restricts nonaxial shapes. The [all-nonaxial exclusion](../two-one-one-square-all-nonaxial-exclusion/README.md) forces at least one axial endpoint. The [axial/distinct-shape exclusion](../two-one-one-square-axial-two-shapes-exclusion/README.md) excludes two distinct nonaxial shapes if there is an axial endpoint. Each oblique singleton has at least one nonaxial endpoint; two identical nonaxial shapes within an oblique diameter would give either a side-parallel segment or midpoint at the square center. Thus the only case left is two congruent axial–nonaxial singleton diameters, with the two nonaxial endpoints having the same major and unsigned minor.

This note excludes that last case by a four-profile exact check.

## 1. The four profiles and their seven target labels

Write \(r=\sqrt2\). In the unscaled square \((\pm1,\pm1)\), let \(A_0>1\) be the common axial major, and \(X_0>1,\ 0<Y_0<1\) the common nonaxial major and unsigned minor. The two singleton diameter equations are identical:
\[
 (A_0+X_0)^2+Y_0^2=8.
\]
The two singletons join opposite square ears. If their opposite-ear pairs are the same, the axial endpoints must be in opposite ears, otherwise they coincide. Their cross-distance forces \(A_0\le r\). If the two nonaxial endpoints' signed minors are opposite, the nonaxial cross-distance forces \(\sqrt{X_0^2+Y_0^2}\le r\), and then \((A_0+X_0)^2+Y_0^2<(A_0+\sqrt{X_0^2+Y_0^2})^2\le8\), impossible. Thus in this orientation the nonaxial minors have the same sign, normalized positive by reflection. If the singleton edges use different opposite-ear pairs, they use the horizontal and vertical pairs. Normalize the axial endpoints east and north. There are two signs for each nonaxial endpoint's minor; exchanging the axes exchanges the signs, so there are three unordered sign profiles.

Set \(z=Y_0/(2r+(A_0+X_0))\), so \(0<z<1/5\) since \(Y_0<1\) and \(A_0+X_0>\sqrt7\). Multiply all coordinates by \(L=1+z^2\). Then square vertices are \((\pm L,\pm L)\), and scaled coordinates have the polynomial form
\[
 A=r(1-z^2)+w,\quad X=r(1-z^2)-w,\quad Y=4rz
\]
for an unrestricted signed variable \(w\) (scaled half-difference of the majors). With this notation the same-ear profile is \((A,0),(-X,Y)\) and \((-A,0),(X,Y)\). A different-ear profile is \((A,0),(-X,h_1Y)\) and \((0,A),(h_2Y,-X)\) with \(h_i\in\{\pm1\}\). These are exactly the four profiles just derived.

The seven nondiameter targets are \(4L^2\) and the six labels from one axial endpoint and one representative nonaxial endpoint to the square. They are all distinct in a physical configuration because there are exactly three labels in each band. They exhaust the nondiameter palette; hence each of the four squared lengths \(C_i\) across the two singleton edges must be one of these seven. In particular no cross-distance may be \(8L^2\).

## 2. Project and lift exactly

For each of the four cross expressions, compute all monic irreducible factors in \(\mathbb Q(r)[w,z]\) of its differences from the seven targets. If a cross is identically a target, skip its group. A physical solution must make some factor vanish in each remaining group. No factor is common to all groups (checked exactly). For any candidate factor \(p(w,z)\) in the first group, if it is \(z\)-only it is already a projection factor. Otherwise, for each group not containing \(p\), take resultants in \(w\) of \(p\) against every factor in that group. Each such resultant is verified to be nonzero. If \((w,z)\) is a solution, one of these resultants must vanish for every such group; thus intersect the unions of monic \(z\)-factors and then take the union across \(p\)'s in the initial group. This includes all solutions and needs no assumptions about multiplicity. Discard \(z=0\).

There are 29 projected factor/profile instances. For 26 the standard Bernstein coefficients on the closed interval \([0,1/5]\) have a common strict sign; this is certified with rational arithmetic in \(\mathbb Q(\sqrt2)\), using \(a+b\sqrt2\) and comparing \(a^2\) against \(2b^2\) when needed. For each of the remaining three factors \(g(z)\), work explicitly in the field \(\mathbb Q(\sqrt2)[z]/(g)\). In this field take the monic gcd in \(w\) of the four products \(\prod_\ell(C_i-\ell)\), where \(\ell\) runs through the seven allowed labels; an identically zero product imposes no constraint. Coefficient arithmetic uses only polynomial remainders and extended-gcd inverses modulo \(g\). In each of the three cases the joint gcd is linear in \(w\). Substitute its root and reduce every old and crossing label in the quotient. Each case has a forbidden identity: a zero distance, an extra diameter, or fewer than seven distinct old nondiameter levels. These are checked directly, with the specific reasons printed in the receipt. The field computation is independent of the real embedding: every actual admissible root of \(g\) with \(r>0\) induces an injective field map, and the forbidden identities transfer.

Run the companion Python 3 / SymPy 1.14 verifier and compare its recorded output. It only constructs the fixed field \(\mathbb Q(\sqrt2)\); all other quotient fields are handled through explicit polynomial arithmetic. There is no coordinate census, range sampling, or floating-point sign decision. With all four profiles excluded, the full square \(2+1+1\) theorem follows from the dependency chain above.

## Corollary across all midpoint partitions

A 17-point counterexample whose diameter graph consists of **exactly four disjoint edges** cannot have two of those edges as the diagonals of a square, regardless of midpoint partition. A square pair shares a midpoint, so the only partitions are \(4,\ 3+1,\ 2+2,\ 2+1+1\). Partitions \(4\) and \(3+1\) are excluded by the [three-co-centered theorem](https://github.com/blakestone-x/math/blob/13e30957dd25e65cd79e18d2606577d2a8ff1366/Erdos-132-convex-lattice/n17-diameter-cover/three-co-centered-four-diameter-exclusion.md), which explicitly includes the four-co-centered case. Partition \(2+2\) with a square cluster is excluded by the [two-midpoint square theorem](https://github.com/blakestone-x/math/blob/0d3f2f758b591f0958f7640bfe6e99181d174ae4/Erdos-132-convex-lattice/n17-diameter-cover/two-plus-two-square-complete/README.md), since its eight endpoints already use at least nine squared levels rather than the allowed eight. The remaining \(2+1+1\) is the theorem above. This does not exclude nonsquare pairs or other diameter graphs.
