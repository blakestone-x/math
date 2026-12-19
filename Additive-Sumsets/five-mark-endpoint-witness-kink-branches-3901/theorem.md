# Endpoint witness: full symmetry orbit and nonsmooth branch

December 19, 2026 UTC. Independently internally audited. Let \(W_0\) and \(N_s\) be exactly those of [batch 3833](https://github.com/blakestone-x/math/blob/823a3404c56dbe342dfc1f070e28b0de7b22409e/Additive-Sumsets/five-mark-cone-bound-and-local-optimum-3833/theorem.md), with lattice \(W_0\mathbb Z^3/5\). For each symmetry \(T\) of the endpoint hexagonal bipyramid, use matrices \(TW\) with \(W\) near \(W_0\) (so no assertion of global minimization). Up to negating the whole lattice it suffices to let \(X,Y\) be two distinct entries of \((x,y,-x-y)\) and \(Z=e z\), \(e=\pm1\), in the **original unsheared coordinates**. The new parameter is inserted in the original unsheared norm \(N_s(X,Y,Z)\), not by assuming \(T\) preserves \(N_s\). Write \(j\) for the index of the chosen \(Y\) (indices \(0,1,2\)).

* For the eight listed embeddings with \(j\ne2\), the six inherited smooth constraints give the true unique local analytic minimizing branch for small \(s\ge0\). The normalized determinant is \(7/25+(12/125)s+O(s^2)\).
* For the four embeddings with \(j=2\), the six-contact relaxed branch has slope \(11/125\) but is infeasible: the seventh contact moves into the body to first order. Resolving the seventh-contact disjunction exactly gives the true local minimum value
\[
 \frac7{25}+\frac{11}{125}s+\frac{117}{4375}s^2+O(s^3).
\]
This minimum is attained by one of four explicitly sign-indexed analytic branches for each sufficiently small \(s>0\). The claim does not distinguish those four at higher orders or assert they are all distinct lattices. The local minimum value is over the neighborhoods of these fixed embeddings. All embeddings are strict local minimizers at the endpoint, even varying \(s\) into the interior. Nothing is inferred about distant lattice shapes or the global five-mark constant.

## Reuse of exact contact data

In \(W\) coordinates the endpoint norms are unchanged since \(T\) preserves \(N_0\). The six smooth contact coefficient rows \(A_i\), their right hand sides \(5\), all positive multipliers \((4,4,3,3,4,3)\), and the tangent positive definite determinant Hessian are exactly those of 3833. The six contact vectors \(v_i=W_0 n_i\) have nonzero \(z\) and all three original planar forms \(x,y,-x-y\) nonzero; hence their transformed absolute-value signs are constant near this parameter/shape. Let \(A'_i\) be the row derivative in \(s\). Its linear form, acting on \(W\), is the selected transformed \(Y\) entry times \(\tfrac12(\mathrm{sign}(Z)-\mathrm{sign}(X+Y))\). The determinant slope is \(-\sum_i\lambda_i A'_i W_0\). The six-contact derivative is obtained by the integer KKT linear system displayed below.

There are only seven endpoint contact pairs, as in 3833; the only one not among the six is \(n_*=(0,1,1)\), \(W_0 n_*=(5,-5,0)\). Its right derivative of \(N_s(TW_s n_*)\) along the relaxed branch is \(47/6\) if \(j\ne2\) and \(-10\) if \(j=2\) (unscaled norm units). All other directions remain strict uniformly on a small neighborhood: the original inverse norm bound confines possible directions with \(N_s(TW n)\le5\) to the finite box \(\{-1,0,1\}^3\) when \(W,s\) are close enough, by \(N_0(Tv)=N_0(v)\) and continuity. This yields admissibility of the eight relaxed branches with \(j\ne2\).

## The kink cases

If \(j=2\), the transformed seventh vector at the endpoint has \(X=\pm5,\ Y=Z=0\). Let \(\sigma=\mathrm{sign}(X)\) at this vector. The signs in \(|X|\) and \(|X+(1-s)Y|\) are fixed nearby. Thus the seventh inequality is equivalent to the union of eight affine halfspaces, indexed by \((\epsilon_y,\epsilon_z,\epsilon'_z)\in\{-1,1\}^3\), with respective inequality
\[
 \sigma X+\tfrac12[(\sigma+\epsilon_y)+s(\epsilon'_z-\sigma)]Y
     +\tfrac12(\epsilon_z+\epsilon'_z)Z\ge 5.
\]
Here \(X,Y,Z\) are the transformed coordinates of \(W n_*\). In each disjunct the seven active rows have rank seven, and the determinant Hessian is positive definite on the common tangent (a subspace of the checked six-row tangent of 3833). At zero, the seventh multiplier is zero. The analytic IFT for the equality KKT system applies because row rank and tangent positive definiteness make its bordered matrix nonsingular. The equality-constrained Hessian stays positive, so the equality branch is a strict minimizer on the corresponding equality subspace near zero. More is required for the inequality problem: the seventh multiplier derivative from the exact calculation is \(24/7\) for matching \(\epsilon_z=\epsilon'_z\), and \(15/4\) for opposite signs. Thus for each sufficiently small fixed \(s>0\) every multiplier is positive. To see that this actually minimizes over a *fixed* near-zero neighborhood and not just a neighborhood shrinking with \(s\), use a smooth affine chart in the seven independent slacks and two tangent coordinates. Minimize first in the two tangent coordinates using the IFT and the strict Hessian; the six old slack derivatives remain uniformly positive. After setting those six slacks to zero, the value minimized over tangent coordinates is strictly convex in the remaining slack on a uniform chart, since the full zero-old-slack tangent at the endpoint is the three-dimensional positive definite tangent of 3833, and its Schur complement after the two tangent minimizations is positive. Its derivative at zero is the seventh multiplier, which is positive for small \(s>0\). Hence the minimum over the chart with all slacks nonnegative is the equality branch. These neighborhoods can be uniformly intersected over the finitely many disjuncts. At \(s=0\) the same argument uses derivative zero and strict convexity in the seventh slack.

All these equality branches are feasible for their chosen disjunct, hence for the actual seventh norm inequality, and all previously exterior vectors remain strict. The local value is therefore the minimum of the eight analytic values. All eight have the same linear coefficient \(11/125\). Their unscaled quadratic coefficients are \(117/35\) for matching signs and \(99/20\) for opposite signs, so only the four matching-sign branches need be retained for small positive \(s\). Divide by \(125\) to get the stated coefficient.

## Exact verification

Write \(w=W'(0)\), \(H=\nabla^2\det(W_0)\), \(C=A(0)\) the six or seven constraint rows, \(B=A'(0)\), and \(\lambda_0\) the multipliers (append zero in seven-row cases). The derivative system is
\[
 \begin{pmatrix}H&-C^\mathsf T\\ C&0\end{pmatrix}
 \binom{w}{\lambda'}=\binom{B^\mathsf T\lambda_0}{-BW_0}.
\]
The coefficient of \(s^2\) in the determinant is
\(\tfrac12 w^\mathsf THw-\lambda_0^\mathsf T Bw\), since the coefficient of \(s^2\) in the active equalities satisfies \(CW_2=-Bw\). Compute the Hessian entries by exact determinant mixed differences on two single-entry directions, valid by multi-affinity. For the seventh relaxed half-line derivative use \(|u|'=\mathrm{sign}(u) u'\) if \(u\ne0\) and \(|u|'=|u'|\) otherwise. The attached BigInt rational replay tests all twelve relaxed embeddings and thirty-two kink disjuncts, including nonsingularity, the derivative signs, and both exact quadratic coefficients. The argument is local and purely about packing the specific benign five-mark body. Reference: Betke–Henk for the global contact framework https://arxiv.org/abs/math/9909172.

Run `node check-orbit.cjs` for the exact KKT replay. Independent review also checked the original norm forms and the fixed-neighborhood minimization, including the vanishing seventh multiplier at the endpoint.
