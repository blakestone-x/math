# Uniform principal projection and negligible initial deletion

Use either bounded-offspring lattice selection model of 4311 and invariant initial cloud with front zero. Write \(X_u(s)\in\mathbb Z\) for absolute positions in the initial frame, \(F_s\) for the front, \(W=\sum_u2^{X_u(0)}\), \(L=\log_2N\), \(\kappa=\pi^2/2\), and \(T=\lfloor bL^2\rfloor\) for a fixed \(b>0\). Set \(\phi(y)=\sin(\pi y)\mathbf1_{0\le y\le1}\) (zero extension), and
\[
 P_s=\frac1W\sum_{u\ {\rm selected\ at}\ s}2^{X_u(s)}\phi(-X_u(s)/L).
\]
Then
\[
 \max_{0\le s\le T}\left|P_s-\frac\pi4 e^{-\kappa s/L^2}\right|\xrightarrow{\mathbb P}0. \tag{1}
\]
The denominator remains the actual original mass. The analogous uniform limit holds quenched in the following precise sense. If an initial subset of roots of total additive weight at most \(\eta_NW\) is deleted, where \(\eta_N\to0\), start a fresh cap-\(N\) process from the remaining roots. For each fixed tolerance \(a>0\), the supremum over such subsets of its conditional failure probability in (1), given the original cloud, tends to zero in probability. Here the deletion supremum is over probabilities, not over a single coupling simultaneously covering every subset. In particular, deletions of any single root satisfy this assertion (use \(1/W\to0\) from 4321). Its reference process may be sampled independently of a specified deleted root's unselected future. These assertions are leading-scale results for deterministic observation horizons, not conditional on an actual selected entrance.

## Tracked strip decomposition

We use the conclusions and estimates of 4320 (stationary sine shape, fixed terminal original-frame mass ratio \(\to e^{-\kappa b}\), and \(\sup_{s\le T}|F_s|/L\to0\) in probability), 4318 (stationary participation bound \(\mathbb E\sum_i p_i(s)^2\le C/L^2\), for the weights normalized within the cloud), and 4321 (reciprocal mass tightness). The maximum of the original-frame selected raw ratio \(R_s=W^{-1}\sum 2^{X_u(s)}\) is uniformly tight: dominate the selected genealogy by the full initial forest and apply the critical additive martingale maximal inequality from initial mass \(W\).

Fix \(\epsilon>0\); put \(H=\lceil\epsilon L\rceil\), \(A=\lceil(1+\epsilon)L\rceil\), \(D=H+A\), \(\lambda=\cos(\pi/D)>0\) for \(N\) large. Trace only those selected particles whose entire ancestry has stayed strictly between \(-A,H\), including the initial root. Define \(f_\epsilon(x)=\sin(\pi(H-x)/D)\) within the strip, zero outside, and let \(U_s=\lambda^{-s}\sum_{u\ {\rm traced}}2^{X_u(s)}f_\epsilon(X_u(s))/W\). After reproduction by traced parents and removal of children on the two walls, but before top-\(N\) trimming, this compensated weight has conditional mean \(U_s\). Indeed the additive tilt is the symmetric nearest-neighbor walk and the zero-boundary sine is its first eigenvector. Let the weight of these children minus its conditional mean be \(Z_{s+1}\), and the nonnegative compensated weight removed by the actual selection be \(D_{s+1}^{\rm trim}\). Exactly
\[
 U_s=U_0+\mathcal M_s-\mathcal A_s,\qquad
 \mathcal M_s=\sum_{\ell=1}^s Z_\ell,\qquad
 \mathcal A_s=\sum_{\ell=1}^s D_\ell^{\rm trim}.
 \tag{2}
\]
In particular \(\mathcal A_s\) is nondecreasing. Tracing is a predictable designation of parents and imposes no conditioning on their fresh reproduction vectors.

Stop adding to the martingale before the first increment whose parent generation has \(R_s>M\) or \(|F_s|>\epsilon L\). The chance of any stop through \(T\) is at most \(1/M+o(1)\) at fixed \(\epsilon,M\). Before stop, for one parent with within-cloud normalized mass \(p_i(s)\), the absolute weight divided by \(W\) is \(R_sp_i(s)\). Bounded offspring numbers and displacements imply conditional variance of its compensated contribution is at most \(C_bM^2p_i(s)^2\max_{y=X_i(s)\pm1}f_\epsilon(y)^2\), since \(\lambda^{-T}\) is bounded by a constant depending on \(b\). Distinct parents' contributions are conditionally independent. For a parent within \(J=\lceil4\log_2L\rceil\) of the front, a child still in the strip is at distance at most \(2\epsilon L+J+2\) from \(H\), so \(f_\epsilon(y)\le C(\epsilon+(J+2)/L)\). For others \(\sum p_i(s)^2\mathbf1_{j_i>J}\le2^{-J}\). Summing the resulting stopped variance and using stationary participation gives
\[
 \mathbb E\left|\mathcal M_T^{\rm stop}\right|^2
 \le C_bM^2\bigl[(\epsilon+(J+2)/L)^2+L^2 2^{-J}\bigr].
 \tag{3}
\]
Doob's L2 maximal inequality then controls the whole martingale. Keep \(M\) fixed, let \(N\to\infty\) at fixed \(\epsilon\), then \(\epsilon\downarrow0\), then \(M\uparrow\infty\); \(\max_{s\le T}|\mathcal M_s|\) tends to zero in probability in these limits.

## Uniform wall error and saturation

