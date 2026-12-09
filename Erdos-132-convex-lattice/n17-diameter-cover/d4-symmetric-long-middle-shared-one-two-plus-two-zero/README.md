# No contactless long-middle full-palette crossing with counts 2+2 and one shared novel label

**Theorem.** Let a planar set have at most eight distances, diameter vertex-cover number at least four, and a degree-four diameter vertex with successive short-arc gaps \((a,b,a)\), \(0<a<b\). No true crossing with zero extreme contacts can reveal exactly two novel labels at each endpoint while revealing three distinct novel labels across both endpoints. The one-contact and double-contact cases are outside this packet.

## Profiles, palette orders, and rank

The [long-middle angular profiler](../d4-symmetric-long-middle/README.md#2-exact-scarce-novelty-reduction), based on the [degree-four lens](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support), gives 315 signed rows for these novel counts and zero contacts, including 81 equal-radius rows. The three revealed novel labels, together with the four old chord labels and the diameter, comprise the entire squared palette. Enumerate all 35 interleavings of the four ordered old nonunit labels and the three ordered novel labels, then append the unit; retain orders consistent with both endpoint lists. This may keep more orders than the continuous angular inequalities, never fewer. The paired generator groups the 221 distinct list pairs and retains every admitted order and radius-comparison sign.

Both radial squares must be among the seven nonunit labels because the center's degree is already exactly four. Keep each ordered choice compatible with at least one retained order/sign, giving 5,665 radial pairs, 567 equal. The final sign test again requires one common order/sign row. We do not impose any further angular-ratio subinterval, so the calculation is an overcover.

Use the [published symmetric affine/radial toolkit](../d4-symmetric-long-middle-three-novel-fibers/README.md). With midpoint angles \((-c,-d,d,c)\) and \(c=a+b/2<3d,\ d=b/2\), write
\[
 \lambda=\sin c/\sin d,\quad \mu=\cos c/\cos d,\quad
 D=\lambda^2-\mu^2,\quad T=1-\mu^2,\quad J=\lambda^2-1,\quad H=T/D .
\]
The physical signs are \(1<\lambda<3,\ 0<\mu<1,\ \lambda^2H<1/4,\ \lambda<3-4H\). The four old nonunit squared numerators over \(D\) are \(2(D-\mu J-\lambda T),4T,2(D-\mu J+\lambda T),4\lambda^2T\), in the order \(a,b,a+b,2a+b\). The diameter numerator is \(D\).

Each affine incidence row has weights \(W=(1,-\lambda,\lambda,-1)\); each radius row has weights \(U=(1,-\mu,-\mu,1)\) and right side \(2(1-\mu)(1+\rho)\). Each endpoint has its own private novel label, so the two private columns prove independence of the affine rows. In the 69 placements and 948 radial coefficient types appearing here, the toolkit's full rank theorem guarantees that at least one radial augmentation gives a nonzero \(3\times 3\) minor at every physical phase. Both charts are tested, so no exceptional determinant phase is assumed away. An identically zero individual minor, if present, belongs to no chart; the other chart covers every physical phase by the rank theorem.

## Exact algebraic projection

For each chart \(\Delta\ne0\) use Cramer's rule with denominator \(K=D\Delta\), retain the unused radial consistency equation, and impose both endpoint radius norms and the unit crossing norm. With arc numerators \(N_i\), scaled coordinates \(X=x\cos d,\ Y=y\sin d\) have numerators \(X'=N_0+N_3-N_1-N_2,\ Y'=N_0-N_3\) over \(4(1-\mu)K\) and \(4\lambda K\), respectively. The cleared radial equation is
\[
 D\lambda^2 T(X')^2+D(1-\mu)^2J(Y')^2-16\lambda^2(1-\mu)^2 T J K N_\rho=0.
\]
The crossing equation uses endpoint-coordinate differences and \(N_\rho=K\).

As in the [long-middle disjoint three-novel packet](../d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md), strip only factors of the nonzero product \(\lambda\mu D T J\Delta\). Use any nonzero phase-only equation for projection; otherwise factor an equation of least \(\mu\)-degree, compute the nonzero \(\mu\)-resultants for each factor against the other equations, and take their gcd in \(\lambda\). Common curves would be reported, not dropped. The resultant condition remains necessary on degree drops. Specialize every irreducible projected factor at every root with \(1<\lambda<3\), take the gcd of the resulting scalar equations over its exact field, and remove any specialized power of \(\mu\) because \(\mu>0\). Except for the single rejected cubic described below, every remaining nonconstant scalar equation is linear or quadratic. The verifier checks each real embedding and quadratic branch with exact signed radicals and Sturm sign determination.

Check the strict chamber signs, minor nonvanishing, open unit-radius restrictions, distinct positive novel labels, both strict incidence orders and extreme-ray directions, and compatibility with a **single** retained global order and radius sign. No support passes. Thus although the verifier has the same exact 512-assignment complete-palette extension routine as its disjoint predecessor, no extension computation is needed in this subcase.

## Two exact forbidden residues

**Common curve.** Four chart occurrences retain the same common factor \(f=2\lambda\mu-\lambda+\mu-2\), both minors of upstream signed rows 562 and 752. It has no physical zero, even though a coarse box in \((\lambda,\mu)\) alone need not rule it out. Indeed, if \(S_{a+b}\) is the old squared chord of \(a+b=c+d\), then
\[
 S_{a+b}-1
 =\frac{D-2\mu J+2\lambda T}{D}
 =-\frac{2\lambda\mu-\lambda+\mu-2}{\lambda-\mu}.
\]
The left side is strictly negative because \(c+d<2c<\pi/3\). The denominator is positive, so \(f>0\). The verifier insists that every reported common factor is exactly this forbidden factor up to sign. All remaining algebraic factors in those charts are still checked by projection.

**One cubic specialization.** Upstream signed row 397, one radial-choice/minor chart, gives \(\lambda=2\) and specialized scalar gcd proportional to \((\mu-2)(3\mu^2+2\mu-4)\). The exact verifier checks the entire monic polynomial. The physical condition \(\lambda^2H<1/4\) at \(\lambda=2\) gives \(16(1-\mu^2)<4-\mu^2\), or \(\mu^2>4/5\). Since \(\mu>0\), also \(\mu>4/5\), so \(3\mu^2+2\mu-4>0\). The other factor has no zero with \(0<\mu<1\).

| List-pair index range | Radius pairs | Charts | Charts with phase factors | Unit / linear-quadratic scalar gcds | Forbidden curves / cubics |
|---|---:|---:|---:|---:|---:|
| \([0,56)\) | 1648 | 3296 | 1304 | 222 / 1104 | 0 / 1 |
| \([56,112)\) | 1450 | 2900 | 657 | 276 / 386 | 2 / 0 |
| \([112,168)\) | 1542 | 3084 | 670 | 335 / 344 | 2 / 0 |
| \([168,221)\) | 1025 | 2050 | 578 | 342 / 250 | 0 / 0 |
| Total | 5665 | 11330 | 3209 | 1175 / 2084 | 4 / 1 |

There are 3,260 chart/factor specializations because a chart can carry more than one irreducible projected factor. No unresolved curve or physical support remains.

**Replay.** Run the paired Node profiler and Python 3 / SymPy 1.14 phase verifier, comparing their concatenated stdout to the exact receipt. The verifier regenerates the digest-checked profile data via Node and may be run in the four indicated ranges independently or in order with no range arguments.
