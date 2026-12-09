# Long-middle full-palette disjoint 1+2 crossings cannot extend to seventeen points

**Theorem.** Let a seventeen-point planar set with at most eight distances and diameter vertex-cover number at least four have a degree-four diameter vertex \(O\) with successive short-arc gaps \((a,b,a)\), \(0<a<b\). There is no true crossing whose two arc incidence lists jointly reveal all three novel squared labels and whose respective novel counts are one and two. Thus these lists cannot be disjoint in their novel labels while revealing the full palette. Zero, one, and two extreme contacts are all covered; this does not concern crossings with a shared novel label.

## Exact signed profiles and rank

Use the [degree-four lens geometry](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), the [long-middle angular profiler](../d4-symmetric-long-middle/README.md#2-exact-scarce-novelty-reduction), and the [full-palette affine/radial toolkit](../d4-symmetric-long-middle-three-novel-fibers/README.md). The paired profile script uses the same exact Fourier–Motzkin, radius and contact-rotor inequalities as the published long-middle profiler and then selects just the one-plus-two full-palette profiles. Their novel sets are automatically disjoint. There are 147, 96 and 76 signed projected rows with zero, one and two contacts, respectively. Grouping solely by the two directed lists gives 73, 40 and 46 list pairs. For every original sign, enumerate all interleavings of the four ordered old nonunit labels and three ordered novel labels that respect the orders of the two lists, then append the unit label. This enumeration can keep extra orders compared with the full angular profiler, but it cannot lose a physical order.

Each squared radius is one of the seven nonunit labels because the palette is complete. Keep a pair of chosen radial labels only if at least one of the global orders and radius signs associated with that list pair permits it. This gives 2,675, 1,744 and 1,644 pairs, respectively, including 364 equal-radius pairs in total. A support is checked against one common retained order and sign, not against separate favorable rows.

Center the anchor angles at \((-c,-d,d,c)\), \(c=a+b/2\), \(d=b/2\). Put
\[
 \lambda=\sin c/\sin d,\quad \mu=\cos c/\cos d,\quad
 D=\lambda^2-\mu^2,\quad T=1-\mu^2,\quad J=\lambda^2-1,\quad H=T/D .
\]
The long-middle constraints have \(0<d<c<\pi/6\) and \(c<3d\), hence \(1<\lambda<3\), \(0<\mu<1\), \(\lambda^2H<1/4\), and \(\lambda<3-4H\). The old squares ordered by the angle differences \(a,b,a+b,2a+b\) have numerators \(2(D-\mu J-\lambda T),4T,2(D-\mu J+\lambda T),4\lambda^2T\) over \(D\); the unit numerator is \(D\).

The two affine incidence rows with weights \(W=(1,-\lambda,\lambda,-1)\) are independent because each endpoint has a private novel label. The radius row weights are \(U=(1,-\mu,-\mu,1)\) and their right sides are \(2(1-\mu)(1+\rho)\) at each endpoint. The linked affine toolkit proves that some \(3\times3\) minor from the two arc rows and one of the two radius rows is nonzero at every physical phase, including isolated possible rank drops. Its rank check covers the present disjoint three-label patterns: they are nonreflected because their lists contain different novel sets. An identically zero individual minor may be skipped; the other chart still covers every point of that row.

## Exact phase and support reconstruction

In each chart \(\Delta\ne0\) use Cramer's rule for the three novel values, with denominator \(K=D\Delta\). Keep the unused radial-row consistency and three metric equations as in the [exact symmetric projection](../d4-symmetric-short-middle-all-shared-three-zero-single/README.md#exact-bivariate-projection). For reference, if \(N_0,\ldots,N_3\) are the four arc incidence numerators, put \(X'=N_0+N_3-N_1-N_2,\ Y'=N_0-N_3\). Then
\[
 X=x\cos d=\frac{X'}{4(1-\mu)K},\qquad
 Y=y\sin d=\frac{Y'}{4\lambda K}.
\]
The metric is \(X^2/(1-H)+Y^2/H\), so its cleared endpoint norm with radial numerator \(N_\rho\) is \(D\lambda^2T(X')^2+D(1-\mu)^2J(Y')^2-16\lambda^2(1-\mu)^2TJK N_\rho\). For the crossing norm take the differences of the two endpoint numerator coordinates and use \(N_\rho=K\).

The exact projection strips only factors of \(\lambda\mu DTJ\Delta\), which do not vanish in a chart. Use any equation already univariate in \(\lambda\), or factor an equation of least \(\mu\)-degree and take nonzero \(\mu\)-resultants with the other equations. The gcd of those resultants supplies a necessary \(\lambda\) condition for that factor, including degree drops. A factor without any nonzero projected condition would be recorded as a common curve. None occurs. For each irreducible phase factor isolate every real root in \(1<\lambda<3\), work in its exact field, and take the gcd in \(\mu\) of all original stripped equations. Powers of \(\mu\) in a specialized gcd may also be removed since \(\mu>0\). Every remaining nonconstant scalar equation is linear or quadratic in the replay. Test both real roots as applicable using a signed radical over the exact phase field and Sturm-refined sign checks.

Check the strict chamber signs, nonzero chart determinant, open unit radii, strictly ordered incidence lists, distinct positive novel labels different from the old ones, and compatibility with a retained global order and radius sign. The two directed extreme-ray signs are \(\mu(1-H)Y_P+\lambda H X_P<0\) and \(\mu(1-H)Y_Q-\lambda H X_Q>0\). Physical support occurrences here may duplicate a single support on the two charts; duplicates can only make the extension ledger longer.

## Exact extension gate

The complete palette is already on each retained support. Every additional point's distances to the three noncollinear references \(O,A_0,A_1\) therefore belong to its eight known labels. For an ordered squared assignment \(r_0,r_1,r_2\), set \(e=(1+r_0-r_1)/2,\ f=(1+r_0-r_2)/2\). In the same scaled coordinates the two subtracted equations are
\[
 \mu X-\lambda Y=e,\quad X-Y=f,\qquad
 Y=(\mu f-e)/(\lambda-\mu),\quad X=Y+f .
\]
The denominator is nonzero physically. Check the original radial norm and distances to the four other references in the exact phase/radical arithmetic. The two subtracted equations and the radial norm enforce the original squares at both anchors. Reject \(r_0=1\) because \(O\) already has exactly four diameter neighbors. No other assignment outside the palette can occur. Thus at most 512 generated assignments suffice, and every eligible candidate is tested exactly, with duplicates removed. Every surviving support occurrence has at most one eligible additional point in the replay. In particular none belongs to a seventeen-point set; the surviving local supports can lie in sets of at most eight points.

| List-pair indices (contacts) | Radius pairs | Charts | Identically zero minors | Charts with phase factors | Specialized unit / nonconstant gcds | Support occurrences | Maximum extras |
|---|---:|---:|---:|---:|---:|---:|---:|
| \([0,37)\) (zero) | 1400 | 2800 | 1008 | 152 | 92 / 60 | 0 | 0 |
| \([37,73)\) (zero) | 1275 | 2550 | 914 | 123 | 74 / 49 | 0 | 0 |
| \([73,113)\) (single) | 1744 | 3488 | 1240 | 171 | 75 / 96 | 0 | 0 |
| \([113,159)\) (double) | 1644 | 3288 | 1127 | 154 | 77 / 79 | 9 | 1 |
| Total | 6063 | 12126 | 4289 | 600 | 318 / 284 | 9 | 1 |

The nine physical occurrences are chart occurrences rather than an assertion of nine distinct supports. The only occurrence admitting one extra point comes from signed profile 1119 in the upstream order. The replay logs its exact phase factor and isolating interval. There are no unresolved continuous curves or higher-degree scalar cases.

**Replay.** Run the paired Node profile generator and then the Python 3 / SymPy 1.14 phase and extension verifier. Its argument-free run covers all listed shards in order; or pass the start and stop indices for independently replayable shards. The Python program regenerates the same digest-checked profile stream. Compare their concatenated stdout to the paired receipt.

**Combined long-middle scope.** By the [full-palette reduction](../d4-symmetric-long-middle-requires-three/README.md), a hypothetical 17-point counterexample in this chamber admits a crossing that reveals all three novel labels. The [reflected exclusions](../d4-symmetric-long-middle-reflected-three-zero/README.md) and [nonreflected one-old-each proof](../d4-symmetric-long-middle-three-novel-fibers/one-old-exclusion.md) remove all three-novel-incidences-at-both-endpoints profiles. This packet removes disjoint profiles. Thus such a crossing must share exactly one or two novel labels in its two lists. The shared cases remain open.
