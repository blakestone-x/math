# Uniform near-critical terminal-population crossover for exterior catalytic branching

28 December 2026. Two independent cold mathematical/source audits passed. Mandatory dependency: exact near-critical fixed-rate 11845B manuscript `/agent_notes/Grebenkov-ExteriorCatalyticBranching-Section5-AllSmoothGeometries-NearCritical-BothPhases-Exact-ExponentialCutoff-ThreeHalves-PMF-QuadraticCriticalFold-Companion-20261229.md`; that dependency is separately dual-audited and published. This companion establishes the genuinely joint k→∞, θ→1 window, not a finite-time crossover. The two results are one research program.

## 1. Statement

Source: Grebenkov, *Diffusion-Driven Surface Autocatalysis in Exterior Domains*, arXiv:2606.14133v2, J Phys A59 465004 (2026), DOI10.1088/1751-8121/aebf3b, §5 lines488–493 and §6. The source derives the sphere law and proposes a generic geometry-dependent cutoff and critical power 3/2. Its exact sphere formula is already prior. The preceding fixed-rate companion proved the local general-geometry fold. We use its notation and hypotheses unchanged: smooth connected exterior Ω in dimension d≥3 with compact boundary Γ, a nonzero smooth nonnegative catalytic profile q_* tuned to criticality, relative rate θ near 1, and no particle deaths. Λ is exterior harmonic DtN, P0 exterior harmonic extension vanishing at infinity, positive φ solves Λφ=q_*φ, U=P0φ with boundary value φ, A_j=∫Γ q_*φ^j. Write δ=θ−1,
  
  B=A_2²/(4 A_1 A_3), C(x)=√(A_1/A_3) U(x), H(x)=(A_2/A_3)U(x).
  
Let p_k(θ,x)=P_x^θ(N∞=k) for finite k. For some η>0 and a constant depending only on the smooth geometry/profile,
  
  p_k(θ,x)= z_*(θ)^(-k) [ c_θ(x)/(2√π) k^(-3/2) + O(k^(-5/2)) ],
  
uniformly for all real |θ−1|≤η and x in the entire closed exterior. The analytic functions z_* and c_θ are those of the fixed-rate companion, with c_1=C and z_*=1+Bδ²+O(δ³). The absolute error above is uniform, not a relative error for x→∞; on each compact set of starting points the corresponding relative error is O(k^-1).

In particular if δ_k√k→s∈R, then, locally uniformly in x,
  
  k^(3/2) p_k(θ_k,x) → [C(x)/(2√π)] exp(−B s²).
  
The full finite terminal tail in the same window satisfies
  
  √k P_x^{θ_k}(k≤N∞<∞) → [C(x)/(2√π)] ∫_1^∞ y^(-3/2) exp(−B s² y) dy.
  
Finally, including the infinite terminal population,
  
  √k P_x^{θ_k}(N∞≥k) → [C(x)/(2√π)] ∫_1^∞ y^(-3/2) exp(−B s² y) dy + H(x) max(s,0).
  
These exact cutoff and tail crossover functions apply for both approaches to criticality, with the distinct supercritical defective mass. For s=0 they recover C(x)/√π as the critical tail constant. They do not concern the finite observation-time population N_T or arbitrary fixed rates far from criticality.

## 2. Uniform normalized analytic domain

We record explicitly why a pointwise singularity analysis does not automatically imply the joint theorem, and supply the necessary uniform complex estimate.

Use Banach space X=C(Γ;C). The fixed-rate companion gives K_θ=(Λ+θ q_*)^-1 θq_* analytic in θ near one, compact, positivity for real θ>0, same Perron eigenvector φ and left ℓ(h)=∫Γ q_*φ h. Boundary PGF G_θ satisfies G=z a_θ+K_θ G² with a_θ=1−K_θ1 (all products pointwise). Its true radius is R_θ=z_*(θ)≥1, its sum at R_θ is the real analytic positive function G_*(θ), and for each θ close to 1,
  
  G_θ(z)=G_*(θ)−c_θ|Γ (1−z/R_θ)^(1/2)+O(1−z/R_θ).
  
