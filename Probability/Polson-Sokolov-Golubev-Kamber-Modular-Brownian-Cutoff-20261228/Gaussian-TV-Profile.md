# Exact Gaussian cutoff profile for Brownian motion on all principal modular congruence covers

Two independent internal mathematical audits passed; external review and historical priority remain provisional. No reliance on Selberg's eigenvalue conjecture.

## Source and precise scope

Polson–Sokolov, On Langlands Conjectures: Probabilistic Methods (2026), Open Problem 27.4, page 514, source label op:mscutoff, https://vsokolov.org/books/langlands/results.html. It asks specifically Brownian motion starting at a fixed point on X(N)=Γ(N)\H, area order N³, whether total variation cutoff is order log N and how the growing number of cusps affects its profile. Direct source cites Kim–Sarnak lower eigenvalue 975/4096. We answer the fixed-point profile, including all composite levels, not the worst starting point in the unbounded cusps.

Mandatory prior: Golubev–Kamber, Cutoff on Hyperbolic Surfaces, arXiv:1712.10149 https://arxiv.org/pdf/1712.10149 (Geometriae Dedicata 2019). Theorem 1.2(2) proves Brownian cutoff in a sqrt(log area) window assuming Ramanujan surfaces; Proposition 4.8 and §6 already use universal hyperbolic radial escape and radial mixture; Theorem 1.3 proves distance concentration at (1+ε) log area for principal congruence covers unconditionally. §7 opening explicitly says extension to Theorem1.2 analogous, while discusses only distance. Theorem8.1 proof p21 PDF displayed Eq8.4 shows sphere-smoothed L2 mixing norm squared o(1/area) at r=(1+ε)log area via density; thus the coarse ratio cutoff for fixed-point Brownian is already a routine prior-derived consequence, not first solution. Their Remark8.4 (PDF pp19–20) asks sharper loglog-area distance upper window and reports density hypotheses just short. Our proof gives unconditional exact Gaussian profile, with deterministic sphere/distance mixing gap O(sqrt(log area)/loglog area) by elementary averaged quadratic divisor count instead of multiplicity density. It does NOT give the earlier stronger loglog-area distance conjecture. Classical Sarnak–Xue counting mechanism credited, e.g. their 1991 density theorem and Golubev–Kamber, On Sarnak’s Density Conjecture and Its Applications, Forum Math Sigma 2023, https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-sarnaks-density-conjecture-and-its-applications/2DCA77BD67E639D81D2935055B8EFC94 (standard T^ε route). This manuscript's improvement uses average divisor bounds over diagonal entry instead of worst-case divisor bound, enough for Gaussian window. Standard spherical spectral calculus credited to Selberg/Harish-Chandra and GK Proposition7.2, §7. No new general Riemannian heat law. Current literature search includes higher-dimensional compact hyperbolic cutoff, arXiv2502.06325, and 2026 ICM automorphic density surveys; no exact noncompact all-level Gaussian profile identified, external priority provisional.

Direct live WRS search 13,749 papers/13,943 versions: exact 1712.10149 zero; broad "congruence covers" 30 unrelated results. GitHub current main code search mscutoff and 1712.10149 zero, modular Brownian cutoff / Polson Sokolov cutoff / congruence covers Gaussian cutoff returned unrelated items including prior Polson–Sokolov Kent sampler, no duplicate folder. Indexed Diderot/Luminary/WRS direct-domain searches not matching; direct live Diderot/Luminary source alias check still recommended before release.

## Theorem

For integer q≥3 let Γ_q be image in PSL2(R) of matrices in SL2(Z) congruent to I modulo q, X_q=Γ_q\H with curvature −1, R_q=log V_q, V_q=area(X_q). Fix x∈H and start at its image x_q. Let P_t^q=e^{−tΔ_q}, with Δ_q nonnegative hyperbolic Laplacian; Brownian generator −Δ_q (not half). Let π_q denote normalized hyperbolic area. Then for every c∈R,
 
 ||P^q_{R_q+c sqrt(R_q)} δ_{x_q}−π_q||_{TV} → Φ(−c/√2),

