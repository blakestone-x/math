# Exact Lebesgue-point profiles and leading cost for polynomially regularized self-transport

This is a companion to the exact rough convex-data theorem (freeze.md 16654 B SHA3391346237d2009d65630e4f19fe6b4e278ed50f8663c858ae36821bda43e89b). We use its pointwise potential, support, gradient and uniform Hessian/Lipschitz bounds. Let K⊂R^d be compact convex with nonempty interior, μ=w dx with a≤w≤b a.e. on K, μ(K)=1; 1<p≤2, m=1/(p−1); ε>0 and r=ε^{m/(d+2m)}. The optimal symmetric f_ε and kernel k_ε=ε^{-m}(f_ε(x)+f_ε(y)−|x−y|²/2)_+^m satisfy the exact row normalization. Define
    J_{d,m}=∫_{|u|<1}(1−|u|²)^m du
           =π^{d/2} Γ(m+1)/Γ(m+1+d/2),
    A(w)= [1/(w 2^{m+d} J_{d,m})]^{1/(m+d/2)}.
The formula for J follows from polar coordinates, sphere area d κ_d and beta integral. It is chosen so that
    w ∫_{R^d}(2A(w)−|v|²/2)_+^m dv=1.

**Theorem.** For every interior Lebesgue point x₀ of w of value w₀∈[a,b], as ε↓0, the functions
    F_ε(z)=r^{-2} f_ε(x₀+r z)
converge in C¹_loc(R^d) to constant A(w₀) (their domains are expanding scaled copies of K). In particular f_ε(x₀)/r²→A(w₀), ∇f_ε(x₀)/r→0. Define S_{ε,x}={y∈K:k_ε(x,y)>0}. For every η>0, for all small ε,
    B(0,2√A(w₀)−η) ⊂ (S_{ε,x₀}−x₀)/r ⊂ B(0,2√A(w₀)+η)
(where a nonpositive inner radius means empty set). Thus the scaled sections converge in Hausdorff distance (closures) to the ball of radius 2√A(w₀). Uniformly for v∈R^d, after zero extension outside the scaled K,
    r^d k_ε(x₀,x₀+rv) → (2A(w₀)−|v|²/2)_+^m .
The conditional scaled displacement laws converge in total variation, with limiting density
    w₀(2A(w₀)−|v|²/2)_+^m.
All assertions apply at every such Lebesgue point independently of the pointwise version of w elsewhere, with the usual choice of its approximate value at x₀.

Write Opt_ε for the primal minimum with cost |x−y|²/2 and penalty (ε/p)∫ k^p. Its exact leading coefficient is
    lim_{ε↓0} Opt_ε/r² = (2(d+2m)/(d+2m+2)) ∫_K A(w(x)) dμ(x).      (1)
The transport cost and regularizer individually divided by r² converge respectively to
    [2d/(d+2m+2)] ∫ A(w)dμ,      [4m/(d+2m+2)] ∫ A(w)dμ.            (2)
The affine positive definite unequal-marginal model reduces identically to this theorem after subtracting its ordinary optimal cost and transforming by A_matrix^{1/2} (see final section for exact expression).

## 1. Compact blow-up

By the companion theorem for small ε, c≤F_ε≤C and |∇_z F_ε|=|∇ f_ε|/r≤C on K_ε=(K−x₀)/r; moreover Lip(∇_z F_ε)≤C because ∇f_ε is uniformly Lipschitz on K. For every fixed compact ball, it is contained in int K_ε eventually since x₀ is interior. Thus every sequence ε↓0 has a subsequence with F_ε→F in C¹_loc, by Arzelà–Ascoli and diagonalization. The limit is globally bounded positive and Lipschitz (even C^{1,1}).

For fixed z on a bounded set and ε small, the exact rescaled row normalization is
    ∫_{K_ε} [F_ε(z)+F_ε(v)−|z−v|²/2]_+^m
                   w(x₀+rv) dv =1.                       (3)
Indeed ε^m=r^{d+2m}; change y=x₀+rv. Its integrand is identically zero for |z−v|>2√C since both F_ε≤C. On a fixed compact region containing all those v, w(x₀+r·)→w₀ in L¹ by the Lebesgue point property: ∫_{B(0,R)} |w(x₀+rv)−w₀|dv=r^{-d}∫_{B(x₀,rR)} |w−w₀|→0. Local uniform F convergence gives uniform convergence of the positive gap powers on that compact, and boundedness gives passage to the integral. This holds for each z, hence the limit satisfies on all R^d
    w₀ ∫_{R^d} [F(z)+F(v)−|z−v|²/2]_+^m dv =1.           (4)

## 2. A full-space Liouville argument

Let M=sup F, m₀=inf F, with 0<c≤m₀≤M≤C. Suppose M>m₀. Define Q(t)=w₀∫(t−|u|²/2)_+^m du, continuous strictly increasing for t>0. Pick z_j with F(z_j)→m₀. By F≤M and (4),
    1≤Q(F(z_j)+M), hence 1≤Q(m₀+M).
Pick x_j with F(x_j)→M. By F≥m₀,
    1≥Q(F(x_j)+m₀).