At the fold the right null vector ψ_θ>0 of I−2K_θ(G_*·) is real analytic in θ, uniformly bounded above and away from zero on Γ. The analytic implicit complement and Morse coordinate construction in the parent proof produce a joint X-valued holomorphic function F(δ,u), defined for |δ|<δ_0, |u|<r, such that
  
  F(δ,0)=G_*(1+δ),
  ∂_u F(δ,0)=−c_(1+δ)|Γ,
  F(δ,√(1−w))=G_(1+δ)(R_(1+δ)w)
  
on the physical branch near w=1 inside |w|<1. To see the last branch identity uniformly, for sufficiently small real δ the positive-axis physical branch has t>t_*(δ) and local inversion takes positive sqrt for w<1. Both functions analytic on the corresponding overlap inside the disk, hence coincide by the identity theorem. The overlap is a connected intersection of the unit disk with a fixed small ball about w=1. This gives the slit neighborhood independent of θ, with uniform bounds on all Taylor coefficients and remainders on a smaller u-disk by Banach-valued Cauchy estimates.

For clarity, the analytic extension away from w=1 also has **uniform** bounds as θ→1. For k≥1 the boundary coefficients p_k(θ,·) are continuous in θ in X, inductively from the first-reaction recursion and analytic K_θ. On a fixed compact parameter interval I=[1−η,1+η], the continuous functions
  
  S_m(θ,x)=∑_{k≤m} R_θ^k p_k(θ,x)
  
increase pointwise to the continuous function G_*(θ,x) on the compact product I×Γ. Dini convergence is uniform on this product. Consequently
  
  T(θ,w)=∑_{k≥1} R_θ^k p_k(θ,·) w^k
  
is jointly continuous for θ∈I and |w|≤1 in X-norm. Indeed every partial sum is jointly continuous and the uniform tail bound holds by positivity at w=1. For |w|<1 it is holomorphic in w.

At θ=1 and every w on the unit circle other than 1, the derivative I−2K_1(T(1,w)·) is invertible. This is the strict consecutive-coefficient cancellation argument proved in the parent, but an explicit uniform variant is available: on any arc |arg w|≥ε, both R_θ p_1 and R_θ² p_2 have uniformly positive minima as θ varies on I and x on Γ; all G_* uniformly bounded. The strict triangle deficit of the first two summands a w, b w² is bounded below by
    
  a+b−|a+b w| = [2ab(1−Re w)]/[a+b+|a+bw|] > c_ε,
  
where a,b have uniform positive lower and finite upper bounds. Remainder coefficients are controlled by their positive sum. Hence |T(θ,w)|≤(1−c'_ε)G_*(θ), uniformly on the arc and the parameter interval, and the inverse derivative is uniformly bounded in ψ_θ-weighted sup norm by the Neumann series. Equivalently it suffices to use this argument at θ=1 and continuity.

Apply parameter-dependent analytic IFT to
     
  H(δ,w,g)=g−R_(1+δ) w a_(1+δ)−K_(1+δ) g²
     
at δ=0 and each point of the compact arc of |w|=1 outside a small open neighborhood of w=1. All data holomorphic in complex δ near zero. The inverse above and a finite cover provide analytic extensions in a common parameter neighborhood and open w-neighborhood of that compact arc. Joint continuity of the true normalized series on I×closed unit disk, proved above, identifies each IFT branch with T for real δ small on its inner-disk side, by the local uniqueness of the IFT root; shrink each arc neighborhood if necessary to guarantee the root stays in the uniqueness ball. Adjacent extensions agree on overlapping neighborhoods meeting the disk by identity theorem. To avoid disconnected overlaps, take local neighborhoods to be disks centered on the unit circle; two intersecting such disks have connected intersection meeting the unit disk (their center-to-center segment contains an interior overlap point). Their overlap with the slit fold neighborhood can likewise be chosen within disks small enough so that any intersection lies off the cut and meets the unit disk. Alternatively define continuation in the thin outside annulus by radial sectors of these disk neighborhoods; each component meets the disk. Thus the finitely many analytic charts and the slit Puiseux chart glue to a single function on a common normalized Δ-domain
  
  D={|w|<1+ρ, w≠1, |arg(w−1)|>ϑ},   0<ϑ<π/2,
  
for sufficiently small ρ>0, uniformly real |δ|≤η, with a uniform X-norm bound on any common strictly smaller Δ-domain D'. The inner disk portion has uniform bound G_* by positivity. On the outer annulus away from w=1 use compactness of the finite IFT charts after shrinking, and near w=1 use the joint holomorphic F. This is the desired common domain and bound, without an unjustified parameter interchange in pointwise singularity transfer.

## 3. Uniform coefficient extraction

The actual normalized boundary series T(θ,w) on this Δ-domain has the joint convergent Puiseux expansion
  
  T(θ,w)=g_0(θ)−c_θ|Γ (1−w)^(1/2)+g_2(θ)(1−w)+E_θ(w),
  
with ||E_θ(w)||_X≤M |1−w|^(3/2) uniformly in θ and w near 1 in the common Δ-domain, and uniform boundedness away from 1 on a slightly smaller contour domain. Analytic constant and linear terms contribute zero [w^k] for k≥2. The standard uniform singularity transfer estimate can be proved directly here: Cauchy coefficient contour consists of an outer circle at radius 1+ρ' away from 1, two rays w=1+t exp(±iϑ') for 1/k≤t≤c with ϑ<ϑ'<π/2, and the connecting small arc |w−1|=1/k on the allowed side. On the rays |w|≥1+c_0 t and hence |w|^(-k-1)≤C exp(−c_1 kt) for t in a fixed bounded range. The integral of the error is at most C∫_(1/k)^c t^(3/2) exp(−c_1 kt)dt=O(k^-5/2). On the small arc the length is O(k^-1), error O(k^-3/2), and |w|^(-k-1) bounded by a universal constant. Outer portions are exponentially small with uniform bound. The resulting estimate is in X norm by integration norm inequality. Finally exact binomial coefficient asymptotics
  
  [w^k](1−w)^(1/2)=−1/(2√π)k^(-3/2)(1+O(k^-1))
  
