# Exact logarithmic maximum and first-order freezing exponent for the LME recursion

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [freezing-formal-audit.md](freezing-formal-audit.md), [freezing-geometry-audit.md](freezing-geometry-audit.md). Frozen pre-status SHA-256 271ae47288240fca0872f889cf7e285f3cb042014db0dde796f04160a5e2bbd8. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion 2026-12-26 to the full subcritical law/critical extinction proof, exact parent SHAa068bec8dc6b9a2d02fbadaa4c687f874abd84dd9bb8ffb6352e8334e400db36. This resolves the leading power exponent in the source §8.4 maximum problem, not its finer normalization, fluctuation or stable-subordinator conjecture.

Source: Fyodorov–Kupiainen–Webb, *Towards rigorous analysis of the Levitov–Mirlin–Evers recursion*, Nonlinearity 29 (2016), arXiv:1509.01366v2, Definition4 (18)–(19) and §8.4 (PDF pp24–25). Source explicitly points to its tree maximum as a difficult quantity and discusses freezing. Fyodorov–Giraud 2015, cited there as [24], argues via log-correlated models that the scaling of the maximum has the usual BRW character; we credit that prediction, and standard homogeneous fragmentation leading-speed results. Our theorem is a rigorous transfer to the actual nonhomogeneous discrete recursion with arbitrary allowed regularizers. No matrix-eigenvector claim and no first observation of freezing as a physics phenomenon.

Let the full tree have time levels \(n-1,\dots,1\), mass 1 at its root and binary fractions \(\cos^2\theta_j,\sin^2\theta_j\) independently at every vertex of level \(j\). Then \(P_n(q)\overset d=\sum_{u}X_{n,u}^q\), and the tree's largest leaf mass is \(L_n=\max_u X_{n,u}\). The same tree works jointly across fixed \(q\). Retain the integral exponent
\[
\kappa(q)=\int_0^{\pi/4}(1-\cos^{2q}\theta-\sin^{2q}\theta)\frac{2b\,d\theta}{\sin^2(2\theta)},\quad q>1/2,
\]
critical \(q_c\) from \(q_c\kappa'(q_c)=\kappa(q_c)\), and \(v=\kappa(q_c)/q_c=\kappa'(q_c)>0\). The source Lemma22 establishes the unique critical root.

**Theorem.** In probability as \(n\to\infty\),
\[
\frac{-\log L_n}{\log n}\longrightarrow v,
\qquad
\frac{-\log P_n(q)}{\log n}\longrightarrow
\begin{cases}
\kappa(q),& 1/2<q\le q_c,\\
qv,&q\ge q_c.
\end{cases}
\tag{1}
\]
Here the second limit is for each fixed \(q\), in its actual law. The two expressions coincide at \(q_c\). In particular the normalized \(\Pi_n(q)\) has logarithmic decay exponent \(qv-\kappa(q)>0\) for \(q>q_c\). There is no claim about the \(\log\log n\) correction or order-one prefactor.

## 1. Finite-block mass convergence in the form required

The parent's Section2 proves that, from initial level \(j\) down through level \(\lfloor je^{-t}\rfloor\) for fixed \(t>0\), the descendant mass powers sums converge to homogeneous fragmentation at time \(t\), using finite angular cutoffs and expected matched mass difference. We explicitly use its stronger mass-vector consequence:
\[
\mathbf X_{j,\lfloor je^{-t}\rfloor}^{\downarrow}\Rightarrow
\mathbf X(t)^\downarrow \quad\text{in }\ell^1.
\tag{2}
\]
At a cutoff, finite-population coupling in the parent gives this directly; the cutoff removal at \(q=1\) controls the sum of absolute differences on matched pairs plus the total mass of unmatched branches, and this quantity bounds the \(\ell^1\) distance between decreasing reorderings (rearrangement inequality, first finite truncations then limit). Thus (2) follows from exactly the parent's coupling, not from convergence of a scalar \(q\)-sum alone.

