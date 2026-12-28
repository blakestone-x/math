# One common full-measure event for every smooth additive perturbation; sharp fixed-time-exponent loss

Two independently audited proofs support this strengthening of exact16092B All-Fixed-Smooth-Phase.md. It upgrades only quantifiers and adds the sharp fixed-time-exponent consequence of the already audited parent. Independent cold audits passed for this editorial; parent proof unchanged.

## 1. Uniform pathwise theorem

Use exactly the same Brownian-clock process z as parent, for any fixed a∈(0,1). There is a measurable event of probability1 on which, for EVERY real phi∈C∞([0,1]), including sample-dependent smooth selections, z+phi has exact rho-irregularity spectrum
    (0,min(1,a+1/(2K(phi))))  for finite K,
    (0,a]                     for K=∞,
where K is maximal finite derivative order at each point, or ∞ if any flat point. Every strict sufficient (gamma,rho) pair and necessary inequality and all endpoint conclusions of companion §1 remain valid. Thus the formerly fixed-deterministic-phi quantifier is upgraded to a single full-measure event uniform over all smooth shifts. No claim for merely C^1 random shifts or irregular random drifts. The strongly rho-irregular generic classes of source remain untouched.

Only the stochastic Hölder grid step of the companion needs modification; all deterministic multiplier and resonance bounds already used no randomness in phi beyond the fixed-integrand martingale. We give full replacement.

## 2. Countably uniform smooth classes and sup-norm entropy

Fix an integer m≥2, an integer M≥1, and consider the smooth real phi with ||phi||_{C^m([0,1])}≤M (max of derivatives j=0,…,m). Their sup-norm covering number at scale η∈(0,1/2) has log at most C_{m,M} η^−1/m log(2/η). Elementary proof: take intervals of length d comparable to (η/M)^(1/m), Taylor degree m−1 at each left endpoint with remainder ≤η. Quantize derivative j at each endpoint in bins of width η/(m d^j). Each of the m coefficients has O_{m,M}(1/η) possible levels (since d≤1), so the total log code count ≤C d^-1 log(2/η). Within each code, the difference of two functions is at most C η uniformly by Taylor and quantization. For any subclass, choose one true representative from each nonempty code. This gives deterministic finite nets IN the same subclass and same bound (radius Cη). No compatibility of Taylor polynomials across cells is needed because representatives are actual smooth functions.

For finite K theorem, further subdivide into countably many deterministic subclasses with:
- K fixed positive integer and at most J fixed number of zeros of phi' (none if K=1), each of finite derivative order≤K;
- disjoint neighborhoods radius δ=1/L around zeros, except truncation at endpoints, off these |phi'|≥1/L' and |phi''/phi'|≤L';
- within each neighborhood at distance d>0 to its center, |phi'|≥(1/L') d^(K−1), |phi''/phi'|≤L'/d.
Allow positive integer L,L',J arbitrarily large. Every finite-K smooth function belongs to one such class with some bounds (Taylor and compactness), and the C^m norm is finite for every m. If near an endpoint simply use one-sided truncated neighborhoods. The deterministic partitions and estimates (3.1)–(3.5) of the companion hold uniformly for members of each class; critical centers themselves need not uniform, only the bounds and count. For the high-frequency bound for every smooth phi, including flat points, no critical restrictions are imposed, only the C^m ball. Countably many such integer classes suffice.

## 3. Sub-Gaussian Hölder norms and union over smooth nets

A continuous real martingale M with bracket density bounded by deterministic L² satisfies
 P(|M_t−M_s|>u L √(t−s))≤2 exp(−u²/2)
by exponential martingale inequality. This holds also for increments at deterministic dyadic endpoints; for complex martingales apply real/imag separately. Consequently for any fixed ε∈(0,1/2) there are c,C>0 depending only on ε such that
 P([M]_{C^{1/2−ε}}>R L)≤C exp(−cR²), R≥1.                 (3.1)
Proof: at dyadic scale 2^−j, require all 2^j adjacent increments be at most u L 2^{−j(1/2−ε)}. Failure probability ≤2^(j+1)exp(−u² 2^{2εj}/2). Summation over j yields ≤C exp(−c u²) for u≥1 (geometric exponential dominates 2^j). Deterministic dyadic chaining for a continuous function bounds its entire C^{1/2−ε} seminorm by a constant times the supremum of these scaled adjacent increments: join s,t by dyadic chains of length O(|t−s|^{1/2−ε}) at successively finer scales. This proves (3.1). Bounded-interval martingales extended by zero integrand off the interval have the same bracket upper bound, so (3.1) applies without shell-duration constants.

Take frequency band Q=2^j, grid mesh Q^-4, O(Q^5) points, as companion, including N_j resonances. For every member of a fixed class select net representatives at sup-norm scale η=Q^-4 using §2. For each grid frequency and each representative use verbatim high construction (elementary inverse Laplacian with deterministic derivative term) and, in a finite-K class, the time-dependent low resolvent on the representative's own critical annuli. The number of annuli is uniformly O(1+log Q), because the lower cutoff Q^-1/K and radius bounds are uniform. All deterministic martingale derivative scales are uniform up to class constants, or in low case appropriate D which can vary across individual annuli: normalize each by that deterministic D-dependent scale exactly as companion. Thus all normalized bracket densities uniformly bounded.

The total number of normalized martingales to be checked in the band is at most
 C Q^5(1+log Q) exp(C Q^(4/m) log Q).
By (3.1) and union bound, probability that any normalized C^{1/2−ε} seminorm exceeds Q^ε is at most
 C Q^5(1+log Q) exp(C Q^(4/m) log Q − c Q^(2ε)).
