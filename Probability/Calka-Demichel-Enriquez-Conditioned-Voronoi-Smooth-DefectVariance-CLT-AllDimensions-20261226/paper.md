# All-dimensional smooth conditioned Poisson–Voronoi defect volume: sharp variance and Gaussian limit by angular shell localization

Mathematical companion, December 26, 2026; two independent internal cold mathematical and source audits passed. Primary CDE arXiv1612.03029v1 §7.1 p43 and final Annales Henri Lebesgue4 (2021),711–757 DOI10.5802/ahl.86. Planar variance Theorem1.5 and its extension to the random covering nucleus explicitly stated at the start of §6 p747 are prior. Calka–Schreiber arXiv:math/0507463, DOI 10.1214/009117905000000134, gives an earlier disk-centered planar defect-area CLT with exact-inradius conditioning, which is distinct from general smooth-body conditioning. Both that disk CLT and the CDE planar variance are credited. General covariance localization and dependency graph methods are classical. This uses the exact mean manuscript 13935B SHAef65f5fdc1af1fe8bf0904fcc789158171047cf19f129eb27758d8d3a3e9bc02 and all-dimensional nucleus theorem 14232B SHA8a4907fee3e8bb0c1a3fba31cf3ce33686aa92b6e65c8cf03c5a6db90e7924cf. Related random-polytope prior includes Böröczky–Fodor–Hug and Besau–Ludwig–Werner weighted missing mass in polar bodies, and Calka–Yukich stabilization. Weighted polar missing mass with radial weight |w|^{-2d} yields flower defect via support powers, not directly the primal volume. No comprehensive priority certification. All theorems here concern primal defect volume only, for smooth strictly positively curved K. No external edits.

## 1. Statement

Let d≥2, K full-dimensional convex with C² boundary and positive principal curvatures. At s∈∂K let n_s be outward normal, R_s positive curvature-radii matrix on tangent space, det R_s=1/κ(s) for Gauss curvature κ, and h_x(u)=h_K(u)−x·u. Let C_{λ,x} be the Voronoi cell of fixed nucleus x∈int K with intensity-λ homogeneous PPP, conditioned to contain K. Put D_{λ,x}=|C_{λ,x}|−|K| and

    ε=λ^(-1/(d+1)), p=(d+1)/2,
    b_x(s)=2^d h_x(n_s)^(d−1), η_x(s)=b_x(s)/√det R_s.

Define, for t,t'≥0 and z,v∈R^(d−1),

    q_t(v)=(t−|v|²/2)_+,  I(t)=∫ q_t(v)dv,
    O(t,t',z)=∫ min(q_t(v),q_t'(v−z))dv,

    J_d=∫_(t,t'≥0,z∈R^(d−1))
             exp(−I(t)−I(t'))[exp(O(t,t',z))−1] dz dt dt',
    V(x)=J_d ∫_(∂K) √det R_s · η_x(s)^(-(d+3)/(d+1)) dS(s).     (1)

The universal J_d is finite strictly positive. Uniformly for x in any compact L⊂int K,

    Var D_{λ,x} ~ ε^(d+3) V(x),
    [D_{λ,x}−E D_{λ,x}]/[ε^((d+3)/2)√V(x)] ⇒ N(0,1).            (2)

Uniform weak convergence means convergence for every deterministic sequence x=x_λ∈L, equivalent to uniform bounded Lipschitz distance. Equivalently geometric weight in V is b_x(s)^(-(d+3)/(d+1)) κ(s)^(-(d+2)/(d+1)).

Now let S_λ be the event that a homogeneous intensity-λ PPP has a cell containing K, Z_λ the unique nucleus of that cell, and D_λ its defect volume under the conditional law. Let x_* be its unique nonlinear flower center. Then

    Var(D_λ|S_λ) ~ ε^(d+3) V(x_*),
    [D_λ−E(D_λ|S_λ)]/[ε^((d+3)/2)√V(x_*)] | S_λ ⇒ N(0,1).      (3)

Centering instead by exact fixed-anchor mean E D_{λ,x_*} gives the same limit. No assertion that only the leading mean asymptotic suffices for centering at this finer scale. In d2 the variance exponent 5/3 and geometric weight r_s^(4/3)h_x(n_s)^(-5/3) agree with CDE prior, with universal integral another representation of that constant. No new d2 variance claim for either fixed or random anchor. The final CDE §6 closing discussion also explicitly leaves the higher-dimensional extension of its variance method unclear.

## 2. Exact covariance and angular localization

For given x interior, conditional process has no other nuclei in K's doubled flower, and is PPP on its complement. For p_0=s+a n_s exterior define δ_p(u)=(p_0·u−h_K(u))_+. The additional void event for p_0 inclusion in C_{λ,x} is the radial shell E_p={x+ru:2 h_x(u)<r<2[h_x(u)+δ_p(u)]}. Boundary differences null by radial Fubini. Let Δ_p=|E_p|, W_(p,p')=|E_p∩E_p'|. Exact one-point probability e^(-λΔ_p), and because shells share radial base,

    W_(p,p')=(2^d/d)∫[(h_x(u)+min(δ_p(u),δ_p'(u)))^d−h_x(u)^d]dω
    Cov(1_{p∈C},1_{p'∈C})
       = exp(−λ(Δ_p+Δ_p'))[exp(λ W_(p,p'))−1].                 (4)

The covariance nonnegative, vanishes when direction sets {δ_p>0},{δ_p'>0} disjoint, and always bounded by exp(−λ max(Δ_p,Δ_p')) because union shell volume dominates either individually. By earlier mean manuscript, for a>0 sufficiently small the set δ_p>0 lies within angular distance C√a of n_s uniformly in s, and for x∈L and every a≥0, Δ_p≥c_L a^p. These give exact finite-λ angular localization of additional void indicators, not an assumption of independent cell support heights.

## 3. Local two-point tangent expansion

Write p_0=s+ε²t n_s. Use chart u(w)=sqrt(1−|w|²)n_s+w with w tangent to n_s. Let second normal n_s'=u(εz), s'=s(n_s') under inverse Gauss map, and p_0'=s'+ε²t' n_s'. For bounded t,t',z,v and ε→0, uniformly in s and x∈L,

    ε^(-2) δ_p(u(εv)) → q_(R,t,0)(v)=(t−v^T R_s v/2)_+,
    ε^(-2) δ_p'(u(εv)) → q_(R,t',z)(v)=(t'−(v−z)^T R_s(v−z)/2)_+.

First follows from earlier uniform expansion h_K(u(w))−s·u(w)=w^T R_s w/2+o(|w|²). For second put w'=ε z and g(w,w')=h_K(u(w))−s(u(w'))·u(w). It and its first w-derivative vanish at w=w' by support point identity. Its w-Hessian there is the curvature-radii form in chart coordinates; as w,w'→0 it tends uniformly over s to R_s by compactness and C² support. Taylor in w at w' therefore yields g(εv,εz)=ε²(v−z)^T R_s(v−z)/2+o(ε²), uniformly on bounded z,v. Also n_s'·u(εv)→1 uniformly; taking positive parts proves both. Their supports lie in bounded v-domains when t,t',z bounded by the exact cap localization. No need third boundary derivatives.

Write I_R(t)=∫q_(R,t,0)(v)dv and O_R(t,t',z)=∫min(q_(R,t,0)(v),q_(R,t',z)(v))dv. Surface measure in chart dw/sqrt(1−|w|²), and λ ε^(d+1)=1. Expanding h_x+δ polynomial, using uniformly positive h_x on L and h_x(u)→h_x(n_s), gives uniformly over compact t,t',z and s,x,

    λΔ_p→b_x(s)I_R(t), λΔ_p'→b_x(s)I_R(t'),
    λW_(p,p')→b_x(s)O_R(t,t',z).                               (5)

The tangent-space linear change for R later is only inside this deterministic local integral; no affine deformation of stochastic Voronoi model.

## 4. Variance integral

D_{λ,x} is the integral of inclusion indicators over p exterior. Its L² norm finite by Minkowski and one-point probability:

    ||D_{λ,x}||_2 ≤∫_(R^d\K) exp(−λΔ_p/2)dp <∞.

For x∈L use uniform normal-coordinate lower bound; for exterior x the coarse estimate below also works. Fubini yields Var as double integral of (4).

Use normal coordinates (s,a),(s',a'), each Jacobian Π_i(1+a k_i(s)) for principal curvatures. Fix a_0>0 small enough that if a,a'≤a_0 and angular caps overlap, the second normal lies in chart u(w), |w|≤1/4. For at least one a>a_0 or a'>a_0, covariance bounded by exp(−c_L λ max(a,a')^p); integral there with polynomial Jacobians is exponentially small (use max^p≥(a^p+a'^p)/2 and extract the positive threshold tail). On small-height region substitute a=ε²t and a'=ε²t'. Parametrize second s' via normal u(εz), giving

    dS(s') = det R_{s'} ε^(d−1) dz /sqrt(1−ε²|z|²).

Thus remove total factor ε^(d+3). Off the chart covariance identically zero there. For nonzero covariance angular overlap entails |z|≤C'(√t+√t'); the remaining scaled integrand extended by zero is bounded by

    C_L exp(−c_L max(t,t')^p) 1{|z|≤C'(√t+√t')},

integrable over t,t'≥0,z. Here all Jacobians bounded on a,a'≤a_0, chart |εz|≤1/4. By (5) and Jacobian convergence, dominated integration uniform by compact truncation gives

    ε^(-(d+3)) Var D_{λ,x}
      →∫_(∂K) det R_s ∫_(t,t'≥0,z)
         exp(−b(I_R(t)+I_R(t')))[exp(b O_R(t,t',z))−1]
         dz dt dt' dS(s),                                     (6)

where b=b_x(s),R=R_s. To simplify change v'=R^(1/2)v,z'=R^(1/2)z, so I_R,O_R gain factor (det R)^−1/2 and z measure same factor. Then prefactor det R outside leaves √det R; set η=b/√det R. Change t=η^(-2/(d+1))T,t'=η^(-2/(d+1))T', z'=η^(-1/(d+1))Z. Using matching integration scale in v', ηI(t)=I(T), ηO(t,t',z')=O(T,T',Z); resulting heights/z measure factor η^(-(d+3)/(d+1)). This is (1). Indeed I(t)=I(1)t^p, integrand J_d is bounded by exp(−max(I(t),I(t')))1{|z|≤√(2t)+√(2t')}; finite. Positive for t,t'>0 and z sufficiently near0, so strict positivity, and V continuous positive bounded away from zero on compact L. This proves variance law.

## 5. Truncation and dependency graph Gaussian proof

Let T_λ=(M log(1/ε))^(1/p) and a_max=ε²T_λ, with sufficiently large constant M. Let D^tr truncate exterior volume integral to a≤a_max. Minkowski, exact void probability and uniform global lower bound give

    ||D−D^tr||_2 ≤∫_(∂K)∫_(a>a_max) exp(−λΔ_p/2)
                       Π_i(1+a k_i) da dS
                  ≤ C_L ε²∫_(t>T_λ) exp(−c_L t^p)(1+t)^(d−1)dt
                  = o(ε^((d+3)/2)),

uniformly on L for large enough M, since tail exponentially small in T_λ^p. No high-probability assumption on maximal excess height of the entire cell needed. Similarly any fixed L^q tail bound by choosing M larger depending q; L² suffices for weak CLT.

Choose deterministic maximal ε-separated net on sphere and measurable Voronoi partition into cells nearest their net point (assign ties deterministically). Each cell lies within angular ε-ball about center, spherical area O(ε^(d−1)); number N≤C ε^(-(d−1)) by disjoint ε/2 balls and sphere compactness. Inverse Gauss map carries cells to surface patches of area O(ε^(d−1)) because det R bounded. Decompose D^tr into integrals X_i over each patch and a≤a_max. Each bounded between zero and B_λ=C ε^(d−1)a_max=C ε^(d+1)T_λ from normal Jacobian. Each depends only on Poisson restrictions to the union of shells for points in its patch, contained in angular sector within C ε√T_λ of the net center, by exact cap bound (increase C to include cell radius). For any two groups of indices with disjoint corresponding sectors, the random integrals independent by Poisson disjoint-set restrictions. Hence a dependency graph joining centers within 2C ε√T_λ is valid; maximal degree D≤C(1+√T_λ)^(d−1) via packing. These claims use the process of nuclei conditioned on K-covering, which is still PPP on complement, not unconditioned or falsely independent cell geometry. Sector boundaries null. Integrals measurable by the indicator void representation.

Let σ²=Var D^tr, then σ²/(ε^(d+3)V(x))→1 uniformly from (2)'s proven variance and L² truncation. For fixed integer r, joint cumulants of bounded centered summands satisfy |κ(X_i1,...,X_ir)|≤C_r B_λ^r by partition formula, and vanish if index set splits into independent groups by generating function factorization; repeats allowed and treated adjacent to themselves. Ordered r-tuples inducing connected dependency graph number at most C_r N(D+1)^(r−1): enumerate spanning-tree growth on r labeled positions, first index arbitrary and each subsequent among predecessor's neighbors or same index. Thus for normalized centered sum W^tr,

    |κ_r(W^tr)|≤C_r N(D+1)^(r−1) B_λ^r/σ^r
               ≤C_(r,L) ε^((d−1)(r/2−1)) polylog(1/ε)→0

for every r≥3. First two cumulants zero and one. Moment-cumulant relation gives all fixed-order moments converging to standard normal moments; tightness by variance1 and Gaussian moment determinacy yields weak convergence. Uniform estimates give convergence for every deterministic x=x_λ∈L. By L² truncation and variance equivalence, same weak limit for full defect with exact mean and denominator in (2). No appeal to an unverified general stabilization theorem. All higher normalized full moments not needed/claimed here.

## 6. Random nucleus, variance and centering

Preceding nucleus theorem gives conditional Z_λ exact density proportional to e^(-λΨ_K(x)), unique minimizer x_*∈int K, global quadratic convexity, Laplace normalizer, E|Z_λ−x_*|²=O(1/λ), and exponentially small polynomial-weighted mass outside any fixed neighborhood of x_*. Given x, D_λ has exactly fixed-anchor law by Mecke and PPP void independence. Take a small closed ball L around x_* contained in int K.

For arbitrary x∈R^d, the L² bound used above also gives

    ||D_{λ,x}||_2 ≤∫_(R^d\K) exp(−λΔ_p(x)/2)dp
                 ≤ C_K(1+|x|)^d, λ≥1.

Indeed Ψ_K(x)≤C_K(1+|x|)^d from polar formula, and Δ_p(x)≥κ_d|p−x|^d−Ψ_K(x), so outside radius A_K(1+|x|) about x it dominates c|p−x|^d; inside bound integrand by one. Thus conditional moment contributions from x∉L negligible relative to any inverse power of λ. Uniform fixed-anchor variance and continuity imply

    E[Var(D_λ|Z_λ,S_λ)|S_λ] ~ ε^(d+3)V(x_*).                    (7)

Need random mean fluctuation separately, since uniform leading mean expansion alone insufficient at variance scale. Put m_λ(x)=E D_{λ,x}. On convex L h_x≥ρ>0, δ_p independent of x. In polar Δ formula derivative bound ||∇_x Δ_p(x)||≤C_L Δ_p(x) follows because

    (h+δ)^d−h^d=∫_0^δ d(h+r)^(d−1)dr

and its h-derivative's integrand is ≤(d−1)/ρ times original. Derivative in x multiplies unit direction. Hence |∇_x exp(−λΔ_p)|≤C λΔ_p e^(-λΔ_p)≤C' e^(-λΔ_p/2). Integrating along line segment in L and over p by FTC and uniform normal-coordinate lower bound, whose integral exponent λ/2 is O(ε²), gives

    |m_λ(x)−m_λ(y)|≤ C_L ε²|x−y|  (x,y∈L).

Therefore E[(m_λ(Z_λ)−m_λ(x_*))²|S_λ]≤C ε⁴/λ+exponentially small=O(ε^(d+5))=o(ε^(d+3)); exterior terms controlled by coarse mean estimate and anchor tail moments. Total variance plus (7) proves variance in (3). Uniform conditional CLT means bounded Lipschitz expectations of centered/scaled fixed-anchor defect approach Gaussian uniformly on L; mixing over actual anchor distribution (mass on L→1) retains that limit. V(Z_λ)→V(x_*) by continuity, and centering differences due to anchor negligible in L² as proved, so Slutsky gives the stated random-nucleus CLT centered either by global conditional mean or exact fixed-anchor mean.

All smoothness, conditioning and prior scope as in the mean manuscript. No arbitrary polytopes, facets, support defect, or novelty settled.