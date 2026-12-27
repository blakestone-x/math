# Universal Busemann radial-tail coercivity and exact Wasserstein topology on separating classes

Candidate companion for independent review, December 28, 2026. Source Bonet–Drumetz–Courty [arXiv:2403.06560v1](https://arxiv.org/html/2403.06560v1) §5.1 around lines 587–594 considers the connection with Wasserstein topology and gives only D<=W_p. The prior frozen proof `Proof.md` establishes Busemann separation for all stated symmetric, harmonic and Euclidean product classes and geodesic separation/weak topology for rank-one symmetric spaces. Here we prove a purely geometric topology criterion for Busemann slicing on *every* Cartan–Hadamard manifold. No unrestricted separation claim. Classical convexity, transport tail characterization and separation implications are credited, not novelty claims for them. This is a short same-program corollary, not a separate named resolution.

## Statement

Let M be finite-dimensional complete simply connected with nonpositive sectional curvature, d>=1, o a basepoint. For unit tangent directions v integrated against uniform probability λ, write H_v(x)=lim_{t→∞}(d(x,exp_o(tv))−t), and let D_{H,p} be source's sliced distance for p>=1. Put r(x)=d(o,x). Then

(i) For every x,
    c_{d,p} r(x)^p <= integral |H_v(x)|^p dλ(v) <= r(x)^p,
where c_{d,p}= (1/2) Γ(d/2)Γ((p+1)/2)/(sqrt(pi)Γ((d+p)/2)) >0. For every R>0 and all x with r(x)>2R,
    integral |H_v(x)|^p 1_{|H_v(x)|>R} dλ(v)
      >= b_d 2^-p r(x)^p,
where b_d=λ{v: <v,u><−1/2}>0 for any fixed unit u (dimension one uses its two-point sphere). 

(ii) For μ_n,μ∈P_p(M), if D_{H,p}(μ_n,μ)->0 then the μ_n radial p-moments are uniformly integrable and the sequence is weakly tight. Every weak subsequential limit μ* belongs to P_p and has all Busemann projections agreeing with μ. Consequently on any M for which Busemann projection family separates finite probabilities, D_{H,p} metrizes precisely the usual W_p convergence. In particular this is true on the symmetric/harmonic finite-product classes of the parent theorem. On arbitrary CH, the criterion is valid without asserting separation.

(iii) In contrast, D_{H,p} does not merely metrize weak convergence on P_p without moment control: for probabilities (1−epsilon_n)δ_o+epsilon_n δ_{x_n} with epsilon_n->0 and epsilon_n r(x_n)^p bounded below, weak convergence to δ_o holds but D_{H,p} does not tend to zero. The G-geodesic sliced distance of the rank-one parent instead metrizes weak convergence for real dimension >=2.

## Proof

Each function H_v is convex along geodesics, 1-Lipschitz, H_v(o)=0, and its gradient at o is -v (standard first-variation characterization of the Busemann function by its asymptotic ray; here smooth Hadamard geometry suffices). Along unit ray exp_o(r u), convexity implies the supporting inequality
    H_v(exp_o(r u)) >= -r <v,u>.
For completeness the directional derivative at o can also be obtained from distance approximants h_T(x)=d(x,γ_v(T))−T: their gradient at o is −v, and each approximant is convex on a geodesic, so already h_T(exp_o(r u))>=−r<v,u>; taking T→∞ proves the supporting inequality without relying on Busemann differentiability. The upper bound |H_v(x)|<=r is triangle inequality. On the hemisphere <v,u><0 the supporting lower bound is positive, and its p-th power integrated over v is r^p times integral negative-half |<v,u>|^p, giving the claimed gamma constant by elementary spherical beta integral (for d=1 the same gamma formula is 1/2). On the cap <v,u><−1/2 the Busemann value exceeds r/2; if r>2R this also exceeds R. This gives (i).

For one-dimensional probabilities α,β and any p>=1, any coupling (s,t) obeys
    |s|^p 1_{|s|>R}
       <= 2^p |s−t|^p + 2^p |t|^p 1_{|t|>R/2}.
Indeed when |s|>R but |t|<=R/2, |s|<=2|s−t|; otherwise use triangle inequality and (a+b)^p<=2^(p−1)(a^p+b^p). Integrating under an optimal coupling (or infimizing) proves the tail inequality for W_p(α,β).

Apply to α=(H_v)_# μ_n, β=(H_v)_# μ and integrate over v. The second term is at most 2^p integral r^p 1_{r>R/2} dμ, because |H_v|<=r. The first integrates to 2^p D_{H,p}(μ_n,μ)^p. By (i) the left side dominates b_d 2^-p integral r^p 1_{r>2R} dμ_n. Hence the explicit uniform estimate
    integral r^p 1_{r>2R} dμ_n
       <= (2^{2p}/b_d)[D_{H,p}(μ_n,μ)^p + integral r^p 1_{r>R/2} dμ].
If D->0, lim_{R→∞} limsup_{n→∞} left side is zero; finitely many early n also have vanishing tails, so uniform integrability. Hopf–Rinow makes closed bounded sets compact, giving weak tightness. Every weak limit μ* is in P_p by lower semicontinuity. Along a convergent subsequence choose further subsequence with projected W_p distances to μ tending to zero for λ-a.e. v, possible by integrated convergence. Since H_v continuous, weak convergence of μ_n gives weak convergence of its one-dimensional pushforwards to those of μ*. Thus pushforwards of μ* and μ agree a.e.; directional continuity established in the parent extends to all directions (or use any a.e. separation property). If H separates probabilities then μ*=μ. Therefore every weak cluster point is μ, and radial p-uniform integrability plus weak convergence is precisely the standard W_p convergence criterion on a proper Polish metric space. Conversely W_p convergence implies D_{H,p}->0 by source's 1-Lipschitz projection bound. This proves (ii).

Finally for the escaping vanishing mass example, D^p from δ_o is exactly epsilon_n integral |H_v(x_n)|^p dλ; use (i). The lower bound persists while weak convergence follows merely because epsilon_n->0, giving (iii). The theorem supplies exact topology conditional solely on separation, not a new proof of separation on arbitrary CH.

## Additional primary cross-check for Cayley case of parent

The exceptional geodesic formula in parent §5 has an independent direct source beyond Le Donne: John R. Parker's [Hyperbolic Spaces Notes](https://maths.dur.ac.uk/users/j.r.parker/img/HSjyvaskyla.pdf), §9.3 pp87–88, gives H1=diag(1,1,−1), standard projective lifts, Jordan real-trace form, distance cosh²(d/2)=<Z,W>/[tr Z tr W], and identifies isometry group F4(−20). Direct Ursula Hamenstädt [rank-one geometry article](https://www.math.uni-bonn.de/people/ursula/complexhyp1114.pdf), §2.2, explicitly states Spin(9) isotropy transitive on S15 and unique totally geodesic Cayley hyperbolic 8-subspace through a tangent direction. The parent computation uses the first coordinate radial direction and trace of products of two matrices only; no invalid arbitrary octonionic inner-product rearrangement. These independent primary formula checks strengthen the exceptional claim for external cold review.
