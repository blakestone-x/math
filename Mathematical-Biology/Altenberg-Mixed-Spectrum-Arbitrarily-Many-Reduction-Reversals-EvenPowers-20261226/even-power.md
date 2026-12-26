# Altenberg mixed-sign reversals persist with an exact even-power relation Q=P^{2j}

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source audits passed: [prior-audit.md](prior-audit.md), [energy-audit.md](energy-audit.md). Pre-status text SHA-256 dfaa7c5df7698e0a6684192b0a4eaa78bcc2a3b048b9fca9bd039042351e9b9c. Historical candidate wording below refers to the internal pre-audit version; mathematical audit completion is documented. Novelty and external review remain outstanding. See [priority review](priority-screen.md).

Short strengthening of the frozen companion, December 26, 2026. Parent mixed-spectrum construction exact 21024 bytes SHA73447e429267cb65873adcec1e914ea7037704c09653d65ca76b75464c4cdd17. Primary Altenberg 2012 author-hosted expanded PDF https://dynamics.org/Altenberg/FILES/Altenberg_Evolution-of-Dispersal_2012.pdf printed p22 Corollary 36 explicitly identifies Q=P^t (integer t≥1) as a model special case; Corollary 37 and following text ask whether mixed-spectrum sign changes can occur in m, and occur more than once in α. Preprint arXiv1106.4388v1 Corollaries 18–19 same. This proves arbitrary α reversals even when Q is dependent and not independently chosen, for every fixed positive even power. Prior pure-sign results and m-convexity credited, no separate problem count or optimal odd-power theorem.

**Theorem.** For every k≥2, integer j≥1 and fixed real m0∈(0,1), there exist a strictly positive rational symmetric stochastic P of order 2k and positive nonscalar rational diagonal D, with Q=P^{2j}, such that G(α,m)=∂_mρ([(1−α)I+αP][(1−m)I+mQ]D) obeys:
1. G(1,m)>0 uniformly for m∈[0,1] (actual Corollary 37 hypothesis).
2. At fixed m0, there are ordered α_i^-<α_i^+, i=1,...,k, all in (1/2,1), with repeated signs negative then positive, hence at least 2k−1 sign changes as α varies. They can be placed in any prescribed open subinterval of (1/2,1).
3. The same P,D at some fixed α_* have G(α_*,m0)<0<G(α_*,1), hence exactly one negative-to-positive interior m crossing by prior m-convexity and the parent strictness classification.

Proof. Use parent §2 two-state P_r=J_2+(1−r)(I_2−J_2) with 1<r<2. Now Q_i=P_{r_i}^{2j}=J_2+q_i K_2, q_i=(1−r_i)^{2j}∈(0,1). For positive D_η=diag(1,η), 0<η<1, and scaling s, the block radius equals s f_η(z) with

 z=[1−m(1−q_i)](1−α r_i),
 ∂_m radius = s(1−q_i)(α r_i−1) f_η'(z),

where f_η and f_η'>0 on (−1,1) are exactly parent §2, and f_η(z)→(1+z)/2 uniformly as η↓0. Thus same fixed thresholds a_i=1/r_i and exact sign rule, now positive multiplicative factor 1−q_i.

Fix rational thresholds 1/2<a_1<...<a_k<1, rational x_i∈(a_i,a_{i+1}), and let r_i=1/a_i. At fixed m0 define β_i=1−m0+m0(r_i−1)^{2j}∈(0,1); this strictly decreases with i since r_i does. The limiting block lines are

 ℓ_i(α)=(s_i/2)[1+β_i−β_i r_i α]
        =c_i (1−t_i α),
 c_i=s_i(1+β_i)/2,
 t_i=r_i β_i/(1+β_i).

t_i strictly decreases with i, because both r_i and β_i decrease and mapping rβ/(1+β) strictly increases separately in each positive argument. Every t_i<1 since r_i<2, β_i<1. Let s_1=1, choose the remaining positive real scales recursively

 s_{i+1}=s_i [1+β_i−β_i r_i x_i]/
                 [1+β_{i+1}−β_{i+1} r_{i+1} x_i].

