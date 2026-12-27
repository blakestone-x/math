# Exact narrow-sector optimal power-logconcavity scale and universal-scaling obstruction

Candidate theorem, pending independent review and final priority. This concerns actual optimal scaling, not the already solved existence result.

## Source and priority
G. Crasta and I. Fragalà, *Power-logconcavity of the Laplacian ground state*, latest arXiv:2602.24093v2 (December 10, 2026), direct https://arxiv.org/pdf/2602.24093 . Remark 4, printed p3, defines optimal κ* for exponent 1/2 via a Hessian formula, reports numerical results on sectors with angles 30°, 15°, 5°, and shows universal unscaled κ*=1 is false using Proposition 13/Example 14 (equilateral triangle). Theorem1 Eq3 gives a positive domain-dependent scale which decays like exp[−(3/2π²)λD²] for thin domains. After Theorem5, printed p4, the authors raise strengthening their global result as an open question. We determine the exact asymptotic of **optimal** scale for all narrowing sectors and every fixed power exponent 0<α<1; in particular, no dimension-dependent positive uniform scale exists at α=1/2. This does not assert the optimal global λD² bound for arbitrary convex domains, or solve the authors' full strengthening question. The earlier Ishige–Salani–Takatsu arXiv:1809.05648 conjecture is already answered by Crasta–Fragalà, and not claimed here. Recent QSW arXiv:2606.03684v1 addresses scaled lower-power logconcavity and related OU results; no novelty for those. Classical Debye asymptotics, Bessel product and zero limits explicitly credited to NIST DLMF below. Current exact source-ID GitHub code search on blakestone-x/math returned empty before work; conventional targeted “power-logconcavity”/sector/threshold/asymptotic and exact-source specialist WRS, Hexagon, clopen, certXiv, alphaXiv search returned no exact sector limit found. Limited search is not proof of priority.

## Theorem
For ν>1 let Ω_ν be the unit-radius planar circular sector of opening π/ν, a bounded convex open domain. Let u_ν be its positive first Dirichlet eigenfunction, normalized by maximum 1. For α∈(0,1), define
    κ*_(α,ν) = sup{κ∈(0,1] : [−log(κu_ν)]^α is convex on Ω_ν},
    c_(α,ν)=−log κ*_(α,ν).
Then
    lim_(ν→∞) c_(α,ν)/ν = C_α,
    C_α=max_{0≤s<1} [(1−α)s³+s−atanh(s)].             (1)
For α≥2/3, C_α=0. For α<2/3 the maximum occurs uniquely at
    s_α=sqrt(1−1/[3(1−α)])∈(0,1),
and C_α>0. In particular
    C_(1/2)=7/(6√3)−atanh(1/√3)>0 ≈ 0.015096.
Writing opening ω=π/ν,
    κ*_(1/2,ν) = exp[−(π C_(1/2)+o(1))/ω].
Consequently the infimum of optimal κ over bounded convex domains is zero in every dimension d≥2 for all α<2/3. The leading exponential degeneracy is actual, not merely a failure of a sufficient lower bound. For α≥2/3 we claim only zero leading exponent for this family, not a uniform positive scaling or no scaling required.

## 1. Exact Hessian and radial reduction
Set j=j_(ν,1), first positive zero of J_ν, and M_ν=max_{0<r<1} J_ν(jr)>0. Standard separation of variables (or positivity and uniqueness of Dirichlet first eigenfunction) gives
    u_ν(r,θ)=J_ν(jr) sin(νθ)/M_ν,    0<r<1, 0<θ<π/ν.
Indeed the positive separated eigenfunction solves eigenproblem, vanishes on both sides and circle, belongs to H0¹ by its local O(r^ν) behavior, and positivity characterizes first eigenfunction. Let v=−log u=F(r)+G(θ), F=−log(J_ν(jr)/M_ν)≥0; G=−log sin(νθ)=0.5 log(1+t²) with t=cot(νθ). Set q=rF'(r), b=r² F''(r). Bessel canonical product DLMF 10.21.15, https://dlmf.nist.gov/10.21.E15, implies for r_k=j_(ν,k)/j≥1:
    q=−ν+Σ_{k≥1} 2r²/(r_k²−r²),
    b=ν+Σ_{k≥1} 2r²(r_k²+r²)/(r_k²−r²)².
