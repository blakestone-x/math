# The same leading front law at deterministic diffusive times

For the 4311 models let \(a_i=\kappa D_i\), \(X_t=a_iW_t/L^2\), \(c_b=e^{-\kappa b}\), with notation and assumptions from [the stationary terminal-mass theorem](../4324-stationary-terminal-mass-law/theorem.md). Fix \(0=s_0<s_1<\cdots<s_m\) and even \(t_j/L^2\to s_j\). Let \(\theta_N=\log_2 X_0\bmod2\). For a phase \(h\) define \(R_h(y)\) to be the least point of \(\{2^{h+2k}:k\in\mathbb Z\}\) at least \(y\).

The audited identity in 4324 and \(R_t\) convergence from [the stationary sine theorem](../4320-stationary-sine-profile/theorem.md) give the following one-window Markov kernel approximation. Write \(b=s_j-s_{j-1}\). Conditional on the past to the start, the law of the **end mass** \(X_{t_j}\), tested by bounded continuous functions, is asymptotic in L1 to \(R_h(E)\) for a fresh unit exponential \(E\), with \(h=\log_2(c_b X_{t_{j-1}})\bmod2\). Indeed the temporary variable \(Z=c_bX_{t_{j-1}}2^{-(F_{t_j}-F_{t_{j-1}})}\) differs from \(X_{t_j}\) by \(o_P(1)\) using tightness and the mass ratio. For fixed \(x>0\), choose the initial-measurable even threshold \(2\lceil\frac12\log_2(c_bX_{t_{j-1}}/x)\rceil\). On a compact range of \(X_{t_{j-1}}\) only finitely many thresholds occur, so conditional CDF errors from 4324 tend to zero in probability, then in L1 by boundedness. The exponential on the right is the tail of \(R_h(E)\) at \(x\), including equality on the grid, since a grid output exceeds \(x\) iff \(E\) exceeds the largest grid point at most \(x\). Approximating bounded continuous tests on compact ranges by steps gives the claimed test approximation; handle tails with stationary tightness and the uniform bound \(E\le R_h(E)\le4E\). For bounded continuous test \(\psi\), \(h\mapsto \mathbb E\psi(R_h(E))\) is continuous on the phase circle by dominated convergence since \(E\) almost surely misses the countable grid for a given limiting phase.

At each start \(j-1\) the actual phase equals \(\theta_N+\log_2c_{s_{j-1}}+o_P(1)\) on the circle since the initial-frame ratio converges and the front displacement is exactly even. Thus backward tower with bounded tests gives the joint limit
\[
 (X_0,X_{t_1},\ldots,X_{t_m}) \Longrightarrow
 (R_H(E_0),R_{H+\log_2c_{s_1}}(E_1),\ldots,R_{H+\log_2c_{s_m}}(E_m)),
\]
where the \(E_j\) are iid unit exponentials independent of Haar \(H\) on the phase circle. For the initial pair, 4324 gives the limiting law \(E_0 2^U\) with independent \(U\) uniform on [0,2], and its phase is the phase of its logarithm. This is the joint law of \((R_H(E_0),H)\), because conditional on \(E_0\) the log overshoot under Haar phase is uniform. The joint phase convergence follows by continuity of the circle map on positive masses. Reconstruct cumulative front displacements by the initial-frame identity, obtaining the same joint law for A and B:
\[
 (\log_2(c_{s_j}R_H(E_0)/R_{H+\log_2c_{s_j}}(E_j)))_{j=1}^m .
\]
They are even integers. In particular for even \(K\), putting \(z=K-\log_2c_b\), the common limiting CDF for \(F_t<K\) is \(\tfrac12\log_2[(1+2^z)/(1+2^{z-2})]\) by direct integration of the Laplace transform of a unit exponential over the uniform log overshoot. This is about bounded test functions at deterministic diffusive times, not pathwise tightness, rates, or smaller speed terms.

## Running maxima and a microscopic cluster diagnostic

At thresholds \(k_N-2\log_2 L\to z\), use [the finite-time hitting law](../4323-stationary-excursion-time/theorem.md) with \(W2^{-k_N}=X_0 a_i^{-1}2^{-z+o(1)}\). The probability of no running hit up to \(bL^2\) tends to
\[
 \tfrac12\!\int_0^2(1+\lambda_i 2^u)^{-1}\,du
 = \tfrac12\log_2\frac{4(1+\lambda_i)}{1+4\lambda_i},\qquad
 \lambda_i=\frac{C_i}{2\kappa D_i}(1-c_b)2^{-z}.
\]
Thus leading running-maximum separation at these absolute thresholds is **equivalent** to \(C_A/D_A\ne C_B/D_B\), not implied by \(C_A>C_B\) and \(D_A>D_B\). An intrinsic interpretation: for a single unrestricted seed let \(Z_r\) count generations \(n\equiv r\pmod2\) with terminal maximum at least \(r\). Then \(E Z_r=2^{-r}V_r\), and \(\Pr(Z_r>0)=p(r)\) because hitting level \(r\) occurs at the required parity. Hence \(D_i/C_i=\lim_{r\to\infty}\mathbb E[Z_r\mid Z_r>0]\), the conditional occupation duration counted at aligned times, not an excursion rate. Whether the two ratios differ is open. Even ratio separation does not show speed separation without a regenerative principal-mass reward relation.

These deductions were independently reconstructed and checked. They do not identify a path-level law, supply regenerative excursions, or decide the finer speed correction.
