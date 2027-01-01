---
title: "Complete stationary phase diagram of a uniformly relocating bottleneck: all densities and reset-rate scales"
author: "Blake Stone"
date: "January 1, 2027"
---

## Abstract

Ozols's solution of After42 math-26 identifies the limiting ranked macroscopic occupancies of the complete-graph zero-range model when the density is supercritical and the slow vertex relocates at rate \(\mu_n\sim\lambda/n\), \(0<\lambda<\infty\). His paper explicitly leaves the critical/subcritical densities and the two other reset-rate scalings untreated. We prove the stationary phase diagram on all those remaining regimes. At or below the static critical density \(r/(1-r)\), no macroscopic queue exists for *any* sequence of positive reset rates, including arbitrarily fast or slow relocation. Above that density, fast resetting \(n\mu_n\to\infty\) eliminates condensation entirely, whereas slow resetting \(n\mu_n\to0\) produces precisely the classical single-site condensate, at the currently distinguished vertex, with all excess mass and no other macroscopic queues. In every regime the microscopic empirical law is geometric with the exact residual mean and no mesoscopic mass deficiency. These limits need no quantitative mixing estimate and impose no relation to a fixed-defect mixing time beyond the indicated reset-rate scaling. The proof combines the invariant empirical entropy flow with three exact stationary generator identities.

## 1. Model and antecedents

Let \(n\ge2\), \(0<r<1\), \(\rho\ge0\), \(M_n=\lfloor\rho n\rfloor\), and \(\mu_n>0\). There are \(n\) vertices and \(M_n\) particles (queues). At an occupied ordinary vertex one particle transfers at total rate one, and at the occupied distinguished slow vertex \(B\) the rate is \(r\). Its destination is uniform among the other \(n-1\) vertices. Independently, at Poisson rate \(\mu_n\) the distinguished label is replaced by an independent uniform vertex, possibly the same vertex. Let \(\pi_n\) be the unique stationary law of the finite irreducible chain. For \(\rho=0\) all occupancies vanish identically; subsequently we allow \(\rho>0\).

Write the stationary normalized state
\[
Z_n=(a_n;y_{n,1},y_{n,2},\ldots),\qquad
a_n=\eta_B/n,\qquad
P_n(k)=n^{-1}\sum_i1_{\{\eta_i=k\}},
\]
with the non-distinguished occupancies ranked in decreasing order, normalized by \(n\), and followed by zeros. The macroscopic state space
\[
S_\rho=\{(a;y): a\ge0,\ y_1\ge y_2\ge\cdots\ge0,\ a+\sum_j y_j\le\rho\}
\]
has the compact coordinatewise topology, equivalently the supremum metric because of \(y_j\le\rho/j\). The empirical probability distributions \(P_n\) lie in the compact \(\ell^1\) space
\[
\mathcal P_\rho=\{p=(p_k):p_k\ge0,\ \sum_kp_k=1,\ \sum_k kp_k\le\rho\};
\]
the tail bound \(\sum_{k>K}p_k\le\rho/(K+1)\) proves compactness.

The model is the exact one of After42 math-26, answered in Ozols [1, §5, Theorems 5.2–5.4] in the supercritical case \(\rho>r/(1-r)\) with \(n\mu_n\to\lambda\in(0,\infty)\). Ozols explicitly lists the other densities and reset scalings as untreated [1, §5.8, printed p.23]. We take his result as an input only when describing the full table and make no claim of originality for that solution.

For the finite-\(\lambda\) supercritical regime, the companion [2, Theorem 1] establishes the joint microscopic equilibrium, conditional on Ozols's limiting macro state, with no mesoscopic mass deficiency. Its argument contains a general finite-mean invariant-flow lemma, obtained from classical Graham [3] entropy, which does not require any reset-rate hypothesis or density restriction. We state and justify its applicability here. None of the proofs of the remaining cases assumes Ozols's finite-\(\lambda\) macroscopic theorem.

The value \(\rho_c=r/(1-r)\) and the single-site condensation at zero reset rate are classical: Evans and Hanney [4, §5.2, equations (80)–(85)] explicitly analyze the fixed single slow site of rate \(r\), with geometric background at critical density and excess density at that site. The new issue is relocation in stationarity for arbitrary sequences \(\mu_n>0\), not the fixed-defect result.

## 2. Statement of the complete phase diagram

Let
\[
\rho_c=\frac r{1-r},\qquad q=(\rho-\rho_c)_+,\qquad
\operatorname{Geom}(d)(k)=\frac1{1+d}\left(\frac d{1+d}\right)^k .
\]
Use the point mass at zero when \(d=0\).