The probability any unselected upper crossing occurs by \(T\) tends to zero at fixed \(\epsilon\): condition on \(W\) and use the bound \(\min(1,W2^{-H})\), which tends to zero in probability by the mass scale bound. At each generation \(s\le T\) launch unselected descendant trees at those actually selected particles whose retained ancestry makes its first lower-wall contact at that generation (including initial roots below or on the wall). These launching roots form a line with no ancestral pairs; they are predictable for their future reproduction because launch is decided after current selection and before fresh reproduction. Let \(Y_s\) be total additive mass of the union of all launched subtrees at \(s\), counting a newly launched root at birth. This is a nonnegative submartingale in the full forest's chronological filtration: old active subtrees have conditional expected next mass equal to current mass, and additional births contribute nonnegatively. The launched mass is deterministically at most \(N2^{-A}\) per generation; thus, conditional on the initial cloud, \(\mathbb E Y_T\le(T+1)N2^{-A}\). The normalized nonnegative submartingale maximal inequality gives
\[
 \Pr\left(\max_{s\le T}Y_s/W>a\mid\text{initial cloud}\right)
 \le (T+1)N2^{-A}/(aW)=o(1).
\]
Every lower-contact untraced selected particle belongs to this union; no independence from the selected process is asserted or needed. Consequently, on the high-probability no-upper-crossing event, the weighted difference between traced and untraced projected processes is uniformly \(o_{\mathbb P}(1)\) at fixed \(\epsilon\). Also \(\sup_{x\in\mathbb Z}|f_\epsilon(x)-\phi(-x/L)|\le C(\epsilon+L^{-1})\) by the two interval lengths and Lipschitz sine (zero extensions). Multiplying by the tight \(\max R_s\), and noting \(\lambda^{-s}\) differs uniformly from \(e^{\kappa s/L^2}\) by \(O_b(\epsilon+L^{-1})\), we obtain in successive limits
\[
 \max_{s\le T}|U_s-e^{\kappa s/L^2}P_s|\xrightarrow{\mathbb P}0. \tag{4}
\]

At time \(0\), \(P_0\to\int\phi\,d\nu_*=\pi/4\) by stationary shape convergence. At time \(T\), rewriting in the final centered frame incurs only \(o_{\mathbb P}(1)\) since \(F_T/L\to0\), the test is Lipschitz, and \(R_T\) is tight. Thus \(P_T\to(\pi/4)e^{-\kappa b}\) by stationary shape and original-frame ratio convergence. Equation (4) saturates both endpoints of the nonnegative losses in (2): \(\mathcal A_T=U_0+\mathcal M_T-U_T\to0\) in the successive limits. Because \(0\le\mathcal A_s\le\mathcal A_T\), (2) and (4) yield (1) without any uniform terminal-ratio assumption. Since the statement of (1) contains neither \(\epsilon\) nor \(M\), these successive limits give the single limit claimed.

## Quenched deletion transfer

The sine projection itself is not a monotone rank test. For comparing ordinary selections use
\[
 g(x)=
 \begin{cases}
 0,&x\le -A,\\
 2^x f_\epsilon(x),& -A<x<H,\\
 2^{H-1}\sin(\pi/D),&x\ge H .
 \end{cases}
\]
On the lattice it is nonnegative and nondecreasing: for depth \(r\ge2\) in the strip use \(\sin(r\pi/D)\le2\sin((r-1)\pi/D)\), which follows from decreasing \(\sin z/z\) on \(0<z<\pi\). Across the clipping interface the values agree. It satisfies \(g(x)\le2^x\) and \(\sup_x|2^{-x}g(x)-\phi(-x/L)|\le C(\epsilon+L^{-1})\), including \(x\ge H\), where the quotient is \(O(L^{-1})\). This links tests of \(g\) and the desired projection via the initial-frame raw maximal inequalities for both selections.

Fix the initial cloud and a deletion subset \(\mathcal I\) with raw mass \(W_{\mathcal I}\). In one coupling the cap-\(N\) deletion process is rank-dominated at all times by a full stationary-start selection: pair its ranked parents injectively with higher parents, assign the paired positions equal displacements, and compare the top \(N\) children. In a second coupling the cap-\(N\) deletion process rank-dominates the traced undeleted-root subpopulation of a full stationary-start selection: before cutting to the cap, the traced set may drop extra children selected out by the full cloud, which does not violate domination. Both full-process marginals (and both deletion-process marginals) are the same, so it is unnecessary to impose the two comparisons simultaneously. The full projected \(g\)-mass minus its traced \(g\)-mass is at most the raw mass of the unrestricted forest of deleted roots, at every time, whose normalized supremum exceeds \(a\) with conditional probability at most \(W_{\mathcal I}/(aW)\). Compare the entire upper-deviation event using the first coupling and the entire lower-deviation event using the second. Uniformly over \(\mathcal I\) the probability of any deviation of the deletion process is then bounded by the conditional full-process deviation probabilities, \(O(W_{\mathcal I}/(aW))\), and the probability of large raw mass while replacing \(g\) by \(\phi\). For the last term Doob gives \(O(\epsilon/a)\) for fixed tolerance, since the raw supremum in each cap process is bounded by a full forest starting from at most \(W\). The conditional full-process failure probabilities vanish in probability after the indicated \(\epsilon\) limit by (1) and boundedness of probabilities. This proves the supremum assertion. The deletion process's transition law involves only retained initial roots; it can in particular be realized with fresh randomness independent of the full future tree of an omitted root. Transfer of this quenched statement to a first-hit-weighted ensemble is valid on compact initial-mass sets with a bounded hit-intensity ratio, but the complete identification of the actual competing background at that hit needs additional labeled comparisons.

No relative log speed reward, uniform-in-window recurrence at the cubic time scale, or mass-tail uniform integrability is asserted.
The stopped eigenmode, nonnegative trim saturation and deletion comparison were independently reconstructed. 