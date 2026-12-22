# Exact stationary rare-state measure of the branching-selection twins

Use the bounded-family lattice laws of [4311](../4311-finite-height-boundary-barrier/theorem.md), with \(L=\log_2N\), stationary relative clouds, and \(\kappa=\pi^2/2\). Write \(W_N=\sum_j2^{X_j-F}\) for the raw mass relative to the rightmost site \(F\), and let \(P_N(d)\) count all selected particles at gap \(d=F-X\ge0\). The stationary reachable class has even gaps.

Let \(\mu_i\) be the law of the [tip-centered unselected terminal occupation packet](../4351-width-rounding-and-terminal-packets/terminal-packet.md). Its weighted count sum is \(Z(P)=\sum_{d\ge0}2^{-d}P(d)\), finite and at least one almost surely. Let \(D_i>0\) be the terminal occupation constant in [4324](../4324-stationary-terminal-mass-law/theorem.md) and put
\[
 c_i=\frac{3\kappa D_i}{8\ln 2}.
\]
The rare state law will keep both the packet's counts at fixed gaps and the total relative additive mass: a diffuse background may contribute positive mass without any particles at bounded gaps.

**Theorem.** On the state space
\[
 \mathcal S=\{(w,P): w\ge1,\ P(d)\in\mathbb Z_{\ge0},\
 P(0)\ge1,\ P(d)=0\text{ for odd }d,\ Z(P)\le w\}
\]
with product topology (ordinary topology for \(w\), discrete topology coordinatewise in \(P\)), the rescaled stationary laws \(L^2\mathcal L(W_N,P_N)\) converge on all continuous tests with bounded support in \(w\) to the locally finite measure
\[
 \mathcal R_i(f)=c_i\int_0^\infty E_{\mu_i}f(Z(P)+B,P)\,dB .
 \tag{1}
\]
This means the rare packet itself is \(\mu_i\) and the independent diffuse background parameter \(B\) has Lebesgue intensity \(c_i\,dB\), before imposing any bounded-mass or Jensen weighting. In particular for every fixed \(w\ge1\),
\[
 L^2\Pr_{\rm stat}(W_N\le w)\longrightarrow
                  c_i E_{\mu_i}(w-Z)_+ .
 \tag{2}
\]
The entire leading rare Jensen measure converges as a finite measure: if \(J_N=-E[\log U_N\mid{\rm cloud}]\), with \(U_N\) the full untrimmed one-step mass ratio, then for all bounded continuous \(g:\mathcal S\to\mathbb R\),
\[
 L^2 E_{\rm stat}[J_N g(W_N,P_N)]
 \longrightarrow c_i\int_0^\infty E_{\mu_i}
       [j(Z(P)+B,P)\,g(Z(P)+B,P)]\,dB ,
 \tag{3}
\]
where
\[
 j(w,P)=\ln w-E\ln\left(w-Z(P)+\sum_{d,\ell\le P(d)}2^{-d}Y_{d,\ell}\right),
\]
and the independent multipliers \(Y\) have the shared marked-family law taking values \(1/2,4\) with probabilities \(6/7,1/7\). The total limiting weight in (3) is exactly \(\kappa/2\). These are stationary rare-state distribution and leading expectation results; no rate of their convergence or fine-speed correction is asserted.

## 1. A compact observable and its Jensen functional

On \(\mathcal S\), \(B=w-Z(P)\ge0\) represents diffuse weight that contributes deterministic mean under reproduction. Every set \(w\le w_*\) is compact: each integer coordinate is bounded by \(2^d w_*\), and the inequality \(Z(P)\le w\) is closed by its finite partial-sum inequalities. The space is metrizable and the displayed measure in (1) is finite on these sets because \(Z\ge1\). For actual finite selected clouds there is no diffuse weight (\(B=0\)); the compactified state permits it in a limit.

