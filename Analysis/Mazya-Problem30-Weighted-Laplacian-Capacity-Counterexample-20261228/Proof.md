# Maz’ya Problem 30, first part: smooth vanishing density counterexamples in every dimension n≥3

Independently internally audited mathematical result; no claim on the second part (general sharp sufficient condition) or first external priority.

## Source and priority gate

Vladimir Maz’ya, *Seventy Five (Thousand) Unsolved Problems in Analysis and Partial Differential Equations*, Integral Equations and Operator Theory 90:25 (2018), DOI 10.1007/s00020-018-2460-8. Author-hosted preprint https://users.mai.liu.se/vlama82/pdf/Problems2018l_0312.pdf, §5.9 p.17 (published Problem 30). It recalls Eidus's necessary condition of infinite total density in n≥3, sharpened to infinite integral outside every closed finite harmonic-capacity set (5.9); it asks first for a counterexample to sufficiency, then for a sharp sufficient condition. D. Eidus, *The perturbed Laplace operator in a weighted L²-space*, JFA 100 (1991), 400–410, DOI 10.1016/0022-1236(91)90117-N, direct abstract https://www.sciencedirect.com/science/article/pii/002212369190117N, studies the same minimal operator, deficiency indices and Friedrichs extension; it and the underlying necessary condition are credited explicitly. The full historical Eidus article has not been retrieved in this gate. Conventional exact-source searches and specialized indexed searches (LeftToSolve, WRS, AI Proof Watch, Hexagon, certXiv, TrueTuring, Aixiv, MathDB) for Maz’ya Problem 30 / weighted Laplacian self-adjointness / condition (5.9) surfaced the source and generic adjacent weighted-Laplacian literature, but no specific prior first-part counterexample. Live blakestone-x/math code-search “Mazya weighted Laplacian self-adjointness” returned no match. Neither search proves novelty. Note neighboring Problem 1 fractional perimeter already has direct all-dimensional arXiv:2612.22544 and 2612.14454v2, not pursued.

**Literal source bibliography credit:** Maz’ya's reference [14] is D. Eidus, *The Cauchy problem for the non-linear filtration equation in an inhomogeneous medium*, J. Differential Equations 84 (1990), 309–318, https://www.sciencedirect.com/science/article/pii/002203969090081Y; reference [71] is Maz’ya, *Sobolev Spaces*, Springer 2011, §17.1. The adjacent Eidus 1991 JFA weighted-operator study cited above is relevant prior but is not source [14]. Full historical Eidus text was not available to the audit, so priority remains provisional.

## Theorem

For every integer n≥3 there exists a strictly positive smooth bounded function ρ on R^n with ρ and every derivative tending to zero at infinity, such that

(i) for every closed set F of finite Newtonian capacity, ∫_{R^n\F} ρ dx=∞;

(ii) A_0=−ρ^−1 Δ on C_c^∞(R^n)⊂L²(ρ dx) is densely defined, nonnegative and symmetric but not essentially self-adjoint. In fact there is a nonzero real smooth odd (in x₁) function u∈L²(ρ dx) with A_0^*u=−u.

Thus the source's necessary condition does not suffice, even for smooth densities tending to zero with all derivatives, not merely for locally integrable densities. Use the standard equivalent harmonic/Newtonian capacity normalization; constants immaterial. This is the first requested counterexample only. No empirical physical assertion or general characterization claimed.

## Construction of ρ

Write x=(s,z)∈R×R^{n−1}. Choose nonnegative compactly supported smooth functions η on (−1,1), even, and ψ on the unit ball of R^{n−1}, each integral 1. Let ε_j=2^−j, R_j=2^{j²}, c_j=2^{2j²+10}e₁ in the transverse space, for j≥1. Define
  μ_j(s,z)= [ε_j R_j^{n−1}]^−1 η(s/ε_j) ψ((z−c_j)/R_j).
Each is a smooth probability density supported in a pancake S_j={|s|≤ε_j, |z−c_j|≤R_j}, compact and disjoint, and even in s. The supports are locally finite, and for i<j their mutual distance exceeds 2^j: already c_j−c_{j−1} exceeds c_j/2 and R_j+R_{j−1}≤2R_j≪c_j/2. The amplitude ε_j^−1 R_j^{−(n−1)}=2^{j−(n−1)j²}. Any derivative of fixed order k has sup at most C_k 2^{(k+1)j−(n−1)j²} (tangential differentiations improve this bound). Consequently
  ρ_0(x)=e^{−|x|²}+Σ_{j≥1}μ_j(x)
is smooth, everywhere positive, even in s, bounded and tends to zero together with each derivative. Also
  ∫ |s|ρ_0 dx<∞,  ∫ s²ρ_0 dx<∞
since the corresponding pancake contributions are at most ε_j and ε_j². Set ρ=δρ_0 with fixed small δ>0 specified later. The infinite mass itself is not sufficient for (i); prove the full capacitary assertion.

## Newtonian energy argument

Let K(x,y)=|x−y|^{2−n} (the usual Newtonian normalization differs by a fixed positive factor). For a finite positive measure ν write I(ν)=∬K(x,y)dν(x)dν(y). Since |(s,z)−(s',z')|≥|z−z'|, the probability ν_j with density μ_j has
  I(ν_j) ≤ ∬ |z−z'|^{2−n} R_j^{−2(n−1)}ψ((z−c_j)/R_j) ψ((z'−c_j)/R_j) dz dz'
        = C_ψ R_j^{2−n}≤C_ψ.