Products and derivative sums converge locally uniformly on (0,1). Thus b≥ν, b≥|q|; the latter follows b−q=2ν+Σ 4r⁴/(r_k²−r²)²≥0 and b+q≥0. Also q strictly increases from −ν to +∞; the first summand has pole at 1. Unique r_m with q(r_m)=0 is the radial maximum of J_ν(jr), hence F(r_m)=0 and F monotone decreasing before r_m.

In orthonormal polar frame, direct Euclidean Hessian formula gives
    r∇v=(q,−νt)^T,
    r² D²v= [ b               νt
               νt    q+ν²(1+t²) ].
Its determinant is D=b(q+ν²)+(b−1)ν²t²>0 for ν>1: q≥−ν, b≥ν, so Hessian is positive definite. With W=∇v^T (D²v)^−1 ∇v, completion of square gives
    W=q²/b + ν²t²(b+q)²/[bD].
Since |q|≤b and b>1, correction lies between 0 and 4b/(b−1)≤8 for ν≥2 (for t=0 it vanishes). Therefore angular nonnegative G subtracts from objective and
    (1−α)q²/b − F
      ≤ sup_θ[(1−α)W−v]
      ≤ (1−α)q²/b − F + 8(1−α).                      (2)
The lower is attained at θ=π/(2ν). No estimate loses order ν anywhere, even near walls.

For κ<1 let c=−log κ>0. Differentiating (c+v)^α gives positive multiple of D²v − (1−α)/(c+v) ∇v∇v^T. By positive definite Hessian and rank-one matrix test the condition for convexity on convex Ω is precisely
    c≥ sup_Ω [(1−α)W−v].
This extends to c=0 by monotone continuous pointwise limit of convex functions if admissible for all c>0; if supremum positive, inadmissibility at c=0 follows from local Hessian where v>0 and objective positive. The supremum is nonnegative because v=0, grad v=0 at maximum. The endpoint bounds below establish finiteness for ν≥2 (ν→∞ is enough). Thus c_(α,ν) equals this supremum, consistent at α=1/2 with actual source Remark4.

## 2. Compact radial asymptotics
For each compact subinterval of (0,1), j/ν→1 (classical large-order first-zero asymptotic DLMF §10.21(vii)–(viii)), so x=(j/ν)r stays in compact subinterval of (0,1) for large ν. Put s=sqrt(1−x²) and A(x)=atanh(s)−s. Uniform Debye expansion below the Bessel turning point, including the derivative expansion, gives
    log J_ν(νx)=−ν A(x)−(1/2)log(2πν)−(1/2)log s + O(ν^-1),
    J'_ν(νx)/J_ν(νx)=s/x+x/(2ν s²)+O(ν^-2).          (3)
These are classical Debye expansions DLMF 10.19.3–10.19.4, with compact-uniform remainder away from turning point also following from uniform Airy expansion §10.20: https://dlmf.nist.gov/10.19 and https://dlmf.nist.gov/10.20 . For the ratio, derivative is with respect to Bessel argument; the logarithmic derivative of leading exponential and prefactor gives s/x and x/(2νs²), and Debye correction of relative order ν^-1 contributes order ν^-2 after differentiation in x and division by ν. This uses derivative expansion, not unsupported differentiation of a scalar O-error. Equivalently derive by quotient of the first two terms of 10.19.3 and 10.19.4.

Schläfli integral DLMF 10.9.6, for real ν>0 and positive real arguments, yields |J_ν(z)|≤1+1/(πν) by bounding cos integral and final exponential integral by ∫exp(−νt)dt. So limsup ν^-1 log M_ν≤0. Conversely M_ν≥J_ν(jr) for each fixed r<1, whence liminf ν^-1 log M_ν≥−A(r) by (3); take r↑1 to get zero. Thus log M_ν=o(ν). It follows uniformly on compact radial intervals that
    F(r)/ν→A(r)=atanh(s_r)−s_r, s_r=sqrt(1−r²),
    q/ν→−s_r.