where TV is sup over measurable events (half L1 for densities) and Φ standard normal CDF. Consequently the η-TV mixing time from x_q satisfies t_mix(η)=R_q+√(2R_q)Φ^{-1}(1−η)+o(√R_q) for any 0<η<1, by monotonicity and strict profile. Here V_q=(π/6)q³∏_{p|q}(1−p^{−2}) and R_q=3log q+O(1). For standard Brownian generator −Δ_q/2 replace time by 2(R_q+c√R_q). Cusps do not alter this leading Gaussian profile for fixed projected start despite their growing number.

Moreover for any fixed sufficiently small δ>0 and f_q uniform area density on the embedded radius-δ ball at x_q, there is absolute C>0 sufficiently large such that if h_q=C√R_q/log R_q, then

 sup_{r≥R_q+h_q} sqrt(V_q)||A_r f_q−1/V_q||_2 →0,

where A_r is normalized radius-r spherical averaging (universal-cover radial walk, not intrinsic quotient sphere measure). It follows for U_q uniform on X_q, d(x_q,U_q)−R_q=o_P(√R_q); more precisely P(d>R_q+h_q+δ)→0, P(d<R_q−h)≤Ce^{−h} for any h≥0 with R_q−h nonnegative.

Proof below. No worst-case unbounded-cusp, loglog distance window, nonprincipal or all arithmetic lattice claims.

## 1. Uniform arithmetic orbital count at critical scale

We establish, for all q≥3, any fixed C_0≥1 and 1≤T≤C_0 q³,

 #{γ∈SL2(Z):γ≡I mod q, ||γ||_F≤T}
 ≤ C E_q(1+T/q+T²/q³),                 (1)
 E_q=exp(C_1 √log q/loglog(q+3)),

for constants depending at most on C_0. We use integer matrix entries 1+qA, qB, qC, 1+qD (here C entry is integer, not bound constant). The determinant condition implies A+D=qk for integer k and

 BC=AD+k=−A²+qkA+k=F_k(A).

All entries variables bounded by U=C(1+T/q), and actual |k|≤C(1+T)/q² from |A+D|≤2(T+1)/q. Number of possible k at most C(1+T/q²). For each k and allowed A we count pairs B,C.

For k=0, F_0=−A². Nonzero A: number of ordered integer factor pairs at most 2τ(A²); τ(A²)≤d_3(|A|) since 2e+1≤(e+1)(e+2)/2 on every prime power, and sum_{m≤U}d_3(m)≤U(1+log U)² by counting abc≤U. A=0 has O(U) pairs because BC=0. Thus total O(U log²(2U)).

For k≠0, |qk|≤C U since actual k bounded by A+D. On entire interval |A|≤U we have |F_k(A)|≤C U². Its discriminant Δ_k=(qk)²+4k=k(q²k+4) is a nonzero integer (q≥3, k integer nonzero) and |Δ_k|≤q^{C_2} for T≤C_0q³, after absorbing fixed factors. There are at most two A making F=0, with O(U) factor pairs for each. For other A, τ(|F|)≤2∑_{d≤C U}1_{F≡0 mod d} by divisor pairing. Extend the resulting sum over all A harmlessly. Let ρ_k(d) count roots F_k mod d. Since d≤C U, interval |A|≤U has ≤C U/d points per residue. Hence number of solutions for k is ≤C U[1+∑_{d≤C U}ρ_k(d)/d].

Uniform root count:
 ρ_k(d)≤C τ(d) sqrt(gcd(d,|Δ_k|)).               (2)
For an odd prime p^a, by completing the square (invert 2), roots correspond to x²≡Δ mod p^a. If v_p(Δ)≥a, number p^{floor(a/2)}; if v<a, roots require v even and after extracting p^{v/2}, a unit square has at most 2 roots with p^{v/2} lifts each (otherwise zero). For p=2, completing gives (2A−qk)²≡Δ mod 2^{a+2}. Map each A residue mod 2^a to its least representative, then distinct 2A−qk residues mod 2^{a+2}; each counts among square roots modulo 2^{a+2}. At exponent a+2 the same valuation extraction yields ≤4·2^{min(v,a+2)/2} (unit roots at most four), ≤8 sqrt(gcd(2^a,|Δ|)). Chinese remainders combine, 2^{ω(d)}≤τ(d); constant at two only. This proves (2).