Choose m>2/ε so 4/m<2ε. This is summable over dyadic Q. Borel–Cantelli gives the requisite scale-uniform martingale bounds simultaneously for all representatives in all large bands, and finite exceptional bands contain finitely many representatives and frequencies, hence have finite random constants. No stochastic regularity of an arbitrary non-net phi was assumed.

For a general phi of the class, take its nearest true representative psi in sup norm, distance≤C Q^-4, and nearest frequency xi' within Q^-4. The total occupancy integral differs by at most
 |I_{z+phi}(s,t;xi)−I_{z+psi}(s,t;xi')|
 ≤h [ |xi| ||phi−psi||∞ + |xi−xi'|(sup|z|+||psi||∞)]
 ≤C_omega h Q^-3.
This is negligible for all desired rho<1 and gamma<1. Thus we extend the full positive estimate from true representatives to all phi in a class. We do not need to compare their critical points or partition shells since only I_x is being interpolated. At the fixed exact resonance xi=N_j, the high forcing f_H is independent of phi; its separate integral is Lipschitz in phi with bound C h N_j ||phi−psi||∞, so the high bound (2.1) extends to every phi in every C^m class for the negative resonance argument (companion §5). In using it for a specific phi one can take any shorter interval on which phi’s phase is coherent, including ones selected after the sample, because the estimate is uniform all intervals.

For all exponents choose countable rational ε↓0 and m(ε)>2/ε. For each ε intersect the full-probability events for all integer M and finite-K subclasses and the unconditional C^m balls. This is a countable intersection, measurable and probability1. Every smooth phi belongs to an appropriate ball, and if K finite to an appropriate critical subclass, for every chosen m(ε). On this event the original companion deterministic interpolation proof yields its entire strict positive region for every such phi and parameters; the high resonance bounds uniformly in phi give the full endpoint obstruction pointwise for every phi, since the Taylor argument at its particular critical t0 and coefficient only requires a parameter-dependent q>0 and all-interval high estimate. The flat-point case uses any sufficiently large integer k. No union over uncountably many individual events occurs. This proves the advertised simultaneous theorem.

## 4. Exact fixed-gamma universal loss and matching source-specific sharpness

Let γ∈(1/2,1), ρ>1−γ, w any continuous (γ,ρ)-irregular real path, and φ any Lipschitz real function (C^1 suffices for source). Then w+φ is (γ,ρ−(1−γ))-irregular. This is an elementary fixed-time-exponent variant of the known perturbation estimates; related exact loss was already mentioned in Gubinelli's 2014 Kyoto workshop slides, “Facts about irregularity”, https://www.math.kyoto-u.ac.jp/~kusuoka/workshop/sa2014/gubinelli_slide2.pdf#page=8, and Galeati–Gubinelli Lemma83 gives spatial/time tradeoffs. We do not claim priority for this positive inequality.

For |xi|≥1 and h=t−s≤1/|xi|, integration by parts against the Lipschitz multiplier exp(i xi φ(r)) and the primitive F(r)=∫_s^r e^{i xi w(u)}du gives
 |I_{w+φ}|≤|F(t)|+|xi| Lip(φ)∫_s^t |F(r)|dr ≤C |xi|^-ρ h^γ.
If h>1/|xi| subdivide into N=ceil(|xi| h) intervals of equal size≤1/|xi|. Summing the short bounds gives C |xi|^-ρ N^(1−γ) h^γ≤C |xi|^{−ρ+1−γ} h ≤C |xi|^{−ρ+1−γ} h^γ on [0,1]. Frequencies≤1 trivial. This proves exact loss bound at fixed γ.

The loss 1−γ cannot be improved uniformly for any γ∈(1/2,1) and any starting ρ in the genuine Brownian irregularity band
    1−γ < ρ < 2(1−γ).                               (4.1)
Indeed fix any proposed loss 0≤ell<1−γ. Pick a satisfying
   ρ−(1−γ)< a < min(ρ−ell,1).
There is such a>0 because the left endpoint is in (0,1−γ)<1. The already audited affine parent gives x=z+t (γ,ρ)-irregular because ρ<2(1−γ) and ρ<a+1−γ. But x−t=z is not even (γ',ρ−ell)-irregular for any γ'>1/2, by fixed-interval resonant Fourier asymptotic and ρ−ell>a. Thus the exact minimum universal same-time-exponent spatial loss is 1−γ throughout (4.1), and the adverse example actually loses the smaller exponent in all time Hölder norms with γ'>1/2. At ρ≥2(1−γ) our Brownian family cannot give such an example; no assertion of universal sharpness there. The parent theorem already establishes exact maximal-exponent loss1/2 for every starting ρ∈(1/2,1); this finer fixed-γ statement is complementary and not a separate open-question count.

## 5. Source/priority scope

Parent exact source and direct registry gates remain. Conventional supplementary searches "rho-irregularity critical perturbation Brownian smooth additive phase time change", time-changed Brownian Fourier exponent/counterexample and authors plus critical points returned original/prevalence papers, later fBm stochastic sewing, unrelated work and above Gubinelli 2014 slide explicitly mentioning known fixed-γ loss. No matching smooth critical-order classification/common all-smooth event or sharpness construction appeared in inspected results; priority provisional. Source stronger polynomial-phase generic positive theorem unaffected. This pathwise quantifier upgrade demonstrates irregularity of the constructed clock path's smooth perturbations, not a general stable-under-perturbations theorem. No random SDE drift application or external publication claim.