The numerator and denominator positive by t_i<1. At x_i∈(a_i,a_{i+1}), numerator=1+β_i(1−r_i x_i)<1 and denominator=1+β_{i+1}(1−r_{i+1}x_i)>1, so s_{i+1}<s_i. Equivalently c_{i+1}=c_i(1−t_i x_i)/(1−t_{i+1}x_i)<c_i. Thus slopes −c_i t_i become strictly less negative with i, adjacent lines meet at x_i, and ordered crossing argument from parent yields unique winning block i on (x_{i−1},x_i), taking x_0=1/2,x_k=1. Pick finite rational ordered α_i^- and α_i^+ on each side of a_i in that interval; if thresholds chosen in a smaller open subinterval, choose samples sufficiently close to thresholds. Dominance gaps are strict.

We must adjust the extra m-switch argument because at m=1 the block Q_i is not J_2. At α=x_1 exactly and m=m0, limiting lines for blocks1 and2 tie, and all later blocks strictly below, by ordered envelope. At that fixed α=x1∈(a1,a2) and as m increases, limiting block1 radius s_1[1+[1−m(1−q1)](1−x1 r1)]/2 strictly increases because αr1>1, whereas every other limiting block radius strictly decreases because x1<a_i for i≥2 and q_i<1. Hence at m=1, block1 strictly wins. By continuity of these linear-radius functions in α, choose rational α_* just to the right of x1 and still less than a2, so at m=m0 block2 now strictly wins but at m=1 block1 still strictly wins. All these sampled dominance gaps, including both m values at α_*, are strict. If m0 irrational approximate scales s_i by positive rational numbers preserving all these finitely many strict inequalities and strict decreasing order; if rational scales already rational. Taking η small rational positive, uniform convergence of f_η preserves all sampled gaps. Fix D=diag(s_i D_η), hence rational positive nonscalar.

Use P^0=diag(P_{r_i}), Q^0=(P^0)^{2j}, and perturb only P via P^ε=(1−ε)P^0+ε J_{2k}, with small rational ε>0; set Q^ε=(P^ε)^{2j} exactly. Both P^ε and Q^ε strictly positive, symmetric and stochastic; commute automatically, Q^ε positive definite (all P^ε eigenvalues nonzero), and both rational. As ε→0 they converge to P^0,Q^0. For each sampled point the unperturbed maximizing block is simple and isolated above all other block PF roots, so derivative continuity preserves the sign from the block formula. This gives the 2k alternating signs at fixed m0 and signs negative at (α_*,m0), positive at (α_*,1).

At α=1, for all unperturbed blocks and every m∈[0,1], z=[1−m(1−q_i)](1−r_i) belongs to compact subset of (−1,0) since 1<r_i<2 and q_i>0. Thus s_i(1−q_i)(r_i−1) f_η'(z)>0 with positive common minimum c_* by continuity and finitely many blocks. The uniform Perron tied-subspace argument parent §4 applies without modification: if derivatives of perturbed full matrices failed ≥c_*/2 along ε_n→0,m_n→m, take subsequential unit PF eigenvector limit y supported on maximizing blocks at (1,m), and limit derivative quadratic form a convex combination of the corresponding block derivatives ≥c_*, contradiction. Therefore ε small rational can satisfy both the finite sampled signs and full uniform α=1 positivity. This completes the same theorem in the exact even-power special case highlighted by the source.

The eigenvalues of P^ε on global constant, interblock constants and within-block alternating vectors are respectively 1,1−ε,(1−ε)(1−r_i); hence spectrum mixed with all eigenvalues nonzero and Q^ε=(P^ε)^{2j} positive definite. For Q^ε=P^ε{}^{2j} strong m-shape and universal-in-D criteria from parent applicable. This proves even-power subclass with arbitrarily many α reversals, not all odd powers for arbitrary m0; no additional novelty count, established prior convexity and sign formulas retained.