Bound sqrt(gcd(d,Δ))≤∑_{m|d,m|Δ}√m, and use τ(mr)≤τ(m)τ(r). Then
 ∑_{d≤CU}ρ_k(d)/d
 ≤ C∑_{m|Δ}τ(m)/√m ∑_{r≤CU/m}τ(r)/r
 ≤ C log²(2U)∏_{p|Δ}(1−p^{−1/2})^{−2}.             (3)
Here sum τ(r)/r≤(1+log(CU))² by divisor convolution, and Euler factors may be extended to all exponents for an upper bound.

This Euler product is subexp at the required sharper scale uniformly over |Δ|≤q^{C_2}. Put L=log(2+|Δ|). Its log ≤C∑_{p|Δ}p^{-1/2}. Primes p≤max(3,L) contribute O(1+√L/log(2+L)) by classical elementary Chebyshev π(y)≪y/log y and partial summation. Primes >max(3,L) number at most log|Δ|/log(max(3,L)) and each contributes ≤1/√max(3,L), same bound. Thus product ≤exp(O(1+√log q/loglog(q+3))); factor log²(2U) likewise absorbed since U≤C q². Per k count ≤C E_q U. Multiply by number of k to get C E_q(1+T/q)(1+T/q²)≤C E_q(1+T/q+T²/q³), proving (1). All constants independent of q and k. This is upper bound, no asymptotic lattice counting assertion.

PSL2 representative unique for q≥3: the kernel of reduction to PSL convention comprises ±I residues; pick I residue, −matrix is not also I. Γ_q torsionfree, since trace=2+q²k cannot yield elliptic integer trace −1,0,1; −I not included. Index in PSL2(Z) is q³∏(1−p^{−2})/2 by reduction onto SL2(Z/qZ); elementary surjectivity follows from CRT and elementary generators over each local residue ring (unit pivot), and count |SL2(Z/p^a)|=p^{3a}(1−p^{−2}), base count then kernel p³ per lift. Base area π/3. Hence R_q as claimed.

For z,w in a fixed compact subset K⊂H, difference between d(z,γw) and d(i,γ i) is at most sup_K[d(z,i)+d(w,i)] by isometry and triangle. Standard upper half-plane formula cosh d(i,γ i)=||γ||²_F/2. Consequently, for 0≤r≤2R_q+O_K(1),

 #{γ∈Γ_q:d(z,γw)≤r}
 ≤ C_K E_q(1+e^{r/2}/q+e^r/q³).                   (4)

This holds uniformly for z,w∈K; possible elliptic stabilizer of point x in base orbifold irrelevant as nontrivial Γ_q elliptic elements absent. Fixed sufficiently small embedded ball around x_q exists uniformly: Γ_q is subgroup PSL2(Z), orbit of fixed point discrete and nontrivial stabilizing elements excluded for q≥3. For fixed K of starting lifts same uniform argument follows proper discontinuity plus exclusion of elliptics, but theorem only needs fixed x.

## 2. A pointwise critical-scale ball averaging estimate

Use universal ball operator B_R on H lifted/projected to X_q. It averages over radius-R ball about lift of each point with multiplicity (normalized hyperbolic area V_H(R)=2π(cosh R−1)~πe^R). It is self-adjoint Markov on area L², as is universal normalized spherical averaging A_r; both commute with Laplacian and scalar spectral calculus as in GK. B_R² lifted kernel is
 K_R(z,w)=V_H(R)^{−2} area(B_R(z)∩B_R(w)).