We show the latter has a uniform positive excess: since F is globally Lipschitz, there is a radius δ>0 independent of j such that for large j, F(x_j+u)≥m₀+(M−m₀)/2 for |u|≤δ. Choose δ also so δ²/2≤m₀/2. Then on this ball, baseline F(x_j)+m₀−|u|²/2 lies in a compact positive interval [m₀,C'] (F≥m₀), while the true gap exceeds it by at least (M−m₀)/2. Strict increase and continuity of t↦t^m give a positive uniform difference between the powers on this compact interval. Thus (4) implies
    1≥Q(F(x_j)+m₀)+κ
for a κ>0 fixed independent of large j (volume of δ ball times w₀ and power difference). Let j→∞ to get 1≥Q(M+m₀)+κ, contradiction. Therefore F constant, and (4) forces F=A(w₀). Every sequence has a C¹_loc subsequence with this unique limit, proving full convergence. This argument needs no differentiability for the limiting density, nor any uniqueness statement for half-space/corner profiles.

## 3. Section shape and conditional law

Take z=0. For v in a fixed ball containing the uniformly bounded possible support, the scaled density equals [F_ε(0)+F_ε(v)−|v|²/2]_+^m. It converges uniformly there to (2A−|v|²/2)_+^m by local uniform F convergence. Both densities vanish outside a common fixed ball (enlarge if needed); that ball is within K_ε eventually. This proves the claimed uniform zero-extended density convergence. The gap converges uniformly to a strictly positive function within |v|≤2√A−η and strictly negative in the bounded annulus |v|≥2√A+η, proving exact two-sided section inclusions (not merely an L¹ consequence). Scaled conditional law of V=(y−x₀)/r has density w(x₀+r v) times the scaled kernel. Uniform kernel convergence and w→w₀ in L¹ on the fixed support ball imply total variation convergence, and the limiting mass is one by definition A.

## 4. Exact leading cost

At every ε define K_ε(x,v)=r^d k_ε(x,x+rv), zero outside points x+rv∈K. By companion theorem, 0≤K_ε≤C and K_ε(x,v)=0 for |v|>C uniformly over x∈K. Then by substitution the scaled primal transport cost equals
    r^{-2}∫ |x−y|²/2 k_ε d(μ⊗μ)
      =∫_K ∫ (|v|²/2) K_ε(x,v) w(x+rv) dv dμ(x).
Extend w by zero outside K. For μ-a.e. x the interior Lebesgue-point result gives convergence of its inner integral to w(x)∫(|v|²/2)(2A(w(x))−|v|²/2)_+^m dv by the same L¹ argument. Uniform boundedness and fixed support give dominated convergence over x. Similarly, using ε r^{-d(p−1)}/r²=1,
    r^{-2}(ε/p)∫ k_ε^p d(μ⊗μ)
      =(1/p)∫_K∫ K_ε(x,v)^p w(x+rv)dv dμ(x).
At Lebesgue points the inner integral tends to w(x)∫(2A−|v|²/2)_+^{mp} dv. Since mp=m+1, both limits explicitly evaluate as follows. Under the probability density w(x)(2A−|v|²/2)_+^m the variable |v|²/(4A) has Beta(d/2,m+1) law by polar coordinates. Thus its mean d/(d+2m+2). The cost term is 2A·d/(d+2m+2). The power penalty term is (1/p) expected (2A−|v|²/2), equal to (1/p) 2A·(2m+2)/(d+2m+2)=4mA/(d+2m+2). This proves (1)–(2).

## 5. Affine SPD corollary

For ν=T#μ, T(x)=B x+b with B SPD, substitute y=T(z). Cost differs from the transformed self-metric by separable x and z terms, and the ordinary Brenier optimum is precisely y=T(x), where self-metric cost vanishes. Consequently regularized minus ordinary optimal value equals the above Opt_ε for the pushforward common density w̃(u)=w(B^{-1/2}u)/sqrt(det B), u∈B^{1/2}K. Thus its limit divided by r² equals (2(d+2m)/(d+2m+2))∫ A(w(x)/sqrt(det B)) dμ(x). At every interior Lebesgue point x, affine transformation preserves the Lebesgue-point property and exact polynomial profile applies to displacement B^{-1/2}(y−T(x))/r, covariance Jacobian consistent with variable u'−u=B^{1/2}(z−x)=B^{-1/2}(y−T(x)). Consequently original scaled support converges to the ellipsoid B^{1/2}(2√A(w(x)/sqrt(det B))B^d), and transformed conditional displacement laws converge in TV to the same stated polynomial ball density. No claim of general nonlinear Brenier-map unequal data.

## 6. Attribution

González-Sanz–Nutz, Geometry and Convergence of Quadratically Regularized Optimal Transport II, arXiv:2610.02077 (Oct 2026), proves explicit interior ellipsoidal and boundary half-space profiles for smooth p=2 data and includes the graph of the Brenier map. Their Part I, 2609.20400, and Cheng–Koch–Xiao 2610.01928 give global sharp smooth results, credited. The novelty scope here is rough merely measurable bounded positive self/affine data, all p∈(1,2], exact profiles at all interior Lebesgue points (not smooth boundary profiles) and exact leading cost under that rough scope, from elementary full-space Liouville. No claim first smooth p=2 profile or first regularization cost rate. Need separate exact priority for the coefficient: classical quantization/cost asymptotic literature and related smooth expansion may give a matching coefficient under stronger assumptions; those must be credited where applicable. No moment/Hessian convergence beyond the C¹ potential and compact support density/TV convergence stated.