The constant integral is finite: singularity exponent n−2 is strictly less than transverse dimension n−1. If i<j, I(ν_i,ν_j)≤2^{−j(n−2)} by the separation.

Suppose F is closed and ∫_{F^c}ρ<∞. Then Σ_j ν_j(F^c)<∞, so ν_j(F)≥1/2 for every sufficiently large j. For any large integer N, choose N such j and define ν=Σ ν_j|F, a finite positive measure supported on the compact set F∩(∪ S_j). It has mass ≥N/2. By positivity, I(ν)≤C_ψ N+2Σ_{j≥1}(j−1)2^{−j(n−2)}≤C_n,ψ N. The standard Newtonian energy characterization of capacity for compact K (equivalently the Dirichlet-energy definition via the fundamental solution and Cauchy–Schwarz) gives cap(K)≥c_n ν(K)²/I(ν)≥cN. By monotonicity cap(F)≥cN for all N, contradiction. Compactness here uses closed F and finitely many compact supports, so no regularity assumption on F beyond source. This proves (i) for every δ>0.

## A nonzero weighted square-integrable negative adjoint eigenfunction

For each R>2 solve the classical smooth ball Dirichlet problem
  (−Δ+ρ)u_R=0 on B_R,  u_R=s on ∂B_R.
Existence and uniqueness follow directly by the coercive energy variational problem after subtracting s, and smooth elliptic regularity up to the sphere. Because ρ is even in s and boundary data odd, uniqueness implies u_R is odd. On the upper half ball H_R={s>0}∩B_R, its flat boundary is zero and other boundary s≥0. The weak or classical maximum principle for −Δ+ρ therefore gives u_R≥0. Since (−Δ+ρ)s=ρs≥0 there, the same comparison gives u_R≤s on H_R. For R'>R, u_{R'}≤s on the spherical part of H_R and zero on its flat part, so comparison gives u_{R'}≤u_R. The full-ball construction avoids boundary regularity issues at the equator and ensures smoothness across the plane from the outset.

To see that the monotone limit is nonzero, fix x*=(1,0) in upper half-space and define
  C_* = c_n∫_{s>0} |x*−y|^{2−n} ρ_0(y) y₁ dy.
It is finite: on |x*−y|≤1 the smooth function ρ_0(y)y₁ is bounded and the fundamental singularity locally integrable in n dimensions; beyond radius1 kernel ≤1 and the first s moment above is finite. With c_n=1/((n−2)|S^{n−1}|) this is the free-space Green kernel for −Δ. Choose any δ>0 such that δ C_*<1/2.

On H_R the nonnegative v_R=s−u_R has zero boundary and satisfies −Δv_R=ρu_R≤ρs. The positive Newtonian potential of f_R(y)=ρ(y)y₁ 1_{H_R}(y) solves −ΔV_R=f_R distributionally, is continuous and nonnegative, and bounds v_R by comparison on H_R. (Alternatively use the Dirichlet Green kernel bounded above by the free-space one.) Hence
  u_R(x*) ≥ 1−δ C_*>1/2
uniformly in R. On each fixed compact K⊂R^n, |u_R|≤|s| uniformly (oddness) and solves the same smooth elliptic equation, so interior elliptic estimates give subsequential C^m(K) convergence for each finite m; pointwise monotonicity in upper half-space, reflection in lower half-space, and zero on plane identify all subsequences. Obtain a smooth entire real u with Δu=ρu, |u|≤|s|, u(x*)≥1/2. In particular ∫ρ|u|²≤∫ρs²<∞.

For smooth positive ρ on R^n, C_c^∞ is dense in L²(ρ dx) by truncation and local equivalence of weighted/unweighted L². A_0 maps it into L²(ρ dx) since 1/ρ bounded on any compact support. Integration by parts gives ⟨φ,A_0φ⟩_ρ=∫|∇φ|²≥0, symmetry. For φ∈C_c^∞,
  ⟨A_0φ,u⟩_ρ=∫(−Δφ)u dx=∫φ(−Δu) dx=−⟨φ,u⟩_ρ.
All integrals well defined by compact support or L²(ρ); thus u∈D(A_0^*) and A_0^*u=−u. If A_0 were essentially self-adjoint, its closure and adjoint would coincide and be nonnegative; this nonzero negative eigenvector is impossible. The operator with source opposite sign has the same self-adjointness conclusion.

Proof complete for first part of source Problem 30.

## Why capacity alone fails

The density can put diverging total mass along arbitrarily wide but very thin neighborhoods of a nodal hypersurface of an adjoint solution. Each separated pancake carries unit mass and is not cheaply removable in Newtonian capacity. Yet the odd adjoint state has |u|≤distance to that hyperplane, so its weighted square moment is finite. Smoothness and all-derivative vanishing at infinity are not enough to prevent this mechanism. The Friedrichs extension remains available; the failure is uniqueness of self-adjoint closure of the minimal operator, not nonexistence of any dynamics or any claim about a specific device.