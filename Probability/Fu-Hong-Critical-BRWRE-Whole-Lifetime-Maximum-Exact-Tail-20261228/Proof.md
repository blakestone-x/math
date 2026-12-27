# Exact whole-lifetime maximum tail of critical branching random walk in i.i.d. time environment

Internally audited candidate proof of the full conjecture; priority and peer review provisional. 

## 1. Source, assumptions and precise conclusion

Wenxin Fu and Wenming Hong, *On the maximal displacement of critical branching random walk in random environment*, arXiv:2503.15841v1 https://arxiv.org/pdf/2503.15841, published *Stochastic Processes and their Applications* 199 (September2026) 104973, DOI https://doi.org/10.1016/j.spa.2026.104973. Direct final journal indexed preview https://www.sciencedirect.com/science/article/pii/S0304414926001055 explicitly retains Theorem2 and Conjecture1 asking whether the positive lower and upper x^(2/3) tail constants can be equal. Preprint p4 Eq10 and Conj1 identical. The final journal renumbers the preprint time-inhomogeneous displacement Theorem10 to Theorem4. Below technical source numbering refers to the fully accessible arXiv v1.

Exactly the source Assumption1: ξ=(F_k) are iid offspring probability laws on nonnegative integers, each with finite strictly positive mean m_k; X_k=log m_k has mean0, variance σ²∈(0,∞). For some integer a≥1 and δ>0, E[(log^+ κ(F,a))^(2+δ)]<∞, where κ(F,a)=m^-2 Σ_{j≥a} j² F[j]. Independently of environment and tree, every child displacement is independent N(0,1). Start one particle at position zero. Let Z_k population, M_k rightmost position at generation k (−∞ if empty), M=sup_{k≥0} M_k≥0. S_j=Σ_{k≤j}X_k, S_0=0. Let K=lim √n P(Z_n>0)∈(0,∞), the known source Eq8 (Afanasyev–Geiger–Kersting–Vatutin 2005).

