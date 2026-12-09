# No contactless short-middle crossing with exactly two shared novel labels and incidence counts 2+3

**Theorem.** Let a planar set with at most eight distances have diameter vertex-cover number at least four and a degree-four diameter vertex \(O\) with successive short-arc gaps \((a,b,a)\), \(0<b<a\). No true crossing with zero extreme contacts can reveal all three novel squared labels across its two arc lists when one endpoint reveals two novel labels, the other three, and exactly two are shared. The one-contact and two-contact cases, other distributions, and the other gap chambers are outside this packet.

## Exact profiles, radius choices, and rank

Use the [degree-four lens geometry](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), the [short-middle angular profiler](../d4-symmetric-short-middle/README.md), and the [earlier all-shared exact projection](../d4-symmetric-short-middle-all-shared-three-zero-single/README.md). The profiler uses the same Fourier–Motzkin and angular inverse monotonicity constraints; the generator selects exactly the zero-contact full-palette profiles with novel counts 2 and 3. Since the union has three novel labels, their intersection has exactly two. It outputs 239 projected rows, including 31 equal-radius rows. Grouping by the actual two arc incidence lists yields 161 distinct list pairs. Every allowed global order and radius comparison sign is retained. We need not impose the profiler's angular-ratio subinterval at the later stage: omitting it can only keep extra candidates.

The palette is complete, so each squared radius takes one of the seven nonunit labels. In any projected row the ordering of the two chosen radial labels must agree with the row's radius sign. When that sign is zero the two radii use the identical label. Keep every radial pair compatible with at least one projected row; this gives 3,181 pairs (133 with equal radii), rather than all \(161\cdot49\). The check on the final geometric support again uses a common order and radius sign from a single row.

As in the [symmetric affine toolkit](../d4-symmetric-long-middle-three-novel-fibers/README.md), rotate the anchors to arguments \((-c,-d,d,c)\) and put
\[
 c=a+b/2>3d,\quad d=b/2,\quad
 \lambda=\sin c/\sin d,\quad \mu=\cos c/\cos d,\quad
 D=\lambda^2-\mu^2,\quad H=(1-\mu^2)/D.
\]
We have \(0<d<\pi/18\), \(0<c<\pi/6\), \(0<\mu<1\), \(\lambda^2H<1/4\), and \(\lambda>3-4H\). In particular \(\sin^2d<(\pi/18)^2<(11/63)^2<1/32\), so \(\lambda>23/8\). Here no upper cap of three is imposed on \(\lambda\). Put \(J=\lambda^2-1,\ T=1-\mu^2\). The old squared numerators over \(D\), ordered by spans \(b,a,a+b,2a+b\), are \(4T,\ 2(D-\mu J-\lambda T),\ 2(D-\mu J+\lambda T),\ 4\lambda^2T\); the unit has numerator \(D\).

For either endpoint's four arc incidence squares the affine row is \(W=(1,-\lambda,\lambda,-1)\). Its chosen radial square \(\rho\) enters the linear radius equation with coefficient row \(U=(1,-\mu,-\mu,1)\) and right side \(2(1-\mu)(1+\rho)\). The two affine rows are independent in every retained placement. In these mixed \(2+3\) patterns one novel label is private to the endpoint with three novel hits. A minor using its column and any nonzero coefficient of the other affine row already proves independence. The radius equations provide two \(3\times3\) minors on the three novel values; at least one is nonzero at every physical phase. The exact rank verifier checks the 59 arc placements and 526 ordered radial coefficient types. After removing only geometrically nonzero common factors as in the affine toolkit, specialize each possible common determinant phase. There are 68 resultant-root occurrences, 41 in the coarse \(\lambda,\mu\) box, and none satisfy the strict short-chamber inequalities. There is no vertical exceptional family. Thus the two minor charts suffice without a generic-rank assumption.

## Projection and exact specialization

On each chart \(\Delta\ne0\), use Cramer's rule and the unused radial-row consistency, both radius norm equations, and the unit crossing norm equation, exactly as in the [all-shared three-novel calculation](../d4-symmetric-short-middle-all-shared-three-zero-single/README.md#exact-bivariate-projection). For clarity, all arc and radial numerators have denominator \(K=D\Delta\). If \(N_0,\ldots,N_3\) are one endpoint's arc numerators, set \(X'=N_0+N_3-N_1-N_2,\ Y'=N_0-N_3\). The scaled coordinates are \(X=X'/[4(1-\mu)K]\), \(Y=Y'/[4\lambda K]\). Thus the cleared norm equation with radial numerator \(N_\rho\) is
\[
 D\lambda^2 T(X')^2+D(1-\mu)^2J(Y')^2-
 16\lambda^2(1-\mu)^2TJK N_\rho=0 .
\]
The crossing equation takes the differences of the two coordinate numerators and sets \(N_\rho=K\).

Strip only factors of the nonzero product \(\lambda\mu DTJ\Delta\). A nonzero constant equation excludes a chart. If a remaining equation depends only on \(\lambda\), use it for projection; otherwise factor one equation of least degree in \(\mu\) and for each factor take the nonzero \(\mu\)-resultants with the other equations and their gcd in \(\lambda\). Any common factor with no projected condition is reported as an unresolved curve, not ignored. No unresolved curve occurs in any chart. Use all real roots above \(23/8\) of the surviving irreducible phase factors and specialize each exact field in the original stripped equations. Their common scalar gcd is always linear or quadratic in this replay; a zero system or higher degree is not accepted. Quadratic roots and the real embeddings of phase fields are handled exactly with the signed radical and Sturm method of the linked packet.

The final tests check the strict short-chamber inequalities, chart denominator, unit-radius bounds, positive and distinct novel palette, the two strict arc orders, and one retained projected order and radius sign. The extreme-ray tests are also necessary:
\[
 \mu(1-H)Y_P+\lambda H X_P<0,\qquad
 \mu(1-H)Y_Q-\lambda H X_Q>0 .
\]
They follow from the cross-products with the two extreme anchor rays after multiplication by \(\sin d\cos d>0\). These tests leave **zero physical supports**, so no eighth-point extension check is needed.

| List-pair index range | Radius pairs | Minor charts | Charts with phase factors | Exact scalar specializations | Distinct phase factors within shard |
|---|---:|---:|---:|---:|---:|
| \([0,54)\) | 1099 | 2198 | 212 | 214 | 47 |
| \([54,108)\) | 1053 | 2106 | 145 | 145 | 43 |
| \([108,161)\) | 1029 | 2058 | 137 | 137 | 28 |
| Total | 3181 | 6362 | 494 | 496 | not summed |

**Replay.** Run the paired Node profile generator, Python 3/SymPy 1.14 rank verifier, then the phase verifier. The latter can be run in three independent ranges by passing the start and stop indices (or with no arguments for all three ranges in order). Compare their concatenated stdout to the paired receipt. Both Python programs regenerate the exact profile input from the same Node file and check its digest.

Together with the [one-contact](../d4-symmetric-short-middle-shared-two-two-plus-three-one/README.md) and [two-contact](../d4-symmetric-short-middle-shared-two-two-plus-three-double/README.md) exclusions, this leaves no short-middle full-palette crossing sharing exactly two novel labels in a seventeen-point counterexample. Combined with the other short-middle results, the remaining full-palette crossings must have the shared-one two-plus-two distribution and at most one contact. This remaining distribution is not excluded here.
