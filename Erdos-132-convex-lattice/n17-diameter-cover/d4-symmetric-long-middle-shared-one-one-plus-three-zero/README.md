# No contactless long-middle full-palette crossing with counts 1+3 and one shared novel label

**Theorem.** Let a planar set have at most eight distances, diameter vertex-cover number at least four, and a degree-four diameter vertex with successive short-arc gaps \((a,b,a)\), \(0<a<b\). No true crossing with zero extreme contacts can reveal exactly one of the three novel labels at one endpoint and all three at the other. The one-contact and double-contact cases are outside this packet.

## Profiles, palette orders, and rank

The [long-middle angular profiler](../d4-symmetric-long-middle/README.md#2-exact-scarce-novelty-reduction), based on the [degree-four lens](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), gives 80 signed rows for these novel counts and zero contacts, including 20 equal-radius rows. The three revealed novel labels, together with the four old chord labels and the diameter, comprise the entire squared palette. Enumerate all 35 interleavings of the four ordered old nonunit labels and the three ordered novel labels, then append the unit; retain orders consistent with both endpoint lists. This may keep more orders than the continuous angular inequalities, never fewer. The paired generator groups the 50 distinct list pairs and retains every admitted order and radius-comparison sign.

Both radial squares must be among the seven nonunit labels because the center's degree is already exactly four. Keep each ordered choice compatible with at least one retained order/sign, giving 1,483 radial pairs, 140 equal. The final sign test again requires one common order/sign row. We do not impose any further angular-ratio subinterval, so the calculation is an overcover.

Use the [published symmetric affine/radial toolkit](../d4-symmetric-long-middle-three-novel-fibers/README.md). With midpoint angles \((-c,-d,d,c)\) and \(c=a+b/2<3d,\ d=b/2\), write
\[
 \lambda=\sin c/\sin d,\quad \mu=\cos c/\cos d,\quad
 D=\lambda^2-\mu^2,\quad T=1-\mu^2,\quad J=\lambda^2-1,\quad H=T/D .
\]
The physical signs are \(1<\lambda<3,\ 0<\mu<1,\ \lambda^2H<1/4,\ \lambda<3-4H\). The four old nonunit squared numerators over \(D\) are \(2(D-\mu J-\lambda T),4T,2(D-\mu J+\lambda T),4\lambda^2T\), in the order \(a,b,a+b,2a+b\). The diameter numerator is \(D\).

Each affine incidence row has weights \(W=(1,-\lambda,\lambda,-1)\); each radius row has weights \(U=(1,-\mu,-\mu,1)\) and right side \(2(1-\mu)(1+\rho)\). The two arc rows are independent because the endpoint with three novel incidences has a private novel column, and the other has nonzero coefficients on the shared labels. In the 22 placements and 310 radial coefficient types appearing here, the toolkit's full rank theorem guarantees that at least one radial augmentation gives a nonzero \(3\times 3\) minor at every physical phase. Both charts are tested, so no exceptional determinant phase is assumed away. An identically zero individual minor belongs to no chart; 1,040 such minors are skipped, and the other chart covers every physical phase by the rank theorem.

## Exact algebraic projection

For each chart \(\Delta\ne0\) use Cramer's rule with denominator \(K=D\Delta\), retain the unused radial consistency equation, and impose both endpoint radius norms and the unit crossing norm. With arc numerators \(N_i\), scaled coordinates \(X=x\cos d,\ Y=y\sin d\) have numerators \(X'=N_0+N_3-N_1-N_2,\ Y'=N_0-N_3\) over \(4(1-\mu)K\) and \(4\lambda K\), respectively. The cleared radial equation is
\[
 D\lambda^2 T(X')^2+D(1-\mu)^2J(Y')^2-16\lambda^2(1-\mu)^2 T J K N_\rho=0.
\]
The crossing equation uses endpoint-coordinate differences and \(N_\rho=K\).

As in the [long-middle disjoint three-novel packet](../d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md), strip only factors of the nonzero product \(\lambda\mu D T J\Delta\). Use any nonzero phase-only equation for projection; otherwise factor an equation of least \(\mu\)-degree, compute the nonzero \(\mu\)-resultants for each factor against the other equations, and take their gcd in \(\lambda\). Common curves would be reported, not dropped. The resultant condition remains necessary on degree drops. Specialize every irreducible projected factor at every root with \(1<\lambda<3\), take the gcd of the resulting scalar equations over its exact field, and remove any specialized power of \(\mu\) because \(\mu>0\). All remaining scalar equations are linear or quadratic. The verifier checks each real embedding and quadratic branch with exact signed radicals and Sturm sign determination.

Check the strict chamber signs, minor nonvanishing, open unit-radius restrictions, distinct positive novel labels, both strict incidence orders and extreme-ray directions, and compatibility with a **single** retained global order and radius sign. No support passes. Thus although the verifier has the same exact 512-assignment complete-palette extension routine as its disjoint predecessor, no extension computation is needed in this subcase.

| List-pair index range | Radius pairs | Charts | Zero minors | Charts with phase factors | Specialized unit / nonconstant gcds | Distinct phase factors in shard |
|---|---:|---:|---:|---:|---:|---:|
| \([0,25)\) | 761 | 1522 | 535 | 98 | 47 / 51 | 38 |
| \([25,50)\) | 722 | 1444 | 505 | 81 | 45 / 36 | 30 |
| Total | 1483 | 2966 | 1040 | 179 | 92 / 87 | not summed |

No continuous curve, higher-degree specialization, or physical support survives.

**Replay.** Run the paired Node profiler and Python 3 / SymPy 1.14 phase verifier, comparing their concatenated stdout to the exact receipt. The verifier regenerates the digest-checked profile data via Node and may be run in the three indicated ranges independently or in order with no range arguments.