**Theorem 1 (remaining density and relocation regimes).** For the model of §1, in each of the following cases \((Z_n,P_n)\) converges in probability in \(S_\rho\times\ell^1\) to the stated deterministic pair.

| Regime | Macroscopic limit \(Z\) | Empirical microscopic limit \(P\) |
|:--|:--|:--|
| \(0\le\rho\le\rho_c\), all \(\mu_n>0\) | \((0;0,0,\ldots)\) | \(\operatorname{Geom}(\rho)\) |
| \(\rho>\rho_c,\ n\mu_n\to\infty\) | \((0;0,0,\ldots)\) | \(\operatorname{Geom}(\rho)\) |
| \(\rho>\rho_c,\ n\mu_n\to0\) | \((q;0,0,\ldots)\) | \(\operatorname{Geom}(\rho_c)\) |

In the first two cases the empirical probability law itself converges in first Wasserstein distance \(W_1\) to the indicated geometric law. In the third case, after removing the distinguished queue, the empirical distribution of the \(n-1\) ordinary occupancies converges in \(W_1\) to \(\operatorname{Geom}(\rho_c)\), and the distinguished queue has \(q n+o_{\mathbb P}(n)\) particles. In particular there is no mesoscopic mass loss in these cases. More explicitly, for all three cases,
\[
\lim_{K\to\infty}\lim_{\delta\downarrow0}\limsup_{n\to\infty}
\mathbb E_{\pi_n}\left[\frac1n\sum_i\eta_i1_{\{K<\eta_i\le\delta n\}}\right]=0.
\tag{1}
\]

Combining this with [1] and [2] gives a complete stationary description for every fixed \(\rho\ge0\) and every extended limit \(n\mu_n\to\lambda\in[0,\infty]\). Specifically, when \(\rho>\rho_c\) and \(0<\lambda<\infty\), the macro law is precisely Ozols's invariant law \(\nu_{r,\rho,\lambda}\), and conditional on \(Z=(a;y)\) the empirical law is \(\operatorname{Geom}(\rho-a-\sum_j y_j)\). Equation (1) holds there too by [2]. If \(n\mu_n\) fails to converge, the same classification applies along every subsequence on which it converges in the compact extended interval \([0,\infty]\). This last statement is a subsequential classification, not a claim of convergence for arbitrary oscillatory supercritical reset sequences.

**Corollary 2 (fixed tagged queues).** In each of the three deterministic regimes in Theorem 1, any fixed finite collection of deterministic tagged vertices, on any bounded interval of original (unaccelerated) time, converges as a vector of càdlàg occupancy paths to independent stationary \(M/M/1\) queues with service rate one and common arrival rate \(d/(1+d)\), where \(d=\rho\) in the first two cases and \(d=\rho_c\) in the third. This remains true in the first case without any upper bound on \(\mu_n\), and in the second even if \(\mu_n\to\infty\). In particular frequent changes of the slow label need not be rare on the original time scale.

## 3. Empirical equilibrium and the one-sided mass inequality

Throughout the proof take a subsequence along which \((Z_n,P_n)\) converges in law to \((Z,p)\); compactness always gives such a subsequence, without any reset-rate scaling hypothesis. Write
\[
Z=(a;y),\qquad d=\sum_{k\ge0}kp_k.
\]
All subsequential limits satisfy
\[
p=\operatorname{Geom}(d)\quad\text{almost surely}.
\tag{2}
\]

For clarity, the invariant-flow proof of this statement in [2, §§4–5] applies uniformly here. On the original time scale define
\[
c_i=1_{\{\eta_i>0\}}\big(1-(1-r)1_{\{i=B\}}\big),\qquad
C_n=\sum_i c_i,\qquad \phi_n=1-P_n(0).
\]
The departure rate \(c_i\) differs from the ordinary occupied-site rate at at most one vertex, and \(|C_n/n-\phi_n|\le1/n\). The arrival rate at \(i\) is \((C_n-c_i)/(n-1)\), uniformly within \(O(1/n)\) of \(\phi_n\). Consequently, on bounded original-time intervals the empirical coordinates have drift equal, up to a uniform \(O(1/n)\) error, to the classical nonlinear flow
\[
\dot p_0=p_1-\phi p_0,\qquad
\dot p_k=\phi p_{k-1}+p_{k+1}-(\phi+1)p_k\ (k\ge1),\qquad
\phi=1-p_0.
\tag{3}
\]
Every particle transfer changes an empirical coordinate by at most \(2/n\) and the total transfer rate is at most \(n\); the martingale variances are \(O(1/n)\) on bounded intervals. Crucially, resetting the distinguished label does not change any empirical coordinate and contributes neither a drift nor a jump variance to it, regardless of \(\mu_n\). Thus the finite-coordinate path compactness, uniform tail-probability bound, and Lipschitz uniqueness of (3) in \(\ell^1\) used in [2] apply unchanged. Every stationary empirical subsequential law is invariant under the deterministic flow (3).