It is zero if d=d(z,w)>2R and otherwise ≤C exp(−R−d/2) for R≥1. Indeed hyperbolic midpoint m identity
 cosh d(m,u)=[cosh d(z,u)+cosh d(w,u)]/[2 cosh(d/2)]
 gives intersection inside the ball of radius R−d/2+O(1) centered at m (use cosh R≤e^R, cosh(d/2)≥e^{d/2}/2, arcosh x≤log(2x)); its area at most C exp(R−d/2). Quotient kernel of B_R² is sum over γ of K_R(z,γ w), by unfolding one integration over X_q; finite sum due compact balls. For z,w in fixed δ ball about starting lift and R=R_q, (4) gives
 ∑_{d(z,γw)≤2R} e^{−d(z,γw)/2}
 ≤ C E_q [1+R/q+ e^R/q³] ≤ C E_q.
For proof sum shells j≤2R+1: count within j+1 times e^{−j/2}, geometric first/third summands and constant second each shell. Thus for uniform density f_q supported in embedded fixed δ ball with integral1 and bounded L² norm,
 ||B_R f_q||₂²=⟨f_q,B_R² f_q⟩≤ C_{x,δ} E_q e^{−R}= C E_q/V_q.           (5)
In fact C depends on compact lifts, not on δ if they stay in K; fixed δ chosen. Importantly no integration across all cusp heights, only around fixed lift. No normality or counting eigenvalues needed at this step.

## 3. Sphere mixing within a sub-Gaussian radial gap

For λ a Laplacian spectral value write λ=s(1−s), s∈(0,1/2) complementary for 0<λ<1/4 and s=1/2+iρ tempered for λ≥1/4, including continuous spectrum. The constant eigenvalue λ=0 is separate, eigenspace one-dimensional (connected finite area). Selberg 3/16 uniform gap alone ensures complementary s≥s_*=1/4; stronger Kim–Sarnak gives 25/64. Use standard spherical multiplier
 φ_s(r)=(2π)^−1∫_0^{2π}(cosh r+sinh r cos θ)^−s dθ.
As scalar function of λ it is the solution of radial eigen-ODE with initial value1 and zero derivative, applies on quotient including continuous spectrum (GK §2/§7). For real s∈[s_*,1/2], φ_s(r)≥e^{−sr} since denominator≤e^r. Also |φ_s(r)|≤C(r+1)e^{−sr} uniformly on that interval. To see, for r≥1 and u=dist(θ,π)≤π,
 cosh r+sinh r cos θ=e^{−r}+sinh r(1−cos u)≥c e^r(e^{−2r}+u²).
The integral of (e^{−2r}+u²)^−s ≤C(r+1) uniformly s≤1/2 (split u<e^{−r}, e^{−r}≤u≤1, 1≤u≤π), constants for r≤1 trivial. For tempered s use modulus pointwise≤denominator^−1/2, same bound C(r+1)e^{−r/2}. Ball multiplier β_R(s) is the normalized radial mixture of φ_s(u) over 0≤u≤R with nonnegative weights, hence β_R(s)≥e^{−sR} for complementary.

Let μ_q be spectral measure of f_q. From (5),
 ∫_{0<λ<1/4} e^{−2s(λ) R} μ_q(dλ) ≤∫ |β_R|²dμ_q=||B_R f_q||²₂≤ C E_q/V_q.
Use f_q−1/V_q, which deletes precisely constant eigenvalue. For r≥R, the real and tempered multiplier bounds now yield
 V_q ||A_r f_q−1/V_q||₂²
 ≤ C(r+1)² [ E_q e^{−2s_*(r−R)} + e^{−(r−R)}||f_q||₂² ].            (6)
No positivity claim for β_R on tempered spectrum; squared spectral integral used. The first integral bound is pointwise in starting density, avoiding trace density/multiplicity. Since E_q=exp(O(√R/log R)) and log R=o(√R/log R), choose h_q=C √R/log R with large absolute C and polynomial r² negligible relative exponent; sup_{r≥R+h_q} RHS tends0. Fixed compact start constants do not affect this C. By Cauchy–Schwarz, TV(A_r f_q,π_q)≤(√V_q/2)||A_r f_q−1/V_q||₂→0 uniformly.