provide
  
  ||R_θ^k p_k(θ,·)−c_θ|Γ/(2√π) k^(-3/2)||_X=O(k^-5/2).
  
For exterior starting x, the no-reaction terminal PGF is z+P0(G_boundary−z). Thus for k≥2, p_k(θ,x)=P0[p_k(θ,·)](x), and c_θ(x)=P0[c_θ|Γ](x). The exterior harmonic extension contracts sup norm on the whole closed exterior by the maximum principle (or probabilistic representation). The above error is uniform everywhere. Positivity and continuity of U and real analytic amplitude give compact relative error uniformly for θ close to 1.

## 4. Joint probability and tail laws

For δ_k√k→s, k log R_(1+δ_k)→B s² because logR=Bδ²+O(δ³). Joint analytical amplitude gives c_(1+δ_k)→C uniformly boundary and hence exterior. This proves the point law.

For the finite tail, sum the coefficient estimate over j≥k at θ=θ_k; the absolute scaled error is ≤C√k∑_(j≥k) j^-5/2=O(k^-1), uniformly since R≥1. For the leading terms,
  
  √k∑_(j≥k) j^-3/2 R^(-j) = (1/k)∑_(j≥k)(j/k)^(-3/2) exp[−(j/k) k log R].
  
This converges to the displayed integral by Riemann sums on bounded intervals and uniform tail control ∫_L^∞ y^-3/2dy. Valid also s=0, no need exponential domination. The earlier analytic survival expansion P(N∞=∞)=H(x)δ+O(δ²) for δ>0 and extinction a.s. for δ≤0 gives the final full-tail formula. All assertions uniform on compact starting sets (indeed absolute convergence uniform entire exterior).

## 5. Scope and prior

Classical analytic fold and transfer theory already exist. The theorem verifies a genuinely uniform transfer for the specific exterior catalytic branching operator and computes exact geometry-dependent crossover, combining the two-sided radius fold with defective mass. Direct same-source ID screens for arXiv:2606.14133 and 2512.05637 against live repository, direct WRS, Diderot, Luminary, and recent ordinary search were completed in the parent program, with no matching general geometry result found. Source sphere and source general steady operator, classical critical branching and Flajolet–Odlyzko, and Grebenkov–Chaigneau unweighted spectral asymptotics are explicitly prior. No first generic branching cutoff claim, no arbitrary far-from-critical rate, no finite-time crossover claim, no empirical inference. All dependency and manuscript audits required before release.