For a deterministic positive \(d\), the count of masses strictly above \(d\) is an integer at most \(\lfloor1/d\rfloor\) by conservativity. Each event “at least \(k\) masses strictly above \(d\)” is the open set \(x_k>d\) in the decreasing \(\ell^1\) vector. Therefore (2) and Portmanteau give the lower limit inequality for all such tail probabilities. We will use only this, avoiding a no-atom assumption at the mass cutoff.

## 2. An embedded branching process

Fix \(a>v\). Choose \(q_0\in(1,q_c)\) sufficiently close to \(q_c\) that \(v_0=\kappa'(q_0)<a\); strict concavity also gives \(q_0v_0-\kappa(q_0)>0\). Take \(\delta>0\) small enough that \(v_0+\delta<a\) and \(q_0(v_0-\delta)-\kappa(q_0)>0\).

At homogeneous fragmentation time \(t\), introduce the deterministic probability measure on log-loss \(z\ge0\)
\[
\mathcal Q_t(dz)=e^{t\kappa(q_0)}
E\sum_i X_i(t)^{q_0}\delta_{-\log X_i(t)}(dz).
\]
By its first-moment identity in the parent,
\[
\int e^{-uz}\mathcal Q_t(dz)=
\exp[-t(\kappa(q_0+u)-\kappa(q_0))]
\]
for \(u\) near zero. Differentiating (justified by finiteness in an open real neighborhood) gives mean \(tv_0\), variance \(-t\kappa''(q_0)<\infty\). Thus \(\mathcal Q_t\{z/t\in[v_0-\delta,v_0+\delta]\}\to1\) by Chebyshev. For the number of masses exceeding \(e^{-at}\),
\[
E N_a(t)
\ge e^{t[q_0(v_0-\delta)-\kappa(q_0)]}\mathcal Q_t\{z/t\in[v_0-\delta,v_0+\delta]\}
\to\infty.
\tag{3}
\]
This is the usual tilted count bound, proved here from the exact expectation.

Fix once and for all a finite block duration \(t>0\) large enough that this mean exceeds 2. Let \(K=\lceil e^{at}\rceil\) (finite), so \(N_a(t)\le K\). By (2) and the open-count event, for every \(k=1,\dots,K\) and all sufficiently large \(j\), the actual discrete block offspring count \(N_j\) of relative masses strictly above \(e^{-at}\) satisfies
\[
P(N_j\ge k)\ge P(N_a(t)\ge k)-\epsilon.
\]
Choose \(\epsilon>0\) small enough that \(K\epsilon<1/2\), and define the integer law \(Y\in[0,K]\) by tails \(P(Y\ge k)=\max(0,P(N_a(t)\ge k)-\epsilon)\). Then \(E Y>3/2>1\); its finite-support Galton–Watson survival probability \(\rho\) is strictly positive (standard generating-function criterion, also immediate from derivative at 1). There is a fixed \(J\) such that \(N_j\) stochastically dominates \(Y\) whenever \(j\ge J\) and \(\lfloor je^{-t}\rfloor\ge1\).

Starting at a node with remaining level index \(j\), build a discrete selected process by retaining only offspring at successive block endpoints whose relative mass exceeds \(e^{-at}\). Indices \(j\mapsto\lfloor je^{-t}\rfloor\) are deterministic; at each index, offspring laws are iid across nodes by independent original angles. Via quantile couplings it dominates the same bounded-offspring Galton–Watson process up to every generation for which block start index is \(\ge J\). Hence with probability at least \(\rho\), there is a selected branch surviving through the last such block. Increase \(J\) if necessary so every such block has a positive endpoint. The last remaining level index is less than \(J\), at which point taking the larger child at every remaining original level loses at most a constant factor \(2^{-J}\) in mass. If \(l\) complete blocks were used, then their endpoint index is positive and at most \(j e^{-tl}\); therefore \(tl\le\log j\). The final relative mass on this event is at least
\[
2^{-J}e^{-atl}\ge 2^{-J}j^{-a}.
\tag{4}
\]
This establishes a uniform positive probability of an ample descendant from every sufficiently large remaining level, not yet a high-probability conclusion.

## 3. Amplification and matching upper bound

Let \(\zeta>0\). Choose an integer \(K_0\) such that \((1-\rho)^{K_0}<\zeta\). Choose a fixed initial homogeneous time \(T\) large enough that with probability \(>1-\zeta\) at least \(K_0\) fragments exist. For clarity this follows by tracking finite-rate nontrivial splits in any fixed interior angle interval and following the larger child at all excluded events, exactly as in the parent's coupling: the tracked fragment count is a Yule process of positive rate, diverging almost surely, and its tracked masses stay strictly positive over any finite interval (each spine has finite accumulated small-angle log loss). Thus for some fixed \(\eta>0\) the probability that at least \(K_0\) actual fragments at time \(T\) have mass strictly greater than \(\eta\) exceeds \(1-2\zeta\). This uses monotone convergence of that event as \(\eta\downarrow0\), not a lower bound uniform in \(T\).

Use an initial discrete block \(n\to m=\lfloor ne^{-T}\rfloor\). By (2) and Portmanteau, for all sufficiently large \(n\) it has at least \(K_0\) nodes of mass \(>\eta\) with probability at least \(1-3\zeta\). Conditional on the entire first block, the descendants of these chosen nodes are independent and have the same remaining level index \(m\), and each has success probability at least \(\rho\) in (4). Hence with probability at least \(1-4\zeta\), the full tree has a leaf mass at least \(\eta\,2^{-J}m^{-a}\ge c n^{-a}\), where \(c=\eta2^{-J}>0\) is fixed for this argument. For any \(a'>a\), this is at least \(n^{-a'}\) eventually. Since \(\zeta\) arbitrary and \(a>v\) arbitrary, \(\lim_{n\to\infty}P(-\log L_n/\log n>v+\varepsilon)=0\) for every \(\varepsilon>0\).

