# A certified numerical separation of the whole-packet depth coefficients

For the two exact lattice laws of [4311](../4311-finite-height-boundary-barrier/theorem.md), let \(\lambda_i\) be the whole winning-root packet correction in [4340](../4340-raw-mass-and-whole-amplitude/theorem.md). The strict qualitative separation there is now quantified by
\[
 2.16108249<\lambda_A<2.16108317,\qquad
 2.07157203<\lambda_B<2.07157274.
\]
In particular \(0.08950975<\lambda_A-\lambda_B<0.08951114\).
These are bounds on the packet-depth term only, not the sign of the [stationary-scale averaged isolated coefficient](../4341-isolated-raw-reward-coefficient/theorem.md), nor the actual speed.

**Reproducible certificate.** Run `node check-lambda.js`. Floating Gauss–Seidel produces trial vectors only; the conclusions depend exclusively on subsequent exact BigInt residual and interval inequalities on the grid of denominator \(2^{64}\). Trial-vector generation need not converge to the true root; failure of any exact check rejects the certificate.

Write \(g_i(r)=2^rp_i(r)\) for unselected reach, and use the exact enclosing reach constants and defect bounds of [4315](../4315-selected-seed-reach/reach-constants.md):
\(C_i\le g_i(R)\le C_i+448\,2^{-R}\). For \(R=40\), the checked trial vector \(\hat g\) has boundary error at most \(e=\lceil2^{64}/10^9\rceil/2^{64}\) and interior residual at most \(\epsilon=\lceil2^{64}\cdot20/10^{15}\rceil/2^{64}\). Both neighbor partial derivatives of the success polynomial in the normalized variables are between zero and \(1/2\) on \([0,1]^2\). Thus the error at each \(r\) is at most \(e+\epsilon r(R-r)\): the simple symmetric walk exit time from \([0,R]\) has mean \(r(R-r)\), or apply the discrete maximum principle with this quadratic barrier.

As in 4340, the true no-hit killed remainder \(J_i(r)\) satisfies \(J_i(0)=0\), \(J_i(r)=a_rJ_i(r-1)+b_rJ_i(r+1)\), where \(a_r=2\partial_u F_i\), \(b_r=\partial_z F_i/2\) at \(u=1-2^{-(r-1)}g_i(r-1), z=1-2^{-(r+1)}g_i(r+1)\). Both coefficients are between zero and \(1/2\); \(b_r>0\) from the singleton-dark family. Monotonicity of the generating derivatives and the certified intervals for \(g_i\) enclose these coefficients by exact products. For each coefficient, its deficit from \(1/2\), multiplied by two, is at most \(14\,2^{-r}\), since every missing sibling success factor costs at most \(2^{1-r}\) and there are at most seven such factors. As \(0\le J_i(r)\le r\),
\[
 0\le \Delta^2J_i(r)\le28r2^{-r}.
\]
The convex slopes increase to one by 4340, giving
\[
 0\le1-(J_i(R)-J_i(R-1))\le56(R+1)2^{-R},
\quad
 0\le\lambda_i-(R-J_i(R))\le28(2R+6)2^{-R}.
\]
These bounds are the sums of the geometric tails of the second differences (weighted by \(s-R\) for the second inequality).

To evaluate the interior recurrence without catastrophic subtractive interval inflation, start with \(j_0=0,j_1=1,e_1=1\) and use
\[
 e_{r+1}=[a_re_r+(1-a_r-b_r)j_r]/b_r,\quad j_{r+1}=j_r+e_{r+1}.
\]
Every term is nonnegative; the exact interval calculation uses the lower bound zero if the naive interval for \(1-a_r-b_r\) crosses zero. By linearity \(J_i(R)=(J_i(R)-J_i(R-1))j_R/e_R\). Bounds on the ratio, slopes and limit tails give the displayed enclosures with outward rounding. Four endpoint inequalities are tested with integers. A replay passed all exact residual and endpoint comparisons. The proof inherits the prior analytical reach and killed-remainder results; there is no external priority claim.