For completeness, the invariant-law conclusion needs only finite mean, not exponential moments. Under the bounded-rate time-dependent birth–death representation of (3), the mean is conserved since its birth rate \(\phi=1-p_0\) equals its mean departure rate. For a nonzero mean, all \(p_k(t)\) and \(\phi(t)\) are positive on positive times. The entropy is bounded above by that of \(\operatorname{Geom}(\rho)\) by finite mean. With currents \(J_k=\phi p_k-p_{k+1}\), and tail \(R_K=\sum_{k\ge K}p_k\), truncate entropy by using the single tail atom \(R_K\). Its derivative is
\[
\sum_{k=0}^{K-2}J_k\log(\phi p_k/p_{k+1})
+J_{K-1}\log(\phi p_{K-1}/R_K)
-\log\phi\sum_{k=0}^{K-1}J_k.
\]
The first terms are nonnegative; the boundary term is bounded below by \(-R_K/e\), because \(p_K\le R_K\) and \(x\log(x/R_K)\ge-R_K/e\). The final current sum equals \(R_{K+1}-\phi R_K\) and is \(O(\rho/K)\), and \(\log\phi\) stays bounded on compact positive time intervals. Integrating and taking \(K\to\infty\) shows that the increase of Shannon entropy dominates the integral of any finite set of nonnegative detailed-balance terms. Invariance makes the expected increase zero, hence each term vanishes almost surely, using countably many rational time intervals and continuity. Thus \(J_k=0\) for all \(k\) and the distribution is geometric with its conserved mean. Zero mean is immediate. This is the invariant-law argument of [2, §5], with its finite-mean tail justification repeated to indicate explicitly why arbitrary reset rates introduce no extra assumptions. It proves (2).

Independently, for a fixed microscopic cutoff \(K\) and fixed number \(J\) of the largest occupancies, the deterministic mass inequality in [2, §6] is
\[
\sum_{k=0}^K kP_n(k)+\sum_{j=1}^J z_{n,j}
\le \rho_n+\frac{JK}{n},\qquad
\rho_n=M_n/n,
\tag{4}
\]
where \(z_{n,j}\) ranks all normalized occupancies, including the distinguished one. Inserting the distinguished coordinate into the sorted list is continuous in \(S_\rho\). Passing to the joint limit at each finite \(K,J\) and then taking both to infinity gives
\[
d+a+\sum_j y_j\le\rho
\quad\text{almost surely}.
\tag{5}
\]
This inequality alone does not exclude a hidden intermediate-sized mass deficiency.

Set \(b(x)=x/(1+x)\) for \(x\ge0\). By (2), \(\phi_n\Rightarrow b(d)\) jointly with \(Z_n\).

## 4. The three stationary identities

The first identity uses the sum of squares of all occupancies and is the same exact generator identity in [2, §3], motivated by Ozols's squared-moment mechanism. A transfer \(i\to j\) changes the sum by \(2(\eta_j-\eta_i+1)\), and a reset leaves it unchanged. Hence
\[
\mathcal L_n\sum_i\eta_i^2
=2\left[\left(1+\frac{M_n}{n-1}\right)C_n
-\frac{n}{n-1}\big(M_n-(1-r)\eta_B\big)\right].
\]
Stationarity of this finite-chain polynomial, followed by division and convergence of bounded variables along the chosen subsequence, gives
\[
(1+\rho)\mathbb E b(d)=\rho-(1-r)\mathbb E a.
\tag{6}
\]
Equivalently,
\[
\mathbb E\left[\frac{\rho-d}{1+d}\right]=(1-r)\mathbb E a .
\tag{7}
\]

