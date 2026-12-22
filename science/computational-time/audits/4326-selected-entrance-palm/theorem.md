# Ancestral origin and time under a genuine selected rare hit

Use the two bounded [two-level models](../4311-finite-height-boundary-barrier/theorem.md), the [stationary sine profile](../4320-stationary-sine-profile/theorem.md), and the [stationary mass law](../4324-stationary-terminal-mass-law/theorem.md). Let \(L=\log_2N\), \(k\to\infty\), \(k=o(L)\), \(S=W2^{-k}\to0\) in stationary probability, and \(\tau_k\) be the first selected hit of absolute site \(k\). Label all initial particles and their actual genealogies. On \(\{\tau_k<\infty\}\), choose any measurable hitting particle if tied and write \(J_N\) for its initial ancestral offset. Put \(\nu_*(dx)=(\pi/2)\sin(\pi x)\,dx\) on \([0,1]\). Let \(B_s\) be standard Brownian motion from \(x\in(0,1)\) killed at 0 or 1, with hitting times \(T_0,T_1\).

**Theorem.** For a Borel \(A\subset (0,1)\) whose relative boundary is \(\nu_*\)-null and \(b>0\), in probability over the stationary starting cloud,
\[
 \frac{\Pr(\tau_k\le bL^2,\ J_N/L\in A\mid\text{cloud})}{S}
 \longrightarrow C_i\int_A \Pr_x(T_0\le b,T_0<T_1)\,\nu_*(dx).
 \tag{1}
\]
If desired one may take intervals with endpoints outside the bulk by continuity; limits charge neither endpoint. The conditional law given an eventual hit then converges, in probability over clouds, to the probability law of \((x,T_0)\) obtained by drawing \(x\sim\nu_*\) and conditioning Brownian exit to be at 0. Its origin marginal has density \(\pi(1-x)\sin(\pi x)\); the time marginal is exponential of rate \(\pi^2/2\). The random cloud may also be tagged via any bounded observable as described below.

## Proof in the actual selected genealogy

Take \(a_+=\lceil L+6\log_2L\rceil\) and \(t=\lfloor bL^2\rfloor\). Realize selection as a subtree of the unselected branching forest with all initial labels. The probability of a selected hit by time \(t\) whose ancestral path contacts \(-a_+\) (including starting below it) is at most \((t+1)N2^{-a_+-k}\): charge the first selected lower-wall hit, at most \(N\) per time, then use the unselected critical additive martingale to bound the probability of a descendant hitting \(k\) by \(2^{-a_+-k}\). This error is \(O_b(L^{-4})S\) uniformly since \(W\ge1\).

Every remaining selected hit whose initial ancestor lies in \(A\) implies that one of the actual initial lineages with that mark reaches \(k\) by \(t\) in the full lower-killed forest. The independent-root finite-time strip estimate of 4323 gives this upper union bound after division by \(S\):
\[
 C_i\sum_v p_v\mathbf1_{\{j_v/L\in A\}}G_b(j_v/L)+o(1),
 \qquad G_b(x)=\Pr_x(T_0\le b,T_0<T_1),
\]
extended at \(0,1\) by \(1,0\) and for \(x>1\) by zero. The error is uniform in the choice of root subcollection: it is the sum of uniform \(o(2^{-k-j_v})\) errors. Stationary shape convergence and the null-boundary condition give the desired upper bound. Apply that same upper bound to the complementary set of roots and subtract from the **total** selected first-hit limit of 4323. This supplies the matching lower bound, without identifying paired initial genealogies in the rank coupling. This is also why a genuine selected ancestry is justified, rather than a surrogate label carried by an unselected path. If multiple distinct initial roots have eligible hits up to \(t\), the probability is \(O(S^2)+o(S)\) by the independent killed-line pair bound, so the tie convention does not affect (1).

The tail after time \(bL^2\), divided by \(S\), tends in probability to \(C_i e^{-\kappa b}/2\) by comparing the total eternal and finite-horizon hit laws, with \(\kappa=\pi^2/2\). Hence one can send \(b\to\infty\) and divide by the eternal constant \(C_i/2>0\). Brownian ruin gives \(\Pr_x(T_0<T_1)=1-x\). Under the sine initial density the total survival is \(e^{-\kappa b}\) and the two fluxes equal by reflection, giving the time marginal.

## Compact-mass annealed Palm law on cubic breakout scale

Let \(Q_N=W/L^2\), and take an integer threshold sequence with \(k-3\log_2 L\to y\). For any bounded continuous \(\psi\) of \((Q_N,\log_2Q_N\bmod2)\) supported in a compact range of \(Q_N\),
\[
\begin{aligned}
 L\,\mathbb E[\psi(Q_N,\log_2Q_N\bmod2)\mathbf1_{\{\tau_k\le bL^2,\ J_N/L\in A\}}]
 &\longrightarrow 2^{-y} C_i\,\mathbb E[Q\,\psi(Q,\log_2Q\bmod2)]\\
 &\qquad\times\int_A G_b\,d\nu_*,
\end{aligned}
\tag{2}
\]
where \(Q\) has the exact stationary limiting law from 4324. Indeed \(LS=(L^3 2^{-k})Q_N\) is bounded on this truncation; the normalized conditional probability is bounded by 1 for every cloud by the unrestricted critical-martingale hit bound \(S\). Use (1), bounded convergence in probability, and weak convergence of \(Q_N\). Thus the limiting truncated entrance tilts the starting mass distribution by \(Q\) and the ancestral origin/time pair is independent of it. This is not a limit for the state of the whole cloud at the hitting time. Removing the truncation requires uniform integrability or another matching upper-tail calculation; convergence in law of \(Q_N\) does not provide it.