The upper-size bound uses the exact first moment:
\[
E\sum_u X_{n,u}^{q_c}=\prod_{j=1}^{n-1}T_j(q_c)
=n^{-\kappa(q_c)+o(1)}.
\]
The logarithmic asymptotic follows by summing \(T_j=1-\kappa(q_c)/j+o(1/j)\); the error sum is \(o(\log n)\), with finitely many initial strictly positive factors irrelevant. Since \(L_n^{q_c}\le\sum X_{n,u}^{q_c}\), for \(a<v\),
\[
P(L_n\ge n^{-a})\le n^{aq_c-\kappa(q_c)+o(1)}\to0.
\]
This proves the first limit of (1).

## 4. All free-energy exponents

For \(q<q_c\), the parent gives \(\Pi_n(q)\Rightarrow W_q\in(0,\infty)\) a.s. Hence \(\log\Pi_n(q)/\log n\to0\) in probability, by tightness and tightness away from zero. The first moment asymptotic just proved is valid for every fixed \(q>1/2\) by the same harmonic sum, and gives \(-\log P_n(q)/\log n\to\kappa(q)\).

For \(q\ge q_c\), \(L_n^q\le P_n(q)\) gives the upper bound on its loss exponent, while
\[
P_n(q)^{1/q}\le P_n(q_c)^{1/q_c}
\]
holds by the monotonicity of ordinary \(\ell_p\) norms for nonnegative finite vectors, applied to the same mass tree. Markov and the critical first-moment asymptotic show \(P_n(q_c)\le n^{-\kappa(q_c)+\varepsilon}\) with probability tending to 1. Thus the loss exponent for \(q\ge q_c\) is bounded below by \((q/q_c)(\kappa(q_c)-\varepsilon)\) with probability tending to one. Let \(\varepsilon\downarrow0\), and use the proven largest leaf law for the reverse bound. Strict concavity of \(\kappa\) gives \(qv>\kappa(q)\) for \(q>q_c\). This proves (1), including the critical logarithmic exponent even though its normalized variable tends to zero.

## 5. Scope

The exact source §8.4 also asks what further normalization yields nontrivial critical or supercritical laws and whether the supercritical law is given by a stable subordinator of the critical variable. Neither question is settled by the logarithmic exponent; they remain open here. The result establishes the full first-order freezing transition and largest mass exponent for the actual nonhomogeneous tree. The old homogeneous fragmentation/BRW tilted count mechanism and source physics predictions are credited. It belongs to the same LME research program, not an additional named-solve count. No public edits; exact prior remains provisional.