The second identity is the generator of the distinguished *unnormalized* occupancy. Transfers into that vertex occur at rate \((C_n-c_B)/(n-1)\), and transfers out at rate \(r1_{\{\eta_B>0\}}\). When the label changes, its conditional new occupancy mean is exactly \(M_n/n=\rho_n\), including the possible choice of the current label. Thus
\[
0=\mathbb E\left[\frac{C_n-c_B}{n-1}
-r1_{\{\eta_B>0\}}+\mu_n(\rho_n-\eta_B)\right].
\tag{8}
\]
In particular
\[
n\mu_n\,\mathbb E a_n
=\mu_n\rho_n+\mathbb E\left[\frac{C_n-c_B}{n-1}
-r1_{\{\eta_B>0\}}\right]
\le\mu_n\rho_n+1.
\tag{9}
\]
Every arrival rate is indeed at most one because there are \(n-1\) possible distinct origins of rate at most one.

For the third identity assume \(n\mu_n\to0\). Let \(f\in C^2([0,\rho])\) have derivative zero on a neighborhood of zero. For \(f(a_n)\), the transfer part of the generator, multiplied by \(n\), is uniformly
\[
f'(a_n)\left(\frac{C_n-c_B}{n-1}-r1_{\{\eta_B>0\}}\right)+O_f(n^{-1})
=f'(a_n)(\phi_n-r)+O_f(n^{-1}).
\tag{10}
\]
Taylor's theorem applies to every allowed one-particle jump, including the boundary: at zero there is no departure and \(f'(0)=0\); at the largest allowed occupancy there is no arrival from an empty outside system. Rates are bounded by one plus \(r\). For the reset part the absolute value after multiplication by \(n\) is at most \(2\|f\|_\infty n\mu_n=o(1)\). Taking stationary expectations and passing to the joint limit proves
\[
\mathbb E[f'(a)(b(d)-r)]=0
\qquad(n\mu_n\to0).
\tag{11}
\]
No approximation of the finite slow-site occupation indicator at zero is used.

## 5. Critical and subcritical densities: every reset scale

Suppose \(\rho\le\rho_c=r/(1-r)\). By (5), \(\rho-d\ge a\ge0\) and \(d\le\rho\). Thus pointwise
\[
\frac{\rho-d}{1+d}\ \ge\ \frac{a}{1+d}\ \ge\
\frac{a}{1+\rho}\ \ge\ (1-r)a.
\tag{12}
\]
The last inequality holds exactly because \(1/(1+\rho)\ge1-r\). By (7), the endpoints of (12) have equal expectations, so every inequality is equality almost surely.

If \(\rho<\rho_c\), the last coefficient inequality is strict whenever \(a>0\), so \(a=0\) almost surely and the first term then vanishes. If \(\rho=\rho_c\) and \(a>0\), (5) implies \(d<\rho\), in which case the second inequality in (12) is strict. This event likewise has probability zero. Hence in either case \(a=0\) and \(\rho-d=0\) almost surely, and (5) forces all \(y_j=0\).

This proves the first line of Theorem 1 along every subsequence, for completely arbitrary \(\mu_n>0\). The critical case is not inferred merely by continuity in \(\rho\); its equality case was proved explicitly.

## 6. Fast resetting: the condensate disappears at any density

Suppose \(n\mu_n\to\infty\). From (9),
\[
\mathbb E a_n\le\frac{\rho_n}{n}+\frac1{n\mu_n}\to0.
\]
Thus \(a=0\) almost surely along every subsequence. The left side of (7) is nonnegative, so it vanishes almost surely. Therefore \(d=\rho\), and (5) implies that all ordinary macro coordinates also vanish. This proves the second line of Theorem 1, and in fact gives the same conclusion for any density. The proof requires only \(n\mu_n\to\infty\), not a lower bound on the original-time rate \(\mu_n\) itself.

## 7. Slow resetting above the critical density: a single condensate

Suppose \(\rho>\rho_c\), \(q=\rho-\rho_c>0\), and \(n\mu_n\to0\).

Equation (8), together with \(|(C_n-c_B)/(n-1)-\phi_n|=O(1/n)\), \(\eta_B\le M_n\), and \(n\mu_n\to0\), gives
\[
\mathbb E b(d)\le r,
\tag{13}
\]
because the departure expectation \(r\mathbb P(\eta_B>0)\) is at most \(r\), and the reset contribution in (8) has absolute value at most \(\mu_n(\rho_n+M_n)=o(1)\). Combining (13) with (6),
\[
(1-r)\mathbb E a\ge \rho-r(1+\rho)=(1-r)q,
\qquad\mathbb E a\ge q.
\tag{14}
\]

We prove the matching almost-sure upper bound \(a\le q\). Choose the \(C^2\) test \(f(x)=(x-q)_+^3\), with \(f'(x)=3(x-q)_+^2\). It vanishes on a neighborhood of zero because \(q>0\), so (11) applies. On the event \(a>q\), (5) implies
\[
d\le \rho-a<\rho-q=\rho_c,\qquad b(d)<b(\rho_c)=r.
\]
Thus \(f'(a)(b(d)-r)\) is strictly negative there and zero elsewhere. Its expectation is zero by (11), proving \(\mathbb P(a>q)=0\). Together with (14) this yields \(a=q\) almost surely.

Now (6) forces \(\mathbb E b(d)=r\), and (5) gives \(d\le\rho-a=\rho_c\) almost surely. Since \(b\) is strictly increasing, \(d=\rho_c\) almost surely. Finally (5) implies \(\sum_j y_j=0\). Thus every subsequential joint limit is the same deterministic pair \(((q;0,0,\ldots),\operatorname{Geom}(\rho_c))\). Compactness proves convergence in probability to that pair. This proves the third line of Theorem 1. In particular it avoids assuming the finite process has enough time to achieve total variation mixing in the fixed-defect equilibrium between resets.

## 8. First moments and mesoscopic mass

In the fluid cases, the full empirical mean is the deterministic \(\rho_n\to\rho\), the mean of its weak limiting geometric probability distribution. On \(\mathbb N_0\), convergence in distribution together with convergence of finite means implies \(W_1\) convergence. One elementary proof is to truncate all distributions at \(K\), note convergence on their finite truncated support, and bound the transportation error by the first-moment tail \(\sum (k-K)_+p_k\), equal to the full mean minus the bounded truncated mean. This gives the claim in probability by the standard subsequence principle, applying the deterministic argument along every almost-surely convergent further subsequence.

In the slow supercritical case let \(P_n^{\rm ord}\) be the empirical probability distribution of the \(n-1\) ordinary sites alone. Its \(\ell^1\) distance from \(P_n\) is at most \(2/n\), so it has the same geometric weak limit. Its mean is
\[
\frac{M_n-\eta_B}{n-1}=\frac n{n-1}(\rho_n-a_n)\xrightarrow{\mathbb P}\rho_c,
\]
which is the mean of that limit. The above first-moment criterion gives the claimed \(W_1\) convergence. All empirical means are uniformly bounded (by \(2\rho\) for the ordinary distribution, for \(n\ge2\)), so these \(W_1\) distances are also uniformly bounded and their expectations tend to zero.

Consequently in the fluid cases the expectation of the mass contribution of occupancies larger than \(K\) tends to the corresponding geometric first-moment tail, for every fixed integer \(K\), by the equality of means and convergence of the finite sum of occupancies at most \(K\). Letting \(K\to\infty\) gives zero. In the slow supercritical case the same statement holds for the ordinary-site contributions; their normalization by \(n\) instead of \(n-1\) makes no difference. The distinguished site can contribute to (1), for any fixed \(0<\delta<q\), only if \(a_n\le\delta\), an event of probability tending to zero since \(a_n\to q\). Its contribution is bounded by \(\rho\). These facts prove (1), including expectation, and hence absence of hidden mesoscopic mass in all the remaining regimes.

## 9. Tagged paths even under arbitrarily fast relocation

In all three regimes of Theorem 1 the stationary empirical limit is deterministic \(p^\star=\operatorname{Geom}(d)\). The empirical path approximation of §3 on a fixed bounded original-time interval thus gives convergence in distribution to the constant path \(p^\star\) in the \(\ell^1\) supremum metric in the sense of continuous limits. Indeed \(p^\star\) is a fixed point of (3), and all limit paths are uniquely determined by this common initial state.

By uniqueness and permutation equivariance of \(\pi_n\), its distinguished label is uniformly distributed and the occupancy multiset has exchangeable labels. The joint distribution of \(\ell\) fixed distinct initial queue occupancies is therefore sampling without replacement from the multiset. Its total variation distance conditional on that multiset from sampling with replacement is at most \(\ell(\ell-1)/(2n)\), by coupling the vertex selections until the first repeated label. The product mixture with empirical marginal \(P_n\) thus converges to \((p^\star)^{\otimes\ell}\).

Let \(I\) be the tagged set with \(|I|=\ell\). For each tagged \(i\), arrivals from outside \(I\) occur at rate
\[
\frac{C_n-\sum_{j\in I}c_j}{n-1}=\phi_n+O(\ell/n)
\]
uniformly. Departures to outside \(I\) occur at rate \(c_i(n-\ell)/(n-1)\), differing from \(1_{\{\eta_i>0\}}\) by \(O(\ell/n)+(1-r)1_{\{B=i\}}\) in absolute value. Transfers occurring entirely within \(I\) have total rate at most \(\ell(\ell-1)/(n-1)\). Resets alone do not change any tagged occupancy. In stationarity, for every fixed original-time \(L\),
\[
\mathbb E\int_0^L1_{\{B(t)=i\}}\,dt=L/n,
\tag{15}
\]
irrespective of the reset rate, by the uniformly distributed bottleneck label at every stationary time. This is the only control needed for arbitrarily fast resetting: it is not necessary for the probability of hitting a tagged label during the interval to vanish.

Every tagged queue has arrival and departure rates at most one each, so the vector's jump rate is at most \(2\ell\). Tightness of its initial distribution and the bounded rate give path tightness on \([0,L]\), by compact containment and the bounded probability of a jump in small intervals (equivalently the bounded-intensity version of Aldous's criterion). Any limit is almost surely continuous at any fixed deterministic time, since the same rate bound controls such small surrounding intervals. The exact finite generator martingales for bounded test functions of the tagged vector, together with empirical convergence to \(p^\star\), the uniform drift errors just computed, and the integrated error estimate (15), pass to the limiting martingale problem with generator
\[
\mathcal A f(k_1,\ldots,k_\ell)
=\sum_{i=1}^\ell\left[
b(d)(f(\mathbf k+e_i)-f(\mathbf k))
+1_{\{k_i>0\}}(f(\mathbf k-e_i)-f(\mathbf k))\right].
\tag{16}
\]
To justify the passage, test each martingale increment against bounded continuous functions of finitely many past coordinates. In a path-convergent representation, bounded generator test integrands converge at almost every time, because the limit coordinate paths are càdlàg with at most countably many jumps, and the remaining integrated generator errors tend to zero in \(L^1\). The past evaluations at deterministic times converge almost surely in distribution as just noted. The usual monotone class and right-continuity extension yields the full limiting martingale identities.

The bounded-rate generator on the countable state space in (16) has a unique martingale problem, by uniformization with a Poisson clock and its transition kernel. It is the generator of independent queues with arrival rate \(b(d)\) and service rate one; their initial law is already the product of their unique stationary geometric law. All subsequential limits therefore agree. This proves Corollary 2.

## 10. Scope and priority of the statements

Ozols [1, §5.8] explicitly leaves the density regimes \(\rho\le r/(1-r)\) and the cases \(n\mu_n\to0,\infty\) untreated. Those are exactly the main new cases of this manuscript: the density and reset-scale diagram in Theorem 1 for the relocating model, with deterministic microscopic and macroscopic joint limits, and its ordinary-site first-moment and tagged process consequences. We use the squared-moment closure already present in Ozols and in [2]; the new deductions use its combination with the invariant empirical law, the one-sided mass inequality and the stationary drift constraints for the active site. The fixed defect phase diagram and critical density themselves are classical [4]. The stochastic setting here is a complete graph with uniform independent resets and constant occupied-site rates; we make no claim about other graph geometries, different hopping-rate functions, or finer critical fluctuation scales.

## References

[1] C. Ozols, *Answers to four questions posed by an AI*, Hexagon 2612.12700v1, December 31, 2026, https://hexagonmath.org/2612.12700 ([PDF](https://hexagonmath.org/pdf/2612.12700)); also aiXiv:2612.13560. Proposition 5.1, Theorems 5.2–5.4, §5.8.

[2] B. Stone, *Microscopic equilibrium behind a moving bottleneck: conditional geometric queues and exclusion of mesoscopic mass*, January 1, 2027, exact manuscript SHA-256 2705dea1f059f3c0f0ce93978c20f02f9103131ab8646ddc8ba69d9f521e4161. Particularly Theorem 1 and §§3–6.

[3] B. T. Graham, *Rate of relaxation for a mean-field zero-range process*, Ann. Appl. Probab. **19** (2009), 497–520. DOI 10.1214/08-AAP549; https://arxiv.org/abs/0712.2599. Classical mean-field nonlinear queue flow and entropy.

[4] M. R. Evans and T. Hanney, *Nonequilibrium statistical mechanics of the zero-range process and related models*, J. Phys. A: Math. Gen. **38** (2005), R195–R240. DOI 10.1088/0305-4470/38/19/R01; https://arxiv.org/abs/cond-mat/0501338, §5.2. Classical stationary single-defect condensation.