The functional \(j\) is bounded, nonnegative and continuous in this topology. To prove continuity truncate all counts above gap \(d=R\) and replace their aggregate weight (including diffuse weight) by its deterministic mean. The remaining random weight has mean \(w\), and both the exact and truncated weights are in \([w/2,4w]\). The conditional variance of the omitted centered mark sum is at most \((3/2)2^{-R}w\), since each omitted particle weighs at most \(2^{-R}\) and the total omitted atom weight is at most \(w\). Thus the logarithm error in conditional expectation is at most \(C2^{-R/2}/\sqrt w\le C2^{-R/2}\) by the derivative bound \(2/w\) and Cauchy–Schwarz. The finite-count truncated functional is continuous in the total \(w\) and the finitely many discrete coordinates, proving the full assertion by uniform approximation. Moreover the normalized reproduction ratio has conditional mean one and variance at least \((3/2)/w^2\), from at least one old tip particle of unit weight. Curvature of \(-\log\) on \([1/2,4]\) is at least \(1/16\), hence
\[
 j(w,P)\ge 3/(64w^2)>0.
 \tag{4}
\]
For an actual finite cloud, \(J_N=j(W_N,P_N)\) exactly.

## 2. Compact typical starts give the exact lower rare measure

Start from stationarity with tip zero and initial \(Q_N=W/L^2\), where \(W=\sum_v2^{-j_v}\) is the initial relative mass. Fix \(T/L^2\to b>0\) even. Work along a subsequence with \(2\log_2 L\bmod2\to\ell\) (every sequence admits one). Choose finitely many distinct even thresholds
\[
 K_{N,k}=2\lfloor\log_2 L\rfloor+2k,\qquad k\in I\subset\mathbb Z,
 \quad 2^{K_{N,k}}/L^2\longrightarrow\omega_k=2^{2k-\ell}.
\]
The [actual selected terminal Palm theorem](../4354-actual-terminal-palm/theorem.md) applies under reciprocal compact typical starts, with initial sine-weighted profile and quenched raw conditional concentration. On the rare event of terminal height at least \(K_{N,k}\), it identifies its winning initial-root packet, background additive mass, and negligibility of the maximum individual weight of other roots. The exact terminal height \(F_T=K_{N,k}\) corresponds to zero overshoot, with limiting conditional probability \(3/4\), by the clopen overshoot event for the weighted packet and the vanishing probability of a second terminal winning root. Conditional on that zero overshoot, the limiting packet is \(\mu_i\), by independence of overshoot in 4351. Hence along deterministic good starts with \(Q_N\to q>0\),
\[
 L^2\,\Pr(F_T=K_{N,k}\mid\mathrm{cloud})\longrightarrow
    \frac{3\kappa D_i}{4}\frac{e^{-\kappa b}q}{\omega_k}.
 \tag{5}
\]
Under that event the final state \((W_{\rm rel}(T),P_T)\) tends in distribution, in \(\mathcal S\), to \((Z(P)+B_k(q),P)\), \(P\sim\mu_i,\ B_k(q)=e^{-\kappa b}q/\omega_k\). Indeed the total mass limit follows from the actual label decomposition; at each fixed gap the background counts are zero with probability tending to one, since the other maximal individual weight relative to the threshold vanishes. The finite-dimensional convergence and joint total mass yield product-topology convergence (tightness follows from tight final total mass and the compact sets described in Section 1). This records actual selected counts and total mass, not a model in which unselected particles are automatically retained.

For any nonnegative bounded continuous \(g\) on \(\mathcal S\), apply this conditional convergence to the bounded continuous product \(jg\). On a fixed compact initial mass range the relative-rate estimates are uniformly bounded after multiplication by \(L^2\), by the direct terminal bound in 4324 summed over roots (weighted depth mean is at most \(L\) by the entropy bound for initial normalized weights). The conditional approximations in 4354 hold in probability on such good starts and depend continuously on \(q\) on the compact range. Equivalently this follows from the deterministic typical-sequence statement by subsequence extraction using compactness of \(q\); the raw-ratio conditional error is \(o_P(1)\) by its annealed version. Thus bounded convergence integrates (5) and the state kernel over compact initial \(Q_N\) intervals with limiting boundary probability zero. Exceptional starts contribute only nonnegative values to the expected \(jg\), which is crucial: we do not discard them for an upper bound at rare scale.

