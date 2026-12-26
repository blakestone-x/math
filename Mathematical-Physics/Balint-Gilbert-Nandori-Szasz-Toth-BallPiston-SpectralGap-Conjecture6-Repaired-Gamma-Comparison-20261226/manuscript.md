# Diffusive spectral gap for the ball–piston energy exchange chain: the BGNST Conjecture 6 via scalar Gamma splitting

**Priority correction, December 26, 2026:** Yuan Gao, *Diffusive spectral gap for the ball–piston energy-exchange process*, aiXiv:2610.01293v2 ([primary PDF](https://aixiv.online/pdf/2610.01293v2)), Theorem 2.1, already establishes the same uniform physical BGNST gap, with the mixed Dirichlet shell, identical collision kernel, open/periodic boundary conditions and rate factors. This manuscript is an independent later proof, not the first resolution. Gao's Corollary 5.3 also proves the homogeneous shape-1/2 sublinear-rate family. Our arbitrary-fixed-positive-Gamma-shape unconditional mean-field gap and its direct correlation/freezing argument extend beyond that shape-specific theorem; priority for that broader statement remains provisional. [Detailed primary-source comparison](gao-prior-review.md).

**Post-audit and dependency correction (December 26, 2026):** The original proof (frozen original SHA-256 67eec5697ecdea6daf61e2f9a09b7c9953715cf2f0e86985dab9c0b09ee50923) passed its structural check, but a source audit then located a published gap in the sublinear mean-field dependency. The replacement [repair.md](repair.md) is a self-contained all-shape argument reviewed independently by [repair-independent-audit.md](repair-independent-audit.md) and [repair-energy-audit.md](repair-energy-audit.md), and the exact substitution is explained in [dependency-addendum.md](dependency-addendum.md). We have corrected the prior attribution and the invocation below; the physical Gamma-splitting/comparison and all other arguments are unchanged. No external peer review or definitive first-priority claim.

Candidate, December 26 2026. Primary stated conjecture: P. Bálint, T. Gilbert, D. Szász, I. P. Tóth, *What mathematical billiards teach us about statistical physics?*, arXiv:2009.06284, §4.2.3 printed p36 Conjecture6 (spectral gap for BGNST model of BGN+17). The stated goal is a uniform positive multiple of N^-2 for N ball–piston pairs in a one-dimensional chain. The coauthor Domokos Szász explicitly still described this lower bound as open in his April 17 2026 ESI lecture, https://www.esi.ac.at/events/t3231/. Actual stochastic collision kernel is Bálint–Gilbert–Nándori–Szász–Tóth, *On the limiting Markov process of energy exchanges in a rarely interacting ball-piston gas*, arXiv:1510.06408v2 §5.1 Eq(30), J. Stat. Phys. 166 (2017). Both live source IDs returned no repository code hits immediately before freeze.

IMPORTANT PRIOR: (1) M. Sasada, *Spectral gap for stochastic energy exchange model with nonuniformly positive rate function*, Ann. Probab. 43 (2015) 1663–1711, DOI10.1214/14-AOP916, arXiv:1305.4066, Eq(2.1) gives the homogeneous shape-γ scalar Gamma model; the original Theorem1 sublinear-rate proof contains a gap later identified by CPT. We do not invoke that disputed result. The separately audited all-shape sublinear repair [repair.md](repair.md), combined with valid Sasada Theorem2, gives the scalar gap at γ=m=1/2. The issue in the literal BGNST conjecture is the alternating mixed Gamma shapes 1 and 1/2 rather than the homogeneous Gamma law. (2) S. Peng, C. Deng, Y. Zou, *Fourier's law in the rare-collision limit of a ball-piston chain with stochastic boundary baths*, arXiv:2612.23908v1, direct §3.2 Lemma2 proves fixed-length block shell spectral gap with constant depending on block size and essentially the same two-step local-pair minorization. We explicitly credit that prior local mechanism and fixed-block result. Their argument does not supply a uniform N^-2 constant; the new load-bearing argument here is the Gamma splitting and conditional variance comparison to the homogeneous chain. Their separate claimed Fourier-law result for specific stochastic boundary baths also credited, not asserted new. (3) Carlen–Posta–Tóth arXiv:2504.13533v2 explicitly identified the sublinear gap in Sasada and resolves the flat shape-one law; their method and suggested broader Gamma extension are credited. The independently audited repair bundled here supplies the arbitrary-Gamma sublinear theorem needed for this proof. Direct focused source/title/conjecture searches returned no prior exact uniform mixed-shape BGNST gap. No comprehensive priority, external acceptance or formal verification claim.

## 1. Statement and actual model

Consider a chain of 2N alternating sites, N planar balls and N one-dimensional pistons, N≥1. Nearest-neighbor pairs are always ball–piston. Either open path or periodic chain; periodic additional bond(s) nonnegative and harmless for the lower bound. Fix positive total kinetic energy S=2N e with e>0 mean energy per physical site. The state x_i≥0, Σ x_i=S. Conditional on total S, the invariant measure is the mixed Gamma law, namely
 (x_1,…,x_{2N})/S ~ Dirichlet(α_1,…,α_{2N}),
 α_i=1 if ball, α_i=1/2 if piston.
This is precisely the law obtained from independent Gaussian velocity components conditional on total kinetic energy; the two degrees of freedom at a ball contribute shape1, one at a piston shape1/2.

For a bond with incoming ball energy b and piston energy p, s=b+p, original Eq(30) gives outgoing piston q in (0,b), outgoing ball s−q, jump rate density
 κ max(√q,√p)/√[q(b−q)] ·1_{0<q<b} dq,                       (1)
where κ=|∂Γ_bp|/(2π|Γ|)>0 is the common geometric/time prefactor, or its fixed positive rescaled value in the rare-collision Markov limit. We permit bond coefficients κ_i bounded uniformly below κ_->0 and above κ_+<∞ (fixed κ is the source homogeneous geometry). Generator is sum over adjacent bonds of the corresponding replacement operator minus identity. Spectral gap of −L in L² of that invariant measure is
 λ_N(e)=inf_{Varπ f>0} D(f)/Varπ f,
 D(f)=−⟨f,Lf⟩π.
Then there are universal constants C_1,C_2>0 independent of N,e such that
 C_1 κ_- e^{1/2}/N² ≤ λ_N(e) ≤ C_2 κ_+ e^{1/2}/N².         (2)
This proves the literal nonzero const.N^-2 lower bound at fixed mean energy, indeed the sharp order including energy scaling. Claim is for the BGNST stochastic energy process, not the deterministic billiard spectral gap, and does not derive its hydrodynamic limit, microscopic equilibration, or Fourier's law.

## 2. Pair reversibility and uniform two-step lower bound

Normalize pair sum s=1 and drop κ=1; denote normalized piston energy p∈(0,1), outgoing q. Generator
 (L_0 f)(p)=∫_0^{1−p} k(p,q)[f(q)−f(p)]dq,
 k(p,q)=max(√p,√q)/√[q(1−p−q)].
The pair stationary density is π_0(dp)=dp/(2√p), the Beta(1/2,1) law. Detailed balance holds because
 π_0(dp)k(p,q)dq= max(√p,√q)/(2√p√q√(1−p−q)) ·1_{p+q<1} dpdq
is symmetric. These are exactly conditional laws of the full mixed Gamma distribution when other sites fixed and pair sum fixed. Hence the full chain reversible as well.

The total rate r(p)≤π (here π is numerical circle constant): max(√p,√q)≤1 and ∫_0^{1−p} dq/√[q(1−p−q)]=π. Thus P=I+L_0/π is a reversible Markov kernel on the open pair energy interval; includes its nonnegative diagonal holding. For p≥1/2, restrict q∈(0,(1−p)/2)⊂(0,1/4): k≥√p/√[q(1−p−q)], integration gives at least π/(2√2). For p<1/2, q∈[1/8,1/4] allowed and k≥1/√(1−p−q)≥1, so integral at least1/8. Therefore uniformly
 P(p,(0,1/4])≥1/(8π).
For q∈(0,1/4] and y∈[1/4,1/2], q+y<1, the same inequality k(q,y)≥1 gives P(q,dy)≥dy/π there. Consequently
 P²(p,dy)≥1_{[1/4,1/2]}dy/(8π²)=ε ν(dy),  ε=1/(32π²),
where ν is uniform probability on [1/4,1/2].

For reversible P,
 ⟨f,(I−P²)f⟩π0
 = 1/2 ∫π0(dp)P²(p,dq)(f(p)−f(q))²
 ≥(ε/2)∫π0(dp)ν(dq)(f(p)−f(q))²
 ≥(ε/2) Varπ0 f.
The last uses fixed q and expand around π0 mean (ν density bounded relative π0 so all integrals legitimate for L²). On the other hand I−P²=2(I−P)−(I−P)²≤2(I−P) as quadratic forms, regardless whether P has negative eigenvalues. Thus
 −⟨f,L_0 f⟩π0 =π ⟨f,(I−P)f⟩π0 ≥1/(128π) Varπ0 f.        (3)
The exact local rate prefactor κ and total pair sum s restore multiplier κ√s: in (1) substitute outgoing fraction q=sQ, incoming fraction p=sP; numerator scales √s, denominator s, dq=s dQ. Hence pair form gap at arbitrary s≥0 is at least c0 κ√s with c0=1/(128π), and zero-total pair is trivially irrelevant. This is an explicit elementary version of the fixed-pair mechanism credited to Peng–Deng–Zou §3.2; the new general N estimate follows next.

## 3. Gamma splitting comparison to homogeneous scalar chain (key theorem)

Replace every physical ball site by TWO consecutive scalar energy coordinates, and every piston by ONE scalar energy coordinate, preserving original site order. Total scalar sites M=3N. Take the homogeneous scalar energy law
  (y_1,…,y_M)/S~Dirichlet(1/2,…,1/2).
Let P_block map y to the physical block sums x, i.e. each ball's sum of two coordinates and each piston's single coordinate. By independent Gamma additivity, the pushforward is exactly the original mixed Dirichlet law on physical energy shell. This also follows from elementary Dirichlet aggregation; conditional split of each ball is Beta(1/2,1/2) given its sum, independent across blocks given physical x.

On this scalar path take the homogeneous Sasada heat-bath exchange process: adjacent coordinates y_j,y_{j+1} replaced at rate (y_j+y_{j+1})^{1/2} by a fresh Beta(1/2,1/2) fraction of their conserved sum. Denote its Dirichlet form D_*(F). The scalar equilibrium is the homogeneous conditioned Gamma law above. For any physical f, lift F(y)=f(P_block y), with Var(F)=Varπ(f) exactly.

Every adjacent scalar bond either joins two coordinates in one ball block or crosses exactly one original adjacent physical bond. Intra-ball updates keep the block sum fixed and hence contribute ZERO to D_*(F). There is exactly one crossing scalar bond for each original open path bond. Fix any such scalar bond crossing original ball/piston pair and condition on all scalar variables outside this physical pair (but not the ball's extra coordinate). The remaining three coordinates have fixed sum s and conditional Dirichlet(1/2,1/2,1/2) proportions. Their block aggregation (b,p) has precisely the Beta(1/2,1) normalized piston law π_s (s times π0). The scalar-bond Dirichlet contribution conditional on this exterior equals
 E[(y_j+y_{j+1})^{1/2} Var(F | all other scalar coordinates and this scalar pair sum) | physical-pair exterior],
by the heat-bath conditional independent draw (the 1/2 in Dirichlet jump integral cancels the two copies). Since y_j+y_{j+1}≤s, bound by √s times conditional expectation of that variance. By the law of total variance this expectation is ≤Var(F | physical-pair exterior) = Var_{π_s}(f with physical exterior fixed). No assumption of equality between the projected scalar generator and original kernel; this is solely comparison of stationary Dirichlet forms on lifted functions.

By (3), the physical bond conditional form dominates c0 κ_i √s Var_{π_s} f. Average over the exterior (which pushes forward to true physical law), conclude
 D_*(F) ≤ (c0 κ_-)^-1 D(f)                                (4)
after summing all scalar bonds. In a periodic original chain one can use just the scalar path and the corresponding open subset of physical bonds; missing positive Dirichlet terms in original do not weaken (4). All forms finite on L² at fixed S because rates bounded above by constant depending on S and finite N (the pair rate≤κπ√s; no issues at sets of stationary measure zero).

Now apply the audited all-shape sublinear mean-field and nearest-neighbor repair in [repair.md](repair.md), Sections 7–8, using the valid Sasada Theorem2 comparison and independently proved fixed-three-site positivity. This applies to the actual scalar chain of Eq(2.1), shape γ=1/2 and rate exponent m=1/2; the disputed original sublinear Theorem1 proof is not assumed. The two-site gap is exactly (2 E_scalar)^{1/2} by a complete heat-bath projection at fixed pair sum, satisfying her hypothesis for all energies. Total scalar mean E_scalar=S/(3N)=2e/3. Thus there exists C_S>0 depending only on these fixed parameters, independent of e,N, such that
 D_*(F) ≥ C_S (2e/3)^{1/2}/(3N)^2 ·Var(F).
Combining with (4) yields desired C_1 κ_- e^{1/2}/N² lower bound for every N≥1. The constants arose from a fixed-size pair gap and the independently audited repaired scalar chain theorem: no N-dependent block minorization cost. This is the distinguishing new mechanism overcoming hybrid ball–piston invariant shapes.

## 4. Sharp upper order and energy dependence

Let m=2N physical sites and choose φ_i=cos(2π i/m), 1≤i≤m, valid for either open or periodic chain (for m=2 even if period duplicates a bond, multiplicity bounded2). Set f(x)=Σφ_i x_i. Put A=Σα_i=3N/2=3m/4, and ̅φ=(Σα_iφ_i)/A. Mixed Dirichlet covariance gives
 Varπ f = S²/[A(A+1)] Σα_i(φ_i−̅φ)^2.
Since α_i≥1/2, for every constant c, Σα_i(φ_i−c)^2≥(1/2)Σ(φ_i−c)^2. Unweighted φ mean0, squared sum≥m/2 (m2 exact m), hence Var≥c e² m with absolute positive c for all m≥2.

In a jump on physical bond i,j, only its two energies change, total s fixed, so |Δf|≤|φ_i−φ_j|s. Pair total rate≤κ_i π√s by normalization. Thus D(f)≤(κ_+ π/2)Σ_bonds(φ_i−φ_j)^2 E[s^{5/2}]. For each bond, s/S~Beta(3/2,A−3/2) for m>2; for m=2 s=S deterministically, same beta moment formula by cancellation. In particular E[s³]=S³(3/2)(5/2)(7/2)/[A(A+1)(A+2)]≤C e³ and E[s^{5/2}]≤(E[s³])^{5/6}≤C e^{5/2}. Since |φ_i−φ_j|≤2π/m for consecutive indices including wrap, sum squared differences ≤C/m. Therefore D(f)≤C κ_+ e^{5/2}/m, dividing by variance gives λ_N≤C κ_+ e^{1/2}/N². This standard type of test function follows the spirit of Sasada Remark1.3, here with exact mixed Dirichlet covariance; not new standalone innovation. The exponent e^{1/2} also follows from exact homogeneous scaling of (1).

## 5. Scope and conclusion

Conjecture6 explicitly concerns the associated stochastic Markov energy jump process on the alternating 1D chain. Its hybrid Gamma shape obstruction is removed by the latent scalar chain, whose invisible intra-ball exchanges and conditional variance comparison control the true process. The theorem proves sharp diffusive spectral order independent of chain length, beyond fixed-size gap already in Peng–Deng–Zou. It does NOT claim a stochastic hydrodynamic limit, specific conductivity, deterministic microscopic billiard rare-interaction limit, or a dynamical-system spectral gap. No simulations, no device performance, no external acceptance. Priority still provisional because contemporary source archives and expert review may contain additional work.