# Eight cocircular points: regular polygons of orders 12 through 17

**Proposition.** Let B be eight points on a circle in a planar set X with at most eight distinct positive distances. Suppose the eight points are vertices of a regular h-gon with \(12\le h\le17\) and that B realizes all \(\lfloor h/2\rfloor\) chord lengths of that h-gon. Then:
- For \(h=12\), at most four points of X lie off the original circle.
- For \(h=13,14,15\), only the center can lie off the original circle.
- For \(h=16,17\), no point of X lies off the original circle.

This is a one-family obstruction for [Erdős–Pach #132](https://www.erdosproblems.com/132). The [preceding at-most-eight-cocircular theorem](../nine-circle-bound.md) means that if a 17-point counterexample has eight on a circle, nine further points lie off that circle. The proposition excludes the case in which those eight normalized angles occupy one coset of their angle-difference stabilizer of order 12 through 17. It does not exclude all eight-point circles.

For \(h=12,\ldots,15\) the hypothesis that B realizes every chord is automatic: B meets each step translate of itself, since \(2|B|=16>h\). For \(h=16,17\) we do use the full-chord hypothesis. It holds in the stated one-coset application: if A lies in one coset of its stabilizer H, then \(A-A\subseteq H\); since \(0\in A-A\) and \(A-A\) is H-invariant, \(A-A=H\).

## 1. Complete one-point candidate list

Normalize the circle to radius one, with \(\zeta=\exp(2\pi i/h)\). The old squared lengths, exactly those realized by B, are
\[
  D=\{2-\zeta^j-\zeta^{-j}:1\le j\le\lfloor h/2\rfloor\},
  \qquad q=8-|D|.
\]
At most q genuinely new squared lengths are available. A noncentral point P has any given distance to at most two circle vertices (two distinct circles meet in at most two points). In particular at least \(8-2q\ge4\) of its eight incidences to B are old. Choose any three such anchors, with indices \(i<j<k\) in the full polygon, and their prescribed squared lengths \(u,v,w\in D\) (repetitions of values are allowed).

Write \(x=P,\ y=\overline P\) in complex coordinates. Its squared distance to vertex \(\zeta^i\) is \((x-\zeta^i)(y-\zeta^{-i})\). Subtracting two known distances cancels the \(xy\) term. For example
\[
 (\zeta^{-j}-\zeta^{-i})x+(\zeta^j-\zeta^i)y=u-v .
\]
Together with the analogous equation for k this is a nonsingular two-by-two system. Distinct circle vertices are noncollinear, or one can factor the determinant as a nonzero multiple of the three pairwise root differences. Solve it by Cramer's rule, writing \(x=X_0/\Delta,\ y=Y_0/\Delta\), with all three numerators in \(\mathbb Z[\zeta]\). Requiring also the original distance u to anchor i gives the necessary absolute equation
\[
  (X_0-\Delta\zeta^i)(Y_0-\Delta\zeta^{-i})=\Delta^2u .
\]
An actual candidate satisfies both the subtracted and original equations. Therefore enumerating all \(\binom h3|D|^3\) assignments covers every noncentral off-circle point in every admissible B. The center is included separately; this is necessary because the two-hit bound for a given distance does not apply to it.

## 2. Finite-field prefilter, followed by exact geometric arithmetic

For speed the complete assignment list first passes through finite-field reduction. For each h use the following verified prime p and element g of order h:

| h | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|
| p | 229 | 313 | 281 | 331 | 337 | 409 |
| g | 18 | 27 | 32 | 4 | 30 | 5 |

The substitution \(\zeta\mapsto g\) gives a well-defined map on \(\mathbb Z[\zeta]\), since \(p\equiv1\pmod h\) and \(g\) has exact order h and thus satisfies \(\Phi_h(g)=0\). It extends to the Cramer coordinates on each row: the prefilter checks the reduced determinant is nonzero for every triple. The zero and old squared-length residues are all distinct in these reductions.

Keep a modular assignment only if it satisfies the absolute equation, and if the modular distances to *the full polygon* allow at least eight incidences covered by old square residues and at most q extra residues. The second check is simply the number of old incidences plus the sum of the q largest multiplicities of other residues. Every real candidate survives these checks: all its equalities reduce correctly, and collisions of distinct real distances can only merge modular classes, never make the required row disappear. In particular no modular deduplication is used to omit assignments.

All surviving assignments are then reconstructed and checked **exactly** in the cyclotomic field \(\mathbb Q(\zeta)\). The implementation avoids field division by representing all coordinates and squared lengths as ratios of polynomials modulo \(\Phi_h\), comparing by cross multiplication with their nonzero denominators. Points with \(xy=1\) are on the original circle, not new off-circle points. The center is represented separately by \(x=y=0\). Deduplicate the remaining coordinates only by exact equality in the cyclotomic field. For every retained coordinate, keep the exact distance-level masks on the full polygon, and remove it if no eight anchors can meet it under the q-new-length budget. All loops distinguish row counts, distinct exact points, and fixed anchor choices.

| h | Triple assignments | Absolute modular equation | All modular filters | Exact on-circle rows | Exact center rows | Distinct noncentral off-circle profiles on the full polygon |
|---|---:|---:|---:|---:|---:|---:|
| 12 | 47,520 | 3,100 | 2,968 | 1,980 | 220 | 48 |
| 13 | 61,776 | 2,886 | 2,860 | 2,860 | 0 | 0 |
| 14 | 124,852 | 4,662 | 4,004 | 4,004 | 0 | 0 |
| 15 | 156,065 | 5,940 | 5,460 | 5,460 | 0 | 0 |
| 16 | 286,720 | 8,016 | 7,280 | 7,280 | 0 | 0 |
| 17 | 348,160 | 10,251 | 9,520 | 9,520 | 0 | 0 |

All modular rows in the table pass the exact absolute equation, but this coincidence is not assumed by the checker. Rows for the center do not count its separate inclusion: for example if the radius is not old it cannot come from the three-known-length enumeration at all. This does not hurt completeness. When \(h=16,17\), the center is forbidden because the squared radius 1 is not a polygon chord (otherwise h would be divisible by six), and \(q=0\).

## 3. Exact packing for the potentially nonempty case

The global list for \(h=12\) has 48 noncentral off-circle points. It is essential not to infer the result merely from this global number. A fixed eight-point mask allows as many as 13 of them individually. To obtain a joint bound, enumerate every eight-point mask omitting vertex 0; since at least one vertex is omitted, every possible B can be rotated to that form. There are \(\binom{11}{8}=165\) masks for \(h=12\). All exact profiles and the center have been generated without fixing a mask, so rotation is a valid reduction.

For a given B, first discard points with individually more than q exact new squared lengths on B. Backtrack over subsets of the rest (including the center whenever its anchor distances fit). A partial subset tracks the union of its non-old squared lengths to the anchors and among its own members. When adding a point, include all its anchor distances and its distances to the partial subset. Reject if that exact union exceeds q. The data for pair lengths are computed in the same cyclotomic field, with no modular packing step. Distinct coordinate points are selected at most once, and every actual extension corresponds to a subset of the exact pool, so the computed maximum is an upper bound for X. For \(h=12\), the maximum over all normalized masks is four off-circle points including any center. For \(h=13,14,15,16,17\) the corresponding maxima are \(1,1,1,0,0\), as already supplied by the one-point argument.

## Replay and limits

Run erdos132-n17-eight-cocircular-regular-upper.js with Node.js 16 or later; it needs no packages. Small integer residues are used only in the necessary prefilter; reconstruction, point identities, squared-length identities, and packing are exact cyclotomic BigInt arithmetic. The companion replay lists the full per-order totals, including normalized masks and maximum packing size.

This scope is separate from the all-colors fourteen-point exclusion [on main](https://github.com/blakestone-x/math/blob/3ffe737a3f2cce13cf61e9e8c4ac4b2328edc6ae/Erdos-132-convex-lattice/n17-diameter-cover/all-colors-fourteen.md): it was obtained without using the latter's vertex-cover restriction. Orders 8 through 11, multiple occupied cosets, and the aperiodic eight-circle case are not excluded here.