Additionally support of A_r f_q lies within quotient distance r+δ of x_q (universal distance r projects to distance≤r); set r=R+h_q to get upper distance tail. Lower tail from quotient ball area at most universal ball ≤Ce^{R−h} and stationarity. This proves stated geometric consequence, but not GK stronger loglog window.

## 4. Exact radial CLT and heat TV profile

On H with generator hyperbolic Laplacian of negative spectrum (heat generator −Δ), Brownian radial distance D_t away from its initial point has SDE dD=√2 dW+coth(D)dt for t>0 (polar expression Δ_heat=∂_r²+coth r ∂_r on radial functions). From any strictly positive time t0, D_{t0}>0 almost surely and no later hitting zero (dimension2 Bessel-type polarity; e.g. radial scale derivative 1/sinh r with scale→−∞ as r↓0). Thus integrated equation
 D_t=D_{t0}+√2(W_t−W_{t0})+t−t0+ ∫_{t0}^t(coth D_s−1)ds.
Last integral is nonnegative, so Brownian SLLN gives D_s≥s/2 eventually a.s. Then coth D_s−1≤C e^{−s}, so integral over all future finite; on compact interval away from zero finite by continuous sample path. Consequently D_t=t+√2 W_t+O(1) a.s. relative to Brownian extended from t0, and (D_t−t)/√(2t)⇒N(0,1). This is standard radial escape prior GK Proposition4.8; here exact profile from CLT, not new CLT.

For all t, P_t on X_q is mixture of A_r with law D_t, by isotropy of universal heat and projection. Set t_q=R+c√R (positive eventually). Smoothed start f_q:
 ||P_{t_q} f_q−π_q||_TV
 ≤ P(D_{t_q}<R+h_q)+sup_{r≥R+h_q}||A_r f_q−π_q||_TV
 →limsup ≤Φ(−c/√2).
As h_q=o(√R), radial CLT gives exact value in probability term. To transfer to point start use heat contraction and smooth universal heat kernel at time 1:
 ||P^q_{t_q}δ_{x_q}−P^q_{t_q} f_q||_TV
 ≤||P^q_1δ_{x_q}−P^q_1 f_q||_TV
 ≤sup_{d_H(x,y)≤δ}||P^H_1δ_x−P^H_1δ_y||_TV=ω(δ)→0.
Second inequality holds by projection pushforward from H (f_q is uniform over embedded δ-ball), convexity TV. Continuity of universal heat kernel translations in L1 follows by pointwise continuity plus equal mass (Scheffé); uniform in this shrinking compact ball. Thus first q→∞ then δ↓0 yields point-start limsup.

For liminf choose quotient ball B_q centered x_q radius R−√(h_q), which is nonnegative eventually. Stationary mass ≤Ce^{−√h_q}→0. Brownian position projected from H with quotient distance≤D_{t_q}, so P^q_{t_q}(x_q,B_q)≥P(D_{t_q}≤R−√h_q)→Φ(−c/√2) by CLT and √h_q=o(√R). Difference from π_q(B_q) lower bounds TV. This proves exact profile for all c, and mixing-time expansion follows sandwiching times on each side of the unique strictly monotone limit level. Changing generator time factor as stated.

## 5. Limitations and novelty guard

This is fixed universal lift/fixed thick projected starting point. All q incl composite; cusp count does not modify first two time scales. There is no uniform worst-point mixing on noncompact surfaces: arbitrarily deep cusp starts can retain mass arbitrarily long, not the source question. No claim of exact intrinsic distance fluctuation profile narrower than proved upper gap, or resolution of GK loglog window, or other arithmetic lattices. Coarse cutoff prior-derived from GK; their Ramanujan conditional sqrt-window theorem, spherical calculus, Sarnak–Xue counting and universal radial CLT all explicitly credited. Distinct candidate exact unconditional normal profile and sharper pointwise orbit/divisor bound sufficient for it, priority remains conditional on independent specialist verification. No public edits.

Direct WRS, Diderot, source and specialist-index searches found no matching exact Gaussian profile. [Independent mathematical audit 1](Audit-Gaussian-Energy.md) · [Independent mathematical audit 2](Audit-Gaussian-Hypercube.md).