For a positive continuous excursion path e of lifetime ℓ, define for 0<t<ℓ

    F_t(e)(u)=min_{u≤v≤t} e(v), 0≤u≤t,
    A_t(e)=sup {g(t): g∈H¹([0,t]), g(0)=0,
                    (1/2)∫_0^u |g'(v)|²dv≤F_t(e)(u) for all u∈[0,t]},
    W(e)=sup_{0<t<ℓ} A_t(e).

The theorem proved below is

    lim_{x→∞} x^(2/3) P(M>x)
       = K σ^(1/3) E[ W(E)^(2/3) ],                              (1)

where E is standard normalized duration-one positive Brownian excursion (Brownian variance1). The constant is finite, strictly positive. This answers the actual whole-lifetime Conjecture1, rather than merely deriving the source fixed-generation meander limit.

Current direct prior gate: latest arXiv still v1; final 2026 journal's indexed Conj1 above confirms the question remains stated. Exact author/title/ID and recent registry indexed searches (WRS/AI Proof Watch/Left to Solve/certXiv/Hexagon) found source/conference only, no matching exact constant. Live repository search ID 2503.15841 returned none at current indexed main 10cfc389. Prior substantive inputs are source Theorems10–14, Lemmas5–7 and 9, and Eq68, plus classical normalized Itô excursion disintegration; no new priority claimed for those or the exponent 2/3. The new mechanism is joint survival-grid/environment transfer, controlling the whole ancestral maximum, then excursion-measure disintegration. External priority remains provisional.

## 2. Deterministic variational maps

On [0,1], let A(f)=sup g(1) for g with g(0)=0 and cumulative quadratic energy ≤f(u) at every u; f is continuous nondecreasing, f(0)=0 and f(u)>0 for u>0. This is source's variational functional (finite energy class explicitly H¹). We also use the same definition for nondecreasing step budgets f≥0.

A is continuous under uniform approximation at each such continuous strictly positive-off-zero budget. Indeed for f_j→f uniformly, all feasible g_j have bounded H¹ norm by f_j(1); maximizing sequences have weak H¹ and uniformly convergent subsequences. On every [0,u], lower semicontinuity gives feasibility under f, so limsup A(f_j)≤A(f). Conversely for a feasible g and small d>0, set derivative zero on [0,d] and multiply g' on [d,1] by √(1−η), with 0<η<1. For all u≥d the new energy ≤(1−η)f(u)≤f_j(u) eventually because f(u)≥f(d)>0. On [0,d] zero energy feasible. Endpoint differs from g(1) only by lost integral over [0,d] and the scale factor. Send d,η→0 and take supremum. This proves continuity without requiring any growth modulus of f near zero.

For variable horizon t, rescale u=tr and g(tr)=√t h(r); A_t(e)=√t A(f_{t,e}), with f_{t,e}(r)=min_{tr≤v≤t}e(v). Each positive excursion e has continuous t↦A_t on (0,ℓ): the suffix-minimum profiles on [0,1] converge uniformly as t varies by uniform continuity of e. Moreover

    0≤A_t(e)≤√(2t e(t)),

by the endpoint energy and Cauchy–Schwarz. Hence A_t extends continuously by zero to t=0 and t=ℓ, and by zero after ℓ. The map W is measurable via rational-time supremum. It is positive for a positive excursion: at any 0<d<t<ℓ, suffix-minimum budget at d is strictly positive, and a sufficiently small positive constant derivative on [d,t] gives positive feasible endpoint.

For dilation e_ℓ(t)=√ℓ e(t/ℓ), the function g_ℓ(t)=ℓ^(3/4)g(t/ℓ) has cumulative energy √ℓ times original, exactly matching the budget. Thus

    W(e_ℓ)=ℓ^(3/4) W(e).                                         (2)

## 3. Stronger one-horizon approximation in the original environment

Define h_k:[0,1]→R to be the nondecreasing step budget

    h_k(r)=(σ√k)^-1 min_{⌊kr⌋≤j≤k} S_j.

On {Z_k>0} we may have h_k(0)<0. Replace by positive part h_k^+ (and all ensuing A calls refer to nonnegative budget). The following strengthened version of source Theorem1 follows from the joint approximation in its proof:

    M_k/(√σ k^(3/4)) − A(h_k^+) → 0 in probability given Z_k>0.  (3)

To verify this precisely, use source Theorem11 conditional environment path convergence S/(σ√k) to meander, and Lemma6: reduced quenched log mean profile log E_ξ[Z(⌊kr⌋,k)|Z_k>0]/(σ√k) differs uniformly in conditional probability from h_k. Here Z(j,k) counts particles at generation j with descendants alive at k; the profile is nondecreasing, based on reduced process offspring having no zero. Source Lemma7 gives the corresponding uniform approximation of the actual reduced log population to h_k under the conditional annealed law. Lemma5 bounds the standardized offspring second moments on exponential scale; Eq36 transfers this to the reduced offspring process. These are the actual inputs used in source §4.1 Eqs53–55: budget and actual reduced log population converge to the same continuous suffix minimum Λ of the meander, with Λ(r)>0 for every r>0. In particular h_k^+ has same limiting profile after clipping.

For clarity, the same source coupling proof gives the stronger difference (3), not merely two separate equal marginal laws. Along any subsequence, apply Skorohod coupling to the joint conditional environment profile and its vanishing errors, and extract a further subsequence on which the errors for actual reduced population go to zero conditionally in probability given the coupled environment. This extraction is legitimate: joint conditional error probabilities tend to zero, so their integrals over environment tend to zero; choose a subsequence summable for the countably many rational mesh times and thresholds, then apply Fubini/Markov and Borel–Cantelli. The coupled environment carries its full conditional offspring law via disintegration. The coupled deterministic reduced branching mechanisms thus satisfy source Assumptions2 and3 for almost every limiting environment: mean profile tends uniformly Λ, no zero offspring, subexponential standardized second-moment sum, and reduced log population converges in quenched probability at rational times. Monotonicity of the actual reduced population and continuity Λ extend to all fixed times. This is exactly the use of deterministic Thm10 in source §4.1. Its degenerate limit gives M_k/(√σ k^(3/4))→A(Λ) in conditional probability for these deterministic mechanisms; movement remains independent standard Gaussian because survival was purely genealogical. By dominated convergence this holds annealed on coupling. The variational continuity just proved gives A(h_k^+)→A(Λ) on same coupling. Hence their difference tends to zero, and since its law is fixed by the original joint law, this proves (3) along every subsequence, therefore along the full sequence. There is no inference of a joint statement from mere weak convergence of two marginals.

Source preprint Assumption2 literally requires reduced time-inhomogeneous offspring mean >1 at every generation (arXiv:2503.15841 PDF indexed lines345–368; no zero offspring). A reduced process has mean ≥1 because conditioned to have at least one surviving child, and equality can occur. Rather than rely on implicit allowance of equality in the source's own reduced-process proof, we rigorously perturb the deterministic reduced mechanisms on each k-horizon row on which the subsequence argument applies.

Write m_(k,j)≥1 for reduced offspring mean and let each parent additionally have an independent Bernoulli(b_k) child, with b_k=e^(−k²). Its displacement is fresh independent N(0,1), just as all other children. Parent offspring becomes L'=L+B and is still never zero; its mean m'=m+b_k>1. Couple original and perturbed tree/process with the same original child counts and positions, and independent additional child indicators and positions, until the first added child is born. Before this event all trees and all spatial positions coincide. Conditional on deterministic original reduced mechanisms, original expected generation-j population is ∏_{i≤j}m_(k,i). In §3's subsequence environment, log partial mean profile divided by σ√k converges uniformly to a bounded continuous profile; hence sup_{j≤k} E Z_j≤exp(C σ√k) eventually for a finite C dependent on the coupled limiting environment. The chance of any discrepancy through generation k is at most

    b_k Σ_{j=0}^{k−1} E Z_j ≤ k exp(−k²+Cσ√k) →0.

This bound follows by sampling Bernoulli indicators for every vertex of the original tree (which is independent of these indicators). If none is positive, no perturbation occurs; effects from added lineages are irrelevant until first extra child.

The mean logs satisfy

    0≤Σ_{i≤j} [log(m_(k,i)+b_k)−log m_(k,i)]≤k b_k

uniformly, since m≥1. Thus same positive continuous limiting budget and scale a_k=σ√k. Let η=E L²/m² be the normalized raw second moment (or use factorial version, with raw= factorial+1/m). Then

    E(L+B)²/(m+b_k)²
      ≤ E L²/m² + 2 b_k/m+b_k/m²
      ≤ η+3b_k.

If normalized factorial moments used, E[(L+B)(L+B−1)]/(m+b_k)² ≤ E[L(L−1)]/m²+2b_k. Hence source Assumption2 log(1+sum standardized moments)/a_k→0 unaffected. Source Assumption3 convergence in probability of log actual populations at every fixed positive time transfers under the same vanishing discrepancy coupling, and every mechanism is now strictly supercritical-by-generation with no zero offspring. Apply deterministic source Theorem10 to modified row. Its maximal displacement differs from original with probability tending to zero under their coupled deterministic laws, so exact same conditional approximation (3) follows for original reduced row. This verifies all literal source hypotheses without an extra assumption on source Assumption1. No perturbation to actual unconditional BRWRE model or its constant: alteration is only a vanishing error proof device for the conditional deterministic theorem.


## 4. Conditional environment and actual future extinction under initial macroscopic survival

Fix ε>0, k_0=⌊εn⌋ and condition on Z_(k_0)>0, called P_(n,ε). The initial path E_n(t)=S_⌊nt⌋/(σ√n) up to ε converges to the scaled duration-ε Brownian meander E^(ε)(t)=√ε W^+(t/ε), by source Thm11 (rounding k_0/n→ε). After k_0 the iid environment remains independent of the past genealogy and conditioning. Donsker gives joint convergence on every bounded time interval to the meander continued after ε by independent standard Brownian increments, denoted B^(ε) before killing. Limits continuous, so use uniform convergence in the Skorohod representation.

We need the actual initial population coupled to the same environment: under P_(n,ε),

    [log Z_(k_0)−S_(k_0)]/(σ√n)→0 in probability.              (4)

Given ξ, E_ξ Z_k=e^{S_k}. Unconditionally P(log Z_k>S_k+ησ√n)≤exp(−ησ√n), hence conditional upper error tends to zero after dividing by P(Z_(k_0)>0)~K/(√ε√n). The two scaled log population and environment endpoint marginals under this conditioning both converge to identical meander endpoint law by source Thms11/12. Their joint laws tight. In any subsequential limit pair X,Y, X≤Y almost surely and same marginals, so X=Y almost surely (e.g. apply bounded strictly increasing function). This proves (4). Thus the scaled log initial count and environment endpoint converge jointly, not just marginally.

For a later fixed t>ε, m=⌊nt⌋. Given ξ future and Z_(k_0), survival at m has probability

    1−(1−q_(k_0,m))^(Z_(k_0)),                                (5)

where q is the probability a single individual at k_0 has descendants at m in that piece of environment. Independence of lineages conditional on shared environment, and independence of future reproduction from prior history, justify (5).

The source Eqs41–42 (also derive by first/second moments) give for any interval [j,m]

    exp(min_{j≤r≤m}(S_r−S_j)) /
        [1+Σ_{l=j+1}^m η_l] ≤ q_(j,m) ≤
        exp(min_{j≤r≤m}(S_r−S_j)),

with η_l=m_l^-2 E_{F_l}[offspring(offspring−1)], or use the larger normalized raw second moment in denominator. For upper, survival at m implies survival at every r, first moment bound. For lower second-moment Paley–Zygmund, E Z_m²/(E Z_m)² = e^{−(S_m−S_j)}+Σ η_l e^{−(S_(l−1)−S_j)} ≤e^{−min}(1+Σ η_l). Thus no further prior coupling assumed. Under iid unconditioned future log(1+Σ η_l)=o_P(√n), by η_l≤κ(F_l,a)+a exp(−X_l) (use raw moment version), finite second moment X and log^+κ finite 2+δ moment ensure maximum log over O(n) terms divided √n tends to zero by union bound and tail o(x^-2). Conditional future remains iid. Therefore

    log q_(k_0,m)/(σ√n)
       = min_{k_0≤r≤m}(S_r−S_(k_0))/(σ√n)+o_P(1).             (6)

Combining (4),(6), the logarithm of the product in (5) divided by σ√n converges jointly with environment to min_{ε≤s≤t} B^(ε)(s). This minimum has no atom at zero: for every positive meander endpoint, the Brownian running minimum over positive duration has continuous distribution. On the side ≥η>0 formula (5) tends to1 (failure ≤exp(−Zq)); on side ≤−η it tends to0 (success ≤Zq). Send η↓0. Unconditionally under P_(n,ε), survival indicator differs in probability by o(1) from 1{min_{k_0≤r≤m}S_r>0}; using joint coupling and zero-boundary event, the limiting indicator is survival of B^(ε) up to t, i.e. first hit of zero after ε exceeds t. For t≤ε survival certain under initial conditioning. A finite union gives joint convergence of indicators for every finite set of times, together with E_n. We do not presume survival decisions at different horizons independent.

Let e^(ε) be this meander followed by independent BM killed at first zero, zero thereafter. Its lifetime L^(ε)>ε finite almost surely. It is exactly the normalized positive Brownian excursion measure conditioned on duration>ε (standard Brownian excursion entrance law, normalized measure below).

## 5. Joint finite-grid spatial maxima and whole-lifetime convergence

For fixed t>0, let ~M_m=max(0,M_m), assigning zero if extinct. Under P_(n,ε) the error in (3), restricted to survival at m, tends to zero. Indeed if t≤ε then P(Z_m>0)/P(Z_(k_0)>0) is bounded with limit sqrt(ε/t), and the event of initial survival is a subset of {Z_m>0}. If t>ε, {Z_m>0} is subset of initial survival and the same ratio bounded. Multiplying the source conditional error probability by that ratio controls error under P_(n,ε) in both cases. Replacing M_m by its positive part does not affect approximation to nonnegative A. This is the key transfer: unlike assuming a reduced tree at one terminal time covers the whole tree, we use a new reduced approximation for each grid time, including branches doomed to die before the next grid time.

Write f_(n,t)(r)=max(0,min_{⌊mr⌋≤j≤m} S_j/(σ√n)). Then m/n→t and scaling relation A(λ f)=√λ A(f) give

    ~M_m/(√σ n^(3/4))
       − 1_(Z_m>0) √(m/n) A(f_(n,t)) →0 in P_(n,ε).          (7)

On the limiting survival event t<L^(ε), uniform environment convergence yields f_(n,t)→f_(t,e^(ε)) uniformly (pre-kill E positive); (7) converges to A_t(e^(ε)) by §2. On extinction side the factor 1_(Z_m>0) vanishes with high probability. Equality t=L has probability zero for fixed t. Finite simultaneous union of approximation errors proves joint vector convergence for every finite grid of positive times, together with the initial environment, to the continuous profile A_t(e^(ε)), zero after extinction. Include t=0 with zero value.

We now pass to the maximum of all generations, not an unproven path-level convergence. For fixed T, mesh d>0, choose deterministic grid 0=t_0<...<t_r=T with spacings ≤d. Every vertex of generation at most ⌊Tn⌋ has a unique ancestor at the most recent grid generation (including itself if exactly a grid vertex). Its displacement relative to this ancestor is centered Gaussian with variance ≤dn+1 conditional on the tree and environment; no independence between these Gaussian differences is needed for a union bound. There is no need for the source's whole-lifetime population tail Eq66 here. Directly, using E_ξ Z_k=e^{S_k} and Markov inequality conditional on environment, for every b>0,

    P(∃k≤⌊Tn⌋: Z_k>exp(S_k+bσ√n)) ≤(Tn+1)exp(−bσ√n).

Dividing by P(Z_⌊εn⌋>0) makes this tend to zero under P_(n,ε), even though the population event uses the same genealogy as the conditioning. By joint environment convergence §4, sup_{k≤⌊Tn⌋} S_k/(σ√n) is tight under P_(n,ε) (use the meander continued by unrestricted Brownian motion on [ε,T], before any artificial killing). Thus for fixed b=1 and C→∞,

    lim_{C→∞} limsup_n P_(n,ε)(max_{k≤⌊Tn⌋} Z_k>exp(Cσ√n))=0.      (*)

Only a finite-horizon count bound is needed for the Gaussian union below, and this derives it from first moments directly. On the complement, ≤(Tn+1) exp(Cσ√n) vertices up to Tn. Conditional tree Gaussian union bound shows, for fixed ρ>0 and d small enough depending on C,ρ,

    P_(n,ε)(some vertex differs from preceding grid ancestor
              by >ρ√σ n^(3/4), max_{k≤⌊Tn⌋} Z_k≤exp(Cσ√n))
       ≤(Tn+1) exp(Cσ√n)·exp(−ρ²σ n^(3/2)/(2(dn+1)))→0.

Conditioning on survival and population count uses no movement. Thus the scaled maximum up to T is between grid maximum of scaled positive parts and that maximum plus ρ, with failure probability tending to zero as first n→∞ and then C→∞ by (*) (with mesh chosen after C). For fixed ε,T, send C arbitrarily large, mesh sufficiently small, and ρ arbitrarily small; finite-grid convergence and continuity of limiting A_t show weak convergence of maximum over all generations ≤Tn to sup_{t≤T}A_t(e^(ε)). More formally bounded Lipschitz test functions have discrepancies bounded by Lipschitz constant·ρ plus twice supnorm times the exception probability; grid maximum of continuous limiting path converges to full maximum almost surely.

Finally probability of any later living particle after Tn, under initial survival with T>ε, is P(Z_⌊Tn⌋>0)/P(Z_(k_0)>0)→√(ε/T). Also P(L^(ε)>T)=√(ε/T) by the Brownian excursion duration formula (or meander endpoint and BM reflection). Send T→∞ and conclude

    L(M/(√σ n^(3/4)) | Z_⌊εn⌋>0) ⇒ L(W(e^(ε))).             (8)

This is a whole-lifetime conditional limit; early doomed branches and late survival both explicitly controlled.

## 6. Removing the conditioning and the exact constant

Use the normalized positive Itô Brownian excursion measure N with N(ℓ>t)=t^-1/2. Its law conditioned on ℓ>ε is the meander for initial ε followed by independent BM to zero, as above; disintegration by lifetime is (1/2)ℓ^-3/2 dℓ times excursion of duration ℓ, i.e. independent standard normalized Brownian excursion E rescaled by √ℓ. These are classical Brownian excursion facts (e.g. Revuz–Yor, *Continuous Martingales and Brownian Motion*, Ch.XII excursion measure; rescale local-time convention to stated duration tail). By (2) and Tonelli, for y>0,

    N(W>y)=∫_0^∞ (1/2)ℓ^-3/2 P(ℓ^(3/4)W(E)>y)dℓ
           = y^-2/3 E[W(E)^(2/3)].                           (9)

Strictly positive and finite: W(E)≤√(2 sup E), normalized excursion is a three-dimensional Bessel bridge (norm of three independent scalar Brownian bridges), hence sup has all finite moments. This also gives N(W=y)=0 for every y>0 by the absolutely continuous lifetime integration; thus the conditioned law in (8), even with ℓ>ε, has no atom at y>0.

Source Eq68 is precisely the early-death remainder estimate

    lim_{ε↓0} limsup_n √n P(M>n^(3/4), Z_⌊εn⌋=0)=0.

For every a>0, replace n by ⌊b n⌋ with 0<b<a^(4/3), so (⌊bn⌋)^(3/4)<a n^(3/4); choose initial fractional time slightly larger than ε/b, e.g. 2ε/b, and note extinction by ⌊εn⌋ implies extinction at this larger generation for all large n. Then the same estimate with ε replaced by 2ε/b, √n/√⌊bn⌋→b^-1/2, gives early remainder zero for a n^(3/4). Hence applicable to a=√σ y. This exact prior estimate avoids any novel unproved early-survival bound.

From source Eq8 and (8), at every y>0 for fixed ε,

    √n P(M>√σ n^(3/4)y, Z_⌊εn⌋>0)
       → K ε^-1/2 P(W(e^(ε))>y)
        = K N(W>y, ℓ>ε).

The complement is bounded by the preceding prior vanishing remainder as ε↓0. Monotone convergence of the excursion event to {W>y} and (9) give

    lim_n √n P(M>√σ n^(3/4)y)
       = K y^-2/3 E[W(E)^(2/3)].

For arbitrary real x→∞ squeeze between thresholds √σ n^(3/4) and √σ (n+1)^(3/4), with n=⌊(x/√σ)^(4/3)⌋. Multiplication by x^(2/3) and ratio of consecutive thresholds tending to1 yields (1). This completes the source conjecture under its exact assumptions, where the cited source input and new transfer have undergone two independent internal mathematical and source audits.

No assertion for non-Gaussian spatial jumps, heavy-tail environment without Assumption1, spatially random rather than generation-shared environment, or quenched tail universality is made.