## Ancestral path law

See the [full path proof](path.md), which records the actual selected particle's rescaled ancestral path up to first hit.

## Prior work and scope

The upper-forest/coupling framework is the version already credited in 4323; [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) uses killed branching walks for the speed comparison, and [Maillard](https://arxiv.org/abs/1304.0562) analyzes breakouts for continuous-time branching Brownian motion with selection. The formulas here concern the actual initial ancestor label and exit time for these discrete two-level laws, not a priority claim or a Palm law at regenerative times. No fine speed correction or principal-mass reward follows.


## A killed mass ratio is uniformly integrable and gives tagged pre-hit history

Fix \(0<u<b\), put \(t_u=\lfloor u L^2\rfloor\), \(c_u=e^{-\kappa u}\), and \(R_u=2^{F_{t_u}}W_{t_u}/W\). On the same rare scale as (1),
\[
 R_u\mathbf1_{\{\tau_k>t_u\}}\longrightarrow c_u \quad\text{in }L^1.
 \tag{3}
\]
This is an annealed assertion under stationary start, and does **not** assert UI of the full \(R_u\). In probability \(R_u\to c_u\) by 4320 and \(\Pr(\tau_k\le t_u)\to0\) since the conditional probability is at most \(\min(1,S)\). For the mean upper bound, on no selected hit of \(k\) the entire actual selected genealogy remains strictly below \(k\), not merely below the upper wall at terminal time. Compare to the full forest killed at \(k\) and \(-a_+\), but charge any selected first lower-wall crossing: conditional on the actual history at that crossing, its future unselected mean mass at terminal time is its current mass \(\le2^{-a_+}\); there are at most \(N\) per generation. Therefore, conditional on the starting cloud,
\[
 \mathbb E[R_u\mathbf1_{\{\tau_k>t_u\}}\mid \text{cloud}]
 \le \sum_v p_v\Pr^{RW}_{-j_v}(\tau_{\{-a_+,k\}}>t_u)
      +(t_u+1)N2^{-a_+}/W .
\]
The second term tends to zero uniformly. The killed-walk sine spectral limit of 4320 and compact support of the limiting shape give convergence of the first term in probability and expectation to \(\int_0^1 (T_u\mathbf 1)(x)\nu_*(dx)=c_u\). Nonnegativity, convergence in probability, and this matching limsup expectation imply (3), e.g. subtract \(2\min(R_u\mathbf1_{\{\tau_k>t_u\}},c_u)\) in the absolute difference identity.

Put \(Q_0=W/L^2\) and take \(k-3\log_2 L\to y\). For every bounded sequence of tests \(Z_N\) measurable by time \(t_u\) and zero outside \(Q_0\le M<\infty\), uniformly when \(\|Z_N\|_\infty\le1\),
\[
 L\,\mathbb E[Z_N\mathbf1_{\{t_u<\tau_k\le t_b\}}]
 - \frac{C_i}{2}\,2^{-y}(e^{-\kappa u}-e^{-\kappa b})\,\mathbb E[Q_0 Z_N]
 \longrightarrow0 .
 \tag{4}
\]
In fact, on \(\{\tau_k>t_u\}\) use the next-window Markov hitting probability \(p_{\rm win}\) for threshold \(k'=k-F_{t_u}>0\) relative to the current top. Its intensity is \(S'=W_{t_u}2^{-k'}=SR_u\). Exact mass tightness and \(R_u\to c_u>0\) imply \(F_{t_u}=O_P(1)\), so \(k'\) is in a deterministic growing interval with upper endpoint \(o(L)\) with probability tending to one; \(S'\to0\). The shape at this deterministic time is stationary and the relative error in 4323 is uniform over such thresholds, since the strip matching and wall errors depend on \(k'\to\infty\) and \(k'/L\to0\). Thus on the no-hit event \(p_{\rm win}/S'\to(C_i/2)(1-e^{-\kappa(b-u)})\) in probability, and this ratio is bounded by 1 for all clouds and positive thresholds by the critical martingale. Equation (3) implies
\[
 \mathbf1_{\{\tau_k>t_u\}}R_u p_{\rm win}/S'
 \longrightarrow c_u(C_i/2)(1-e^{-\kappa(b-u)}) \quad\text{in }L^1 ;
\]
bounded functions converging in probability can multiply a uniformly integrable sequence. Multiply by bounded \(Q_0Z_N\), use \(LS=(L^3 2^{-k})Q_0\), and take the tower through \(t_u\), proving (4).

A particularly useful consequence is that any pre-hit history defect of probability \(o(1)\) at a deterministic earlier observation time contributes \(o(L^{-1})\) under a compact initial-mass cutoff to the probability of a hit in the next diffusive window; no independent rate on the defect is needed. For example this makes the whole weighted profile at a fixed earlier time converge to its sine value under the compact-mass truncated rare event. The statement does not cover a moving observation time chosen retrospectively just before a random hit, the whole cloud at the entrance instant, or the uncapped initial-mass tail. The same argument, applying (1) from the cloud at \(t_u\), marks the initial root depth **at time \(t_u\)** and its elapsed hit time in the next window without changing the tagged-history factor.