To handle b at order ν despite cancellation of order ν² terms, use radial Bessel differential equation exactly:
    b=q²−q+(jr)²−ν².                                 (4)
From derivative expansion q=−ν s−x²/(2s²)+O(ν^-1). Thus q²=ν²s²+ν x²/s+O(1), −q=ν s+O(1); (jr)²=ν²x². Leading ν² cancels in (4), leaving b/ν=s+x²/s+O(ν^-1)=1/s+O(ν^-1), uniformly on compact r intervals. Consequently q²/(νb)→s_r³.

## 3. Uniform endpoint control (NOT extrapolating Debye beyond its range)
For sufficiently small fixed r0>0, A(r0)>2, and for large ν, F(r0)>ν and q(r0)<0. For r≤r0, q∈[−ν,0] by monotonicity, b≥ν, F≥F(r0), so objective (1−α)q²/b−F<0. In fact this argument and radial compactness hold for every fixed α in (0,1); r0 can be common.

For a fixed r1<1 sufficiently near 1, q(r1)<0 for large ν from compact asymptotic, so r_m>r1. For r in [r1,r_m] one has q(r1)≤q≤0 and b≥ν, F≥0; objective divided by ν is <=q(r1)^2/ν²→1−r1². Hence this upper bound tends to zero as r1↑1.

For r≥r_m use q≥0 and (4). At r=r_m, b=(jr_m)²−ν²>0, so for all larger r, b≥q²−q. If q≥2, q²/b≤q/(q−1)≤2. If 0≤q<2, q²/b≤4/ν. Thus objective is bounded above uniformly by 2+4/ν on [r_m,1), with no turning-point estimate at all. Compact intervals have finite objective, so the radial and angular supremum is finite. Lower bound zero is always available at r_m,t=0. Combining these endpoint controls with (2) and compact convergence proves
    lim c_(α,ν)/ν= max_{0≤s<1} [(1−α)s³+s−atanh(s)].
For lower bound any fixed r in (0,1) gives corresponding interior s; zero attained as objective at max. Upper: limsup bounded by maximum of compact interior supremum, 0 and 1−r1²; then r1↑1. This proof is uniform at both radial/angle singular boundaries.

## 4. Exact scalar maximization and dimension extension
Derivative h'_α(s)=s²[3(1−α)−1/(1−s²)]. For α≥2/3 it is nonpositive on [0,1), strictly negative for s>0, and h(0)=0. For smaller α increasing for 0<s<s_α then decreasing on (s_α,1), with limit −∞ at 1. Thus unique positive maximizer and strictly positive constant. At α=1/2, s=1/√3 gives C=7/(6√3)−atanh(1/√3)≈0.015096. For each ν the diameter of narrow sector (ν sufficiently large) is 1, λ=j²~ν², so the source sufficient lower bound has exp[−Θ(ν²)] while optimal scale has exp[−Θ(ν)] at α=1/2. The two need not agree; this is stronger asymptotic information on actual optimal scale and demonstrates there cannot be a fixed dimension-only positive κ.

For higher dimension d≥3 take open convex Ω_ν×(0,1)^(d−2). Its first positive normalized Dirichlet eigenfunction is u_ν(x)∏sin(π y_i), by separation, positivity, and normalized maximum. Restricting to affine slice y_i=1/2 yields planar u exactly; convexity of power-log on whole product implies convexity on slice, so optimal scale (if any) no larger than planar threshold, tends to zero. In fact if each factor scale exists it is inherited by the product by block Hessian and additivity of criterion; not needed for obstruction. No extra smooth-domain or uniform geometry claim. The mathematical result concerns a model Dirichlet eigenfunction and gives no experimental or device assertion.
