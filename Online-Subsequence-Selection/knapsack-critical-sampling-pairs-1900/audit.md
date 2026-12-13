# Independent review: sampling under a critical CDF error

**PASS** on the precise fractional and integral limsup statements, including the arbitrary-sample completion and all three types of law. Internal mathematical review; not external peer review, a priority judgment or a formal verification.

Exact SHA-256: theorem.md 2897696bdf8ea3d56585e113f6af598a3837af0c18505204f41a4f4547ad0017, verify.py 3fc100057eb732a1120ecae2d0fb4c6692abf1c4f612a8d3a94e324fc619e7db, replay.txt 96f3628cbada9e0ae38b01ed85e054757e0a2f33a11d1626937727638fac6069. The sorted checksum aggregate is eadca262dbbbf57ba77cb11602d8e32cb563f3ba55d40b71eab70f237d4bf0d5. Isolated cold replay matched byte for byte.

## Inputs and strictness

I checked the cited version of 1864 at ef82da05, 1885 at 6a7b3af8 and 1886 at 32275310. The first gives exactly the whole-line positive measure representation including the shift by one-half, the atom-splitting convention, and smooth, atomic and singular realizations. Its inverse scale is asymptotic to $(a_0n)^{-\gamma}$, so it fits the hypotheses of 1886 with exactly the coordinate in the statement. In 1885 the rigidity argument uses only translates of positive measures of bounded local mass and bracketing gaps in that coordinate. It applies to every representing measure here regardless of its extension on the left half-line.

Writing $K(s)=\exp(-s^2/(2c))J(|s|)$, the Gaussian factor supplies the exponent of the variance $ab$ for a two-point shift of mean zero and adjacent distances $a,b$. Strict log-convexity of $J$ and $ab\le((a+b)/2)^2$ imply equality at positive half-gap only for equal bracketing distances and a kernel argument zero. Thus equality at a finite positive limiting radius forces a translate limit supported solely at zero. Uniform interval discrepancy gives positive mass on every sufficiently long interval, even after translation and passage to a limit tested by a compact nonnegative function dominating that interval. Strictness follows. The same discrepancy gives a strictly positive lower bound on the potential depending on the law. At zero radius the two limsups agree by the vanishing mesh; at infinite radius no finite line-factor upper bound is claimed.

## Surgery

One can choose both subsequences alternately and with distances increasing to infinity, then extract convergent translated subsequences of each kind. The limits have the required interval lower bounds: first test endpoints avoiding atoms and then approximate arbitrary intervals. For any target with strict margin choose a sufficiently long inner radius to dominate every added mass by deleted mass on either half of that inner interval. The larger deletion radius is finite and common to both kinds of centers; endpoint atoms can be avoided. Derivatives of the distant tail converge uniformly to zero on the inner interval by the Gaussian tail and bounded unit masses. The replacement atom has positive mass bounded away from zero for that target and the derivative of $K$ has nonvanishing one-sided magnitude throughout the two compact halves. This yields monotonicity on both sides of the center. At limiting sampled offsets at least $R>0$ from a midpoint, the strict margin absorbs the residual tail; when $R$ is infinite these offsets are absent on bounded windows. Outside the inner interval, the deletion dominates the atom pointwise on the appropriate side. In particular the sampled comparison at any limit offset uses the actual sample sequence there, not the full baseline cap.

The net mass to be returned is positive after omitting a finite prefix. Blockwise restoration keeps the cumulative change uniformly bounded and the compensating density tends uniformly to zero on the tail. On escaping sequences Gaussian tail summability rules out interactions from distant windows; in bounded frames endpoint avoidance gives the desired vague limits. The two kinds of centers hit both lower bounds, using the full mesh for midpoint peaks. The zero-radius variant needs only sample-center surgery.

## Lattice

Each half-open physical cell receives mass $\gamma h_i$ exactly under the stated factor $h_i/p$; atoms at a cell edge go into one cell only. This gives bounded discrepancy through two partial cells and bounded endpoint corrections even if the phase drift is unbounded. On fixed windows, transformed displacements converge uniformly to the original displacements and the weights converge to one. Both directions of the affine map have eventually bounded slopes. This and the summable tails justify the potential comparison at seams too. The periodic minimizer exists by compactness; its baseline has sampled value at most $L$ and full value $H(L)$, so the completion theorem supplies precisely the stated region. These statements have no common prescribed constant on the CDF remainder.

## Supplement

Run python3 -IB independent.py. An exact integer-grid analogue uses a Gaussian factor times a finite Laplace mixture, not the theorem's continuous kernel. It tests 13,640 bracketing inequalities with 20 exact equality profiles, 1,692 patch cap values at 36 peaks, and 10,920 local coordinate comparisons with sign-changing increment errors and divergent cumulative phase. These tests are illustrative only.

SHA-256: f4af93b342a4758a97f085272ba3c2b51bf80821b1d5a822ac6b91305e98af64 (independent.py), 67c21cb4fc7bd1f08981bbc63b644f03fff2bbae86f12a15378c812fd78d7fcb (independent.txt).

Signed: discovery lane, independent mathematical review, 2026-12-13.