The exact-height events for distinct \(k\) are disjoint. Stationarity of the final relative state therefore gives
\[
 \liminf_N L^2E_{\rm stat}[J_N g(W_N,P_N)]
 \ \ge\
 \frac{3\kappa D_i}{4}
 \sum_{k\in\mathbb Z}E_{Q_i}\!\left[
 B_k(Q_i) E_{\mu_i}\{j(Z+B_k(Q_i),P)g(Z+B_k(Q_i),P)\}
 \right],
 \tag{6}
\]
first taking the finite sum on compact typical starts, then exhausting positive initial \(Q\) ranges and threshold sets by nonnegativity. Here \(Q_i=E_i2^U\) is the actual mass law of 4324, with \(U\) uniform on \([0,2]\) independently of the positive exponential factor \(E_i\). Conditional on \(E_i\), integration over \(U\) and summation over \(k\) partition the entire positive axis into logarithmic intervals; under \(B=e^{-\kappa b}E_i2^U/\omega_k\), the measure \(B\,dU/2\) is \(dB/(2\ln2)\). Thus the right side of (6) is precisely the expression in (3), independent of the chosen subsequence and \(b\).

## 3. Saturation of the nonnegative Jensen measure

By the [exact leading split](../4350-leading-speed-exact-split/theorem.md), \(L^2 EJ_N\to\kappa/2\). The independent [terminal entropy normalization](../4355-terminal-entropy-normalization/theorem.md) gives
\[
 \int E[\,\widetilde Z\ln\widetilde Z\mid P]-Z\ln Z\,\mu_i(dP)
     =\frac{4\ln2}{3D_i},\quad
 \widetilde Z=\sum_{d,\ell\le P(d)}2^{-d}Y_{d,\ell}.
\]
As shown there, nonnegative integration in the diffuse background gives
\(\int_0^\infty j(Z(P)+B,P)\,dB
=E[\widetilde Z\ln\widetilde Z\mid P]-Z\ln Z\), with no separate packet moment assumption. The total mass of the right side in (3) is therefore \(c_i\,4\ln2/(3D_i)=\kappa/2\).

For any continuous \(0\le g\le1\), apply (6) both to \(g\) and \(1-g\). The limit of the total masses agrees exactly with the sum of the two limiting lower bounds, hence both are equalities and both integrals converge. Scaling and adding a constant gives (3) for all bounded continuous \(g\), and the subsequence extraction in Section 2 implies full convergence. This step captures all previously exceptional initial clouds without a quantitative estimate on the probability of compact typical starts at rare scale: they could not contribute additional positive Jensen mass after the exact total normalization has been exhausted.

To obtain (1), let \(f\) be continuous and zero for \(w>w_*\). Then \(f/j\) is continuous and bounded on all of \(\mathcal S\) by (4) on the compact support region, and zero elsewhere. Apply (3) to \(f/j\). Since the limiting measure has the positive density \(j\) relative to \(c_i\,dB\,\mu_i(dP)\), the factors cancel exactly. For fixed \(w\ge1\), the boundary level \(w\) has zero limiting rare measure because \(B\) is Lebesgue for each fixed \(P\). Approximation by continuous upper and lower cutoffs supported on bounded total mass gives (2), using the elementary integral of \(1_{\{Z+B\le w\}}\) over \(B\ge0\).

The proof in particular upgrades the compact-start Palm description to a full stationary locally finite rare measure. It supplies the entire expectation-carrying rare Jensen law, not merely a lower bound on a fixed successful lineage. It gives the sequential asymptotic \(c_iE(w-Z)_+/w\to c_i\) as \(w\to\infty\) by bounded convergence (no finite \(EZ\) is required). Since \(D_A>D_B\), the large-fixed-bound asymptotic rare mass intensity is strictly larger in model A than in model B. The near-zero slope of the ordinary rescaled mass distribution also equals \(c_i=\kappa D_i E[2^{-U}]\), giving exact two-scale sequential compatibility. Given \(W_N\le w\) for a bound with positive limiting rare mass, the limit biases the packet law by \((w-Z)_+\) and draws the background uniformly from \([0,w-Z]\) conditional on the packet. No uniform-in-\(w,N\) extension, next-order speed expansion, or external priority claim is made.

The compact state topology and Jensen continuity, conditional-to-stationary lower measure, Haar lattice integration and nonnegative saturation were independently reconstructed. A separate proof using the integrated-drift uniform integrability from 4350 and deterministic-time averaging can also remove the exceptional starts; the equality-of-masses proof above instead uses the unselected terminal entropy normalization as an independent link.