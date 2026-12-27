# Positive baseline breaks equal-antipodal-cap symmetry for weighted Steklov minimization in every ball dimension

Internally audited companion. Depends for exhaustive optimizer shape only on parent structural note [the structural classification](../README.md); strict comparison of a single cap versus two equal antipodal caps is independent of that structural theorem. Source Kao–Mohammadi, Extremal Eigenvalues of Weighted Steklov Problems, arXiv:2509.22398v2 https://arxiv.org/html/2509.22398v2 and Applied Mathematics & Optimization 93 (2026), article83 DOI10.1007/s00245-026-10438-8, exact positive lower/upper density bounds and mass constraint, §4 minimizer structure. Their paper does not itself claim a universal two-equal-cap optimizer; the following is a new strict symmetry-breaking result in the source model, not disproof of an asserted source theorem. Jihua Sun arXiv:2612.11040v2 https://arxiv.org/html/2612.11040v2 already proves equal antipodal arcs optimal for planar ZERO baseline; our result identifies an incompatible positive-background regime, not a contradiction to Sun. Prior Denis S. Grebenkov (sole author), Steklov–Neumann Spectral Problem: Asymptotic Analysis and Applications to Diffusion-Controlled Reactions, DOI10.1137/24M1689697, https://epubs.siam.org/doi/full/10.1137/24M1689697, explicitly develops small-patch Green-kernel integral asymptotics for mixed zero-background Steklov–Neumann modified Helmholtz, including disk arc and spherical cap (abstract labels formal asymptotic with numerical support). The Grebenkov–Ward multiple-patch small-target work DOI10.1017/S0956792525100284 also derives patch interaction/local spectral asymptotics in mixed settings. Credit these for the small-patch Green-kernel viewpoint. Here rigorous operator-norm asymptotic, positive baseline, small total excess mass but divergent capacity-scale contrast, uniform over cap splits and ensuing optimizer symmetry breaking are distinct. Parent current direct Diderot Steklov/exact source IDs no match; repository searches source ID and author earlier no match; current ordinary searches weighted Steklov density positive background small cap symmetry breaking retrieved source and Grebenkov–Ward but no matching result. No guarantee of external priority.

## 1. Statements

Let B⊂R^{n+1} be unit ball, n≥1 its boundary dimension, S^n its boundary with ordinary surface measure sigma and area omega. Set lower bound 1, upper bound 1+b, b>0, and mass gamma=omega+b A, where 0<A<omega is the allowed high-density surface area. This is the exact admissible class of Kao–Mohammadi. For any a∈[0,A], let E_{A,a} be union of antipodally centered spherical caps of surface measures a and A−a, empty cap allowed. For small A they are separated. Let rho_{A,a}=1+b1_{E_{A,a}} and lambda(A,a) the first positive weighted Steklov eigenvalue.
Define
- n=1: h_n(A)=A log(1/A), c_n=1/pi, for A sufficiently small;
- n>=2: h_n(A)=A^{1/n}. Let kappa_n be volume of unit Euclidean n-ball, let T_n act on L² of the Euclidean unit n-ball by kernel |x−y|^{1−n}, and set c_n=2||T_n||/[omega(n−1) kappa_n^{1/n}]>0.
Suppose A→0 with b=b(A)>0 such that b A→0 and b h_n(A)→∞. Then uniformly over 0≤a≤A,
 [lambda(A,a)]^{-1}/[b c_n h_n(A)] = max(a/A,1−a/A)^{1/n}+o(1).      (1)
Here for n=1 power 1 gives the correct ratio. In particular one cap strictly improves two equal antipodal caps for all sufficiently small A along any such regime; their reciprocal eigenvalue ratio tends 2^{1/n}, so the eigenvalue for a single cap is smaller by factor tending 2^{-1/n}. Such simultaneous hypotheses are feasible in all dimensions: n=1 take b=A^{-1}/sqrt(log(1/A)); n>=2 take b=A^{-eta}, 1/n<eta<1.
With the parent theorem classifying every global optimizer as at most two antipodal caps, (1) implies for the unrestricted density minimizer lambda_opt,
 lambda_opt^{-1}~b c_n h_n(A),
and every sequence of global minimizing densities has max(a,A−a)/A→1. Indeed single cap is admissible and achieves leading constant1; any split bounded away from endpoint has strictly smaller constant. No assertion that the smaller cap is exactly absent for every sufficiently small A; asymptotic mass concentration only. No conclusion for fixed contrast as A→0, or alpha=0. By scaling all density values, the same comparison applies at any fixed strictly positive lower bound.

## 2. Variational comparison: positive background makes weighted-mean correction negligible

Let Lambda be unit ball DtN on boundary, eigenvalues ell on spherical harmonics of degree ell. Restrict traces u to unweighted mean zero H^{1/2}, with E(u)=<u,Lambda u> (harmonic Dirichlet energy) and J=Lambda^{-1} on mean-zero L² extended by zero on constants. Then ||u||²≤E(u) and for rho=1+b1_E, weighted variance (subtract weighted mean) equals
 V_rho(u)=||u||²+b int_E |u|² − (b²/gamma)|int_E u|².
First weighted positive Steklov reciprocal equals sup_{u≠0, mean zero} V_rho(u)/E(u), by standard min-max quotient after adding the optimizing constant. Cauchy–Schwarz bounds squared integral by A int_E |u|², giving
 b (omega/gamma) int_E |u|² ≤ V_rho(u) ≤ E(u)+b int_E |u|².          (2)
Let C(E)=||1_E J 1_E|| as operator on L²(E) (extend by zero). This is the exact supremum int_E|u|²/E(u) over mean-zero u. Indeed write u=J^{1/2}v with v in mean-zero L², E(u)=||v||², and use norm equality ||1_E J^{1/2}||²=||1_E J1_E||, the operator acts trivially on constants before restriction. All bounded, positive, compact. Thus
 b (omega/gamma) C(E)≤lambda_1(rho)^{-1}≤1+b C(E).                   (3)
The factor omega/gamma→1 by b A→0. Additive 1 negligible at scale b h_n(A)→∞. This reduction is uniform over every E of measure A. The background supplies enough mass that the weighted-mean constraint asymptotically does not force local ± balance on the high patch, unlike insulating background. No claim about literal zero background.

## 3. Local inverse DtN kernel and single cap asymptotic

The integral kernel on S^n of J is
 J(x,y)=int_0^1 (P_r(x,y)−1/omega) dr/r,
 P_r=(1−r²)/(omega|rx−y|^{n+1}).
This follows on spherical harmonics because P_r has eigenvalues r^ell, and subtraction deletes constants, then extends on L² as in parent. It is rotation invariant, continuous off diagonal; for r≤1/2 subtracted integrand uniformly bounded by Taylor at r=0. Denote delta=|x−y|. For n>=2,
 J(x,y)= [2/(omega(n−1))] delta^{1−n}(1+o(1)) as delta→0,
 |J(x,y)|≤C(1+delta^{1−n}).                                      (4)
Here o(1) depends only on delta, hence uniform over directions. Verify with r in [1/2,1], t=1−r, denominator (t²+(1−t)delta²)^{(n+1)/2}. Substitute t=delta v in the unsubtracted Poisson integral, multiply by delta^{n−1}; integrand becomes
 [v(2−delta v)]/[(1−delta v) omega (v²+1−delta v)^{(n+1)/2}]
for v≤1/(2delta). Dominated by C v(1+v²)^{−(n+1)/2}, integrable exactly when n>1. DCT limit 2/omega times int_0^∞ v(1+v²)^{−(n+1)/2}dv=2/[omega(n−1)]. Subtraction contribution and small-r part vanish after multiplication. The same domination gives bound (4).
For n=1 use direct Fourier series (S^1 parametrized by angle): J= (1/pi) Σ_{ell≥1} cos(ell(θ−φ))/ell =−(1/pi)log(2|sin((θ−φ)/2)|)=−(1/pi)log delta. Fourier identity follows by integrating geometric power series at radial r<1 and taking Abel limit; it recovers the same Poisson inverse kernel off diagonal. Log singularity integrable.

