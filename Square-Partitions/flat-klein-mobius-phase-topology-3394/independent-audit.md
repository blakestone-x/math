# Independent audit: the Klein bottle and Möbius phase portrait

**2026-12-17 · PASS for the stated scope.** Internal mathematical review of the phase corollary. This is not a new proof of the three inputs, external peer review, formal verification, or a claim to classify all stationary configurations.

Reviewed `theorem.md` SHA-256 `467fec37f6131180c005f71654097a5c81eded40bcd653eff3a24fd051dd5fec`. I fetched the three commit-pinned inputs 3390, 3380 and 3369 and checked their normalizations, chart hypotheses, derivative comparisons and transition statements against the uses here. The short-cylinder result is used for the small-mass portion and planar inequalities, not to impose the cylinder band cost on the extended chart.

## Analytic checks

1. **Scaling and continuation.** Dividing area by \(\ell^2\) and length by \(\ell\) changes the two constant scores into one lower envelope \(D\). The compact domain really is \(m+2n\le T\) since the third label must be at least the second. On the active chart \(3(x/z)^2<5(x/z)+1\) and \(\sin v_+\le y\); the resulting quadratic gives \(n(C_n/2)^2<.6\), strictly below the corresponding planar bound. Thus the one-sided continuation with respect to \(n\) remains available without the old \(C\le3\) cutoff. The excluded limits lose strictly or have zero smaller area. The diagonal comparisons and the strictly decreasing radial ratio \((V/m)'=(Q-1)/(m^2 C_n)\) on \(C=L\) give the phase and ray orders, including the two possible degeneracies.

2. **Actual compact feasibility.** I verified the upper bound on \(B(X,.62)\) using the monotonic angle bounds and the secant majorant for \(M\); the quadratic gap is already above .0016 at .452 and increases thereafter. This forces \(y<.62\). The segment sum is then below .117. The independent lower bound
   \[
      j(\beta)-D'/3+(D'-2)^2/(2c^2)>.118
   \]
   follows by decreasing to \(D_*\), using \(m_L>.349\) and \(D_*<3.311\). Consequently \(m+2n<D'/3\le T\) on the long lens exit. On the constant-score exit the derivative of \(m+2n\) is at most \(-1\), so the same strict fit follows from its initial triple point. The shorter graph portions are handled by monotonicity or \(m<.18,\ n\le1/\pi\). No infinite-cylinder feasibility assumption is needed.

3. **Only one lens-exit maximum.** I differentiated \(G=m p_-^2\) in the chart, using \((\sin^2 v\, M(v))'=\sin^2 v\). The signs \(G_x>0>G_y\) follow with \(U>.539\); in particular \((1.61)^2(.38)<1\) is strict. Since \(n_x,n_y>0\), increasing \(x\) at fixed \(n\) decreases \(y\), increasing both \(m\) and \(G\). Thus \(\partial_m G|_n>0\). At a zero of the graph slope, differentiating \((c/2-2\sqrt G)/\sqrt m\) gives the claimed negative second derivative after division by \(C_n>0\). The endpoint signs are opposite, forcing exactly one downward crossing.

4. **Band disappearance.** The criterion for an open band phase is \(3m_B<T\), with the second triple supplying strict room when \(D<D_*\). For \(A\le1\) it holds; for \(1\le A\le4/3\) it is \(9(D-2)^2<c^2D\); for \(A\ge4/3\) it is \(12/c^2<A\). The respective crossings come after \(D_*\) in the middle range and strictly above \(4/3\) in the last. At an equality the only feasible band point is \(m=n=T/3\) with the lens tie. At \(A=4/3\) neither band wins. The infinite Möbius strip has no compact face.

## Numerical checks

An independent exact rational calculation in Python 3 returned `PASS 25 rational groups` for the elementary enclosures and sign tests (including Machin bounds). The checker has SHA-256 `115fd2086aa09d5689e09b20addafda4e6c3ad7c32359491f33910b733c53dd6`. It does not verify the analytic arguments.

For orientation, an independent numerical solve of \(C=L,\ C_m=L_m\) at 70 decimal digits of working precision gave
\[
 m_\#\simeq.28827064288,\quad V(m_\#)\simeq.35112564544,\quad
 L(m_\#)\simeq3.19013095534 .
\]
The band cutoffs are approximately \(A_-=1.11765660846\) and \(A_+=2.44226148154\). These approximations are diagnostic only.