Let C_a be spherical cap area a and geodesic radius R_a. For n>=2, R_a~(a/kappa_n)^{1/n}. Exponential-coordinate map x=exp_e(R_a z), z in Euclidean unit ball, has pulled-back area density R_a^n j_a(z)dz with j_a→1 uniformly, and chord distance/R_a→|z−w| uniformly in relative ratio (away from identical points, indeed smooth coordinate metric and map expansion give 1+O(R_a²) on compact local chart). The L² unitary coordinate pullback inserts sqrt of Jacobian at both ends, so rescaled operator (1/R_a)1_C J1_C has kernel
 R_a^{n−1} sqrt(j_a(z)j_a(w)) J(exp_e(R_a z),exp_e(R_a w)).
By (4) this tends pointwise off diagonal to 2/[omega(n−1)] |z−w|^{1−n}, uniformly on |z−w|≥epsilon, and is bounded in absolute value by C|z−w|^{1−n}. Operator-norm convergence follows from Schur bound: near |z−w|<epsilon both kernels integrate in either variable uniformly O(epsilon); away uniform error→0. Thus C(C_a)~c_n a^{1/n}. The limiting integral operator T_n bounded by Schur and nonzero positive norm (test constant yields positive quadratic form). No exact evaluation of this spectral constant needed for comparison.
For n=1 cap is interval of angular length a (center arbitrary); parametrize θ=a z with z in [−1/2,1/2]. Pulled-back kernel a J(az,aw) equals
 (a/pi) log(1/a) + (a/pi) log(1/|z−w|) + O(a³)
uniform remainder off diagonal, using 2 sin(a|z−w|/2)/(a|z−w|)=1+O(a²). Log-ratio kernel integrable uniformly by Schur, so divide by a log(1/a) and obtain operator-norm convergence to rank-one kernel 1/pi on unit length interval. Hence C(C_a)~(a/pi)log(1/a).
Combining, for all n, C(C_a)=c_n h_n(a)(1+o(1)) as a→0, set C(C_0)=h_n(0)=0.

## 4. Two cap interactions and uniform split limit

For E=C_a ∪ C_{A−a} with antipodal centers and A small, cap diameters tend to zero uniformly a∈[0,A]. Cross distances bounded below by a fixed positive constant; J bounded there by continuity. Off-diagonal cross operator norm from L²(C_a) to L²(C_{A−a}) bounded by Hilbert–Schmidt C sqrt(a(A−a))≤C A, and vice versa. Thus
 |C(E)−max(C(C_a),C(C_{A−a}))|≤C A=o(h_n(A)),                    (5)
because n>=2 h_n(A)=A^{1/n} or n=1 h_n(A)=A log(1/A). The reverse lower bound also follows by restricting a test to one cap, but absolute norm inequality suffices. Single-cap asymptotic is uniform for every size a∈(0,A] in the relative sense: its relative error tends zero as a→0, so supremum over that punctured interval tends zero by definition of limit. Since h_n increasing for a sufficiently small, dividing (5) by c_n h_n(A) obtains max(h_n(a),h_n(A−a))/h_n(A)+o(1) uniformly. For n>=2 this is exactly max(a/A,1−a/A)^{1/n}. For n=1, for t=a/A∈[0,1],
 h_1(tA)/h_1(A)=t+[t log(1/t)]/log(1/A),
uniform correction bounded 1/[e log(1/A)], defining t log(1/t)=0 at 0. Thus same formula with power1, uniformly. Finally (3) proves (1) in all n. This comparison is mathematically exact in the stated joint asymptotic, with strict inequality for each sufficiently small parameter along the admissible path. All parts prior-aware, no hardware claim, no generalized fixed density or zero-background claim.


Independent cold mathematical audits passed on the three regimes, including the uniform split and limiting constants; publication priority and external review remain provisional.
