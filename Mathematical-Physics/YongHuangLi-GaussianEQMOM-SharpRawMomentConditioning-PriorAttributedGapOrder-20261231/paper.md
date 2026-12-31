# Sharp raw-moment conditioning crossover for Gaussian EQMOM via ordered polynomial heat gaps

## Abstract

Yong (arXiv:2612.48420v1, §5.3) points out that Gaussian extended quadrature method of moments (EQMOM) loses uniform nondegeneracy as its kernel variance vanishes. We determine the sharp rate of the best positive transport symmetrizer in raw moment coordinates. For fixed separated quadrature nodes the divergence is quadratic or quartic in inverse kernel width according as an additional weighted center is separated from the nodes or coincides with one. A universal cubic profile and uniform crossover law give the precise near-coincidence regime. For bounded nodes allowed to coalesce, the optimal worst-case inverse-width exponent is 4N in the N-node closure. We use the characteristic polynomial heat representation already established by Huang–Li–Yong (2020), together with the consecutive-gap order principle already established more generally for Dyson gap dynamics by Tsai (2016, Lemma 3.7) and Mangoubi–Vishnoi (2023, Lemma 3). For self-containment we give a deterministic polynomial-heat specialization proving strictness and the indexed Hermite lower bounds, then apply it to the quantitative EQMOM conditioning problem. We make no claim of a new general gap comparison principle, heat representation, strict hyperbolicity, or uniform full relaxation estimate.

## 1. Statements and scope

Let d≥2 and let p,q be real monic degree-d polynomials with all roots real, counted with multiplicity. Define H_t = exp(−t ∂²/2); the exponential is a finite differential sum for any real t, and we evolve at t≥0. Write the ordered roots of H_t p as x_1(t)≤...≤x_d(t), and define gaps G_i^p(t)=x_{i+1}(t)−x_i(t), i=1,...,d−1. The probabilists' Hermite polynomial He_d(z)=H_1(z^d) has distinct real roots h_1<...<h_d.

**Lemma 1 (deterministic specialization of the known gap order).** If G_i^p(0)≥G_i^q(0) for every i, then for every t>0 all roots of both heat polynomials are simple and G_i^p(t)≥G_i^q(t) for all i. If at least one initial inequality is strict, every gap inequality at every positive time is strict. If the gap vectors are identical then the polynomials differ by a translation and the gap vectors remain identical. In particular

    G_i^p(t) ≥ √t (h_{i+1}−h_i),  i=1,...,d−1,

with equality at any positive time at any index if and only if p(z)=(z−a)^d for some real a. Each indexwise bound is attained by that polynomial. The full gap order is antecedent in Tsai (2016), Lemma 3.7 and Mangoubi–Vishnoi (2023), Lemma 3 (with their common stochastic forcing canceling); the deterministic argument below is included to give strictness, repeated-root entrance and Hermite equality details explicitly. The previously known ordinary mesh bound controls only the minimum gap.

For the applications fix N≥1, d=2N+1. Gaussian EQMOM uses the moments M_j of a positive mixture of N Gaussians of common standard deviation σ>0, positive weights w_i, and distinct real nodes u_i. Its flux is (M_1,...,M_{2N+1}), viewed locally as a function of (M_0,...,M_{2N}). A is the d×d flux derivative in these raw moment coordinates; it has companion form with superdiagonal ones and last row given by the closure gradient. We use the ordinary Euclidean matrix norm in these coordinates. A positive symmetrizer is a real symmetric matrix S>0 satisfying SA=A^T S. Let

    K(A)=inf { κ_2(S) : S>0, SA=A^T S }.

This is transport symmetrization, not a claim about uniform damping by the relaxation source. Condition numbers depend on coordinates; no assertion is made of invariance under singular or σ-dependent changes of coordinates.

The exact characteristic polynomial, already proved in Huang–Li–Yong (2020), §4.2, Eqs. (4.4)–(4.5), Lemma 4.5 and Remark 4.7, is

    C_σ(z)=H_{σ²} [ (z−c) Q(z)^2 ],
    Q(z)=∏_{i=1}^N (z−u_i),
    c=(∑_i w_i Q'(u_i)^2 u_i)/(∑_i w_i Q'(u_i)^2).             (1)

In particular c is a convex combination of the nodes. We explicitly use, not claim, this prior formula and the earlier strictly hyperbolic and structural-stability results.

**Theorem 2 (sharp worst-case raw-coordinate conditioning).** Write λ_1<...<λ_d for the EQMOM characteristic speeds. Then

    λ_{i+1}−λ_i ≥ σ (h_{i+1}−h_i).

For N>1 and distinct nodes each inequality is strict, but the bound is componentwise optimal as an infimum over positive weights and distinct nodes even with all nodes bounded by any fixed R>0. For N=1 all equalities hold exactly. For |u_i|≤R and 0<σ≤1,

    K(A) ≤ C(N,R) σ^(−4N).

This exponent cannot be reduced uniformly over distinct nodes and positive weights: there exist explicit bounded coalescing configurations with K(A)≥c(N,R) σ^(−4N) for all sufficiently small σ. At each finite σ>0 the system is strictly hyperbolic; the estimate describes precisely how badly a uniformly controlled raw-coordinate symmetrizer can fail in the worst case.

**Theorem 3 (fixed-node asymptotics and sharp crossover).** Fix distinct real u_1,...,u_N. For fixed positive weights let c be as in (1). If c differs from every node, then as σ→0 each u_i generates the pair

    λ=u_i±σ+O(σ²),

and c generates a single root c+O(σ²). Then K(A) is of exact order σ^(−2). If c equals u_j (necessarily an interior node when N>1), the cluster there instead has three roots

    λ=u_j+σ h_k^(3)+O(σ²),  h_k^(3)∈{−√3,0,√3},

the other nodes each generate double pairs, and K(A) is of exact order σ^(−4). The N=1 case always belongs to the triple case.

More generally allow weights to depend arbitrarily on σ, remaining strictly positive. For the fixed nodes put Δ=min_i |c−u_i|. There are positive finite constants depending only on the fixed nodes such that, uniformly for all weights and sufficiently small σ,

    K(A) ≍ [ σ(σ+Δ) ]^(−2).                                   (2)

Here X≍Y means their ratio is bounded above and below by positive constants. In the transition c=u_j+σ ξ, with ξ bounded, the three local characteristic speeds obey

    λ_k=u_j+σ z_k(ξ)+O(σ²),

uniformly on each bounded ξ range, where z_1(ξ)<z_2(ξ)<z_3(ξ) are the roots of

    z³−ξ z²−3z+ξ.                                             (3)

This polynomial has three distinct real roots for every real ξ. The transition identifies both the root-scale shape and the quantitative conditioning crossover. There is no fixed-node lower bound independent of σ, even though the original source has strict hyperbolicity for every σ>0.

## 2. Root dynamics and order preservation

For a monic degree-d polynomial with distinct real roots x_1<...<x_d at t=0, implicit differentiation of H_t p gives the root equations

    x_i' = (H_t p)''(x_i) / (2 (H_t p)'(x_i))
         = ∑_{j≠i} 1/(x_i−x_j).                                (4)

This standard deterministic repulsion system is the backward-heat zero dynamics. Conversely, solve (4) locally in the ordered chamber and form P_t(z)=∏_i(z−x_i(t)). The degree of ∂_t P_t+P_t''/2 is at most d−1 and it vanishes at all d distinct roots; hence that polynomial is identically zero. The solution is H_t p wherever the ordered solution exists.

Let g_i=x_{i+1}−x_i. For j<i write L_ji=x_i−x_j=∑_{k=j}^{i−1}g_k, and for j>i+1 write R_ij=x_j−x_{i+1}=∑_{k=i+1}^{j−1}g_k. Subtraction of (4) yields

    g_i' = F_i(g)
         = 2/g_i
           −g_i ∑_{j<i} 1/[L_ji(L_ji+g_i)]
           −g_i ∑_{j>i+1} 1/[R_ij(R_ij+g_i)].                  (5)

Each F_i is smooth on the positive orthant. For every k≠i, its partial derivative with respect to g_k is strictly positive: g_k occurs in at least one of the indicated distance sums on its side, and each negative reciprocal product increases strictly as that distance increases. Thus the gap system is cooperative and, for d>2, every off-diagonal entry of its Jacobian is strictly positive.

For completeness the solution of (4) with strictly ordered data exists globally. At any active minimum gap g_i=m>0, every left distance is at least (i−j)m and every right distance at least (j−i−1)m. Telescoping the corresponding reciprocal-product bounds in (5),

    F_i(g) ≥ [1/i+1/(d−i)]/m >0.

The minimum gap therefore cannot decrease (use the one-sided derivative of the minimum of finitely many smooth functions). Also

    d/dt ∑_i x_i = 0,
    d/dt ∑_i x_i² = d(d−1),

by pairing the summands in (4). Roots stay bounded on bounded time intervals and cannot collide, so the local solution extends globally.

For two positive initial gap vectors a≥b componentwise, their positive solutions a(t),b(t) remain ordered. Indeed z=a−b solves the exact linear equation z'=B(t)z, B(t)=∫_0^1 DF(b(t)+s(a(t)−b(t))) ds. Off-diagonal entries are strictly positive (when there is more than one component). On any compact time interval all entries are bounded. Add a sufficiently large scalar to the diagonal; the resulting nonnegative matrix field has an entrywise nonnegative fundamental solution by its time-ordered iterated-integral series. Removal of the scalar integrating factor proves preservation of the nonnegative orthant. If z at any starting time has one positive entry, every entry is positive at all later times: diagonal identity terms preserve the positive component and the first integral involving strictly positive off-diagonal entries transfers positivity to every other component. For d=2 the one-dimensional scalar linear equation preserves strict positivity directly.

Now admit repeated initial roots. Let h_1<...<h_d be the zeros of He_d, classical distinct real zeros by Gaussian orthogonality. For arbitrary ordered x_i(0), use perturbed roots x_i(0)+εh_i, strictly increasing. The initial gaps dominate ε(h_{i+1}−h_i), and the comparison solution from the polynomial with roots εh_i is exactly H_t H_{ε²}(z^d)=H_{t+ε²}(z^d). By scale invariance of the finite differential sum its gaps are √(t+ε²)(h_{i+1}−h_i). Thus

    g_i^{ε}(t) ≥ √(t+ε²)(h_{i+1}−h_i).

At every fixed t, coefficient convergence of the heat polynomials implies convergence of their ordered real roots (boundedness follows from the root second-moment identity, then all subsequential limits have the same monic polynomial). The limit is real-rooted and has positive gaps for t>0 by the displayed bound. In particular H_t p has distinct real roots for t>0 and its roots depend continuously on t down to zero. For comparison of two initially nonnegative gap vectors, add the same εh_i to both sets of initial roots; gap inequalities are preserved at zero and hence at positive times, and pass to the limit. If some inequality at zero is strict, continuity preserves that strict inequality for all sufficiently small positive start times. Starting at such a time, both vectors are strictly positive, and the strict comparison above applies. This proves every assertion of Lemma 1, including equality and translation cases. No assertion is made of monotonicity of each individual gap with time, only of the ordered comparison.

## 3. Application to EQMOM and universal conditioning bounds

Formula (1) is precisely the earlier Huang–Li–Yong characteristic factorization. It can also be checked quickly: the derivative of the closure with respect to moment variables is the last row of A. Multiplying against the weight and node derivative columns of the moment map says H_{−σ²} C_σ (the earlier paper's forward-heat operator D_{σ²} applied to C_σ) has double roots at all u_i. The remaining variance derivative says ∑_i w_i (H_{−σ²} C_σ)''(u_i)=0. The remaining linear factor is therefore z−c, with c as in (1). The underlying local invertibility at regular nodes is antecedent in that work. The comparison of §2 yields the first bound in Theorem 2. For N>1 the initial factor has at least two distinct roots, so strictness follows. For N=1 we have c=u_1 and the initial factor is exactly a cube.

We next establish a simple general companion-matrix conditioning estimate. Let B be the companion matrix with superdiagonal ones, bounded real distinct eigenvalues λ_i and monic characteristic polynomial C. Let V be its eigenvector matrix with columns v_i=(1,λ_i,...,λ_i^{d−1})^T. These columns satisfy B v_i=λ_i v_i. The i-th row ℓ_i^T of V^{-1} consists of the coefficients in increasing powers of the Lagrange polynomial

    L_i(z) = ∏_{j≠i}(z−λ_j) / C'(λ_i).

If |λ_i|≤B_0, there are constants depending only on d,B_0 such that

    1/|C'(λ_i)| ≤ ||ℓ_i||_2 ≤ C_0/|C'(λ_i)|,

because the leading numerator coefficient equals one and every other coefficient is bounded. Also ||V||_2≤C_1, ||v_i||_2≥1. The matrix S_0=V^{−T}V^{-1} is a positive symmetrizer, with κ_2(S_0)=κ_2(V)^2. Hence

    K(B) ≤ C_2 max_i |C'(λ_i)|^(−2).

Conversely, for any positive symmetrizer S, S^{1/2} B S^{-1/2} is real symmetric. Its rank-one orthogonal spectral projections have norm one, so each spectral projection v_i ℓ_i^T of B has norm at most √κ_2(S). But its norm is ||v_i||_2 ||ℓ_i||_2≥1/|C'(λ_i)|. Taking the infimum gives the two-sided estimate

    max_i |C'(λ_i)|^(−2) ≤ K(B) ≤ C_2 max_i |C'(λ_i)|^(−2).     (6)

In particular no choice of eigenvector scalings or different symmetrizer can evade this lower bound.

If |u_i|≤R, then |c|≤R and the initial d roots in (1) are bounded by R. The second-moment identity bounds all characteristic speeds by √[d R²+d(d−1)] for 0<σ≤1, including limiting repeated data by approximation. The sharp indexwise gaps imply any distinct root distance ≥σ δ_d, δ_d=min_i(h_{i+1}−h_i)>0. Hence |C_σ'(λ_i)|=∏_{j≠i}|λ_i−λ_j|≥(σ δ_d)^{d−1}. From (6), K(A)≤C(N,R)σ^{−2(d−1)}=C(N,R)σ^{−4N}.

Sharpness is explicit. For any fixed distinct a_1,...,a_N with bounded magnitudes, take u_i=σ² a_i and weights w_i=1. The barycenter in (1) is c=σ² c_a, where c_a uses the fixed a_i and weights one, by homogeneity of the squared derivative products. After the substitution z=σ y,

    σ^(−d) C_σ(σ y)=H_1[(y−σ c_a) ∏_i(y−σ a_i)^2]
                 → He_d(y)

coefficientwise. The ordered scaled eigenvalues tend to distinct h_i. Therefore every indexed gap divided by σ tends to its Hermite gap, and each |C_σ'(λ_i)|/σ^(d−1) tends to the nonzero |He_d'(h_i)|. Equation (6) proves a matching lower condition-number bound. Nodes stay within any prescribed R>0 for sufficiently small σ. For optimality of the gap bound as an infimum at a prescribed σ>0, the same argument with independent u_i=ε a_i and ε↓0 gives scaled Hermite roots. This establishes Theorem 2.

## 4. Fixed-node local polynomial limits

We record a direct local scaling fact. Let p(z)=(z−a)^m R(z) with R(a)≠0 and m≥1 fixed. Substitute z=a+σ y into H_{σ²} p. The differential sum commutes with this scaling in the form

    σ^(−m)(H_{σ²}p)(a+σ y)=H_1[y^m R(a+σ y)].

Because the polynomial degree is fixed, the right side converges coefficientwise to R(a) He_m(y), with coefficient error O(σ). Its simple roots give m local roots a+σ h_k^(m)+O(σ²): on a small fixed disk around each simple Hermite root, the implicit function theorem, or a uniform first-order polynomial perturbation bound, gives y=h_k^(m)+O(σ). These finite roots are real because the global roots are real. Repeating at all distinct initial centers exhausts the degree; no roots are omitted. For m=1, h_1^(1)=0, giving the shift O(σ²). For m=2, He_2=y²−1, and for m=3, He_3=y³−3y.

In (1) with fixed weights, the only possible root multiplicities are doubled node roots plus one simple extra center c, or a triple root when c is exactly one node. For N>1 all coefficients of the convex combination are positive, hence c is strictly between the extreme nodes. Consequently a coincidence can only occur at an interior node. Such coincidences are attainable when there is an interior node: choose target positive convex weights with mean that node, and then choose w_i proportional to those weights divided by Q'(u_i)^2. For N=1 coincidence is automatic.

At a cluster of multiplicity m, intra-cluster pairwise distances have order σ with nonzero Hermite constants and inter-cluster distances converge to nonzero constants. Thus the derivative magnitude at each eigenvalue in that cluster is of exact order σ^(m−1). Applying (6) with the largest cluster multiplicity proves the fixed-weight quadratic/quartic assertions of Theorem 3.

## 5. Moving extra center: cubic profile and uniform crossover

Let the fixed nodes be distinct. For N=1, Δ=0 always and the previous calculation proves (2)–(3) at ξ=0. Assume N>1. Nodes have fixed minimum separation s_*>0. Let c=c(σ) be any permitted barycenter. If its distance Δ from the nodes stays bounded below, the local argument of §4 applies uniformly to each double node and simple c. This gives uniform product bounds of order σ at double clusters and order one at c. It remains to analyze sequences Δ→0. Passing to a subsequence as necessary, fix the unique nearest node u=u_j, valid once Δ<s_*/3.

Write

    g(z)=(z−u)^2(z−c) R(z),
    R(z)=∏_{i≠j}(z−u_i)^2,  R(u)>0.

First suppose c=u+σ ξ with |ξ|≤K. Then

    σ^(−3) (H_{σ²}g)(u+σ y)
       = H_1[y²(y−ξ) R(u+σ y)]
       = R(u) [y³−ξ y²−3y+ξ] + O(σ)

coefficientwise, uniformly in bounded ξ. The cubic is H_1[y²(y−ξ)] and is strictly real-rooted for every ξ by Lemma 1. Its roots are continuous in ξ and separated by the positive indexwise He_3 gap lower bounds. On compact ξ intervals all three roots remain bounded; the simple-root perturbation bound is therefore uniform, giving (3) with O(σ²) errors in the original speeds. All other nodes remain separated from both u and c and generate double pairs with characteristic gaps of order σ. Hence the derivatives in the triple cluster are of order σ², while outside it they are of order σ. By (6) this is exactly K(A)≍σ^(−4) on bounded ξ intervals, compatible with (2).

Next suppose Δ→0 and Δ/σ→∞. At u use scaling z=u+σ y and normalize by σ²(u−c):

    (H_{σ²}g)(u+σ y)/[σ²(u−c)]
       = H_1[y² (1+σ y/(u−c)) R(u+σ y)]
       → R(u) He_2(y).

The two roots near u are u+σ(±1+o(1)); their separation is asymptotic to 2σ. To locate the remaining root from c, write c=u+e where e=±Δ. Use z=u+Δ y and divide by Δ³:

    (H_{σ²}g)(u+Δ y)/Δ³
       = H_{(σ/Δ)²}[ y²(y−e/Δ) R(u+Δ y) ]
       → R(u) y²(y−e/Δ)

along each fixed-sign subsequence. The simple root at e/Δ=±1 lifts to a root c+o(Δ). It is distinct from the two roots close to u. Thus each distance from this root to either member of the double pair is asymptotic to Δ. Every other node, staying a fixed distance from the three local roots, generates a double pair by §4 with gap of order σ. All roots have been accounted for. The derivatives in the near cluster have orders σΔ at the two double-pair roots and Δ² at the extra root. Since Δ≫σ, the smallest derivative has order σΔ (outside derivatives have order σ). Applying (6) gives order [σΔ]^(−2) here.

These regimes establish uniform comparison (2), not merely pointwise convergence. If either comparison bound failed along σ→0 and varying weights, there would be a sequence with ratios tending to zero or to infinity. By compactness of the barycenter interval, after a subsequence Δ either stays bounded below or tends to zero and the nearest node is fixed; in the latter case Δ/σ has a subsequence bounded or tending to infinity. Each of the three cases just proved forces the ratio to stay bounded above and below by positive constants on that subsequence, a contradiction. The fixed-node constants therefore exist uniformly in all weights. This completes Theorem 3.

## 6. Source and novelty scope

- Wen-An Yong, *Dissipativity criterion for moment closure systems of kinetic equations*, arXiv:2612.48420v1 (30 Dec 2026), https://arxiv.org/abs/2612.48420 , §5.3 explicitly cautions that the singular limit of Gaussian EQMOM as common kernel width vanishes lacks a uniform nondegeneracy statement.
- Qian Huang, Shuiqing Li, Wen-An Yong, *Stability analysis of quadrature-based moment methods for kinetic equations*, SIAM J. Appl. Math. 80 (2020), 206–231, DOI:10.1137/18M1231845, arXiv:1812.08320, https://arxiv.org/abs/1812.08320 . Theorem 4.4 proves strict hyperbolicity already; §4.2 Eqs. 4.4–4.5, Lemma 4.5 and Remark 4.7 already prove the exact heat factorization and zero-width polynomial limit used here. We do not claim these prior facts, the structural stability condition, or the earlier source-relaxation analysis.
- The heat evolution of polynomial roots and its first-order repulsion equation are classical (e.g. Terry Tao, *Heat flow and zeroes of polynomials*, 17 Oct 2017, https://terrytao.wordpress.com/2017/10/17/heat-flow-and-zeroes-of-polynomials/ , Eq. 3 and credit to Csordas–Smith–Varga). The ordinary mesh lower bound follows also from known translation-commuting real-root preserving convolution theory, e.g. Jonathan Leake's IPAM lecture, https://helper.ipam.ucla.edu/publications/qlaws1/qlaws1_14799.pdf , slide 33: mesh(p boxplus q)≥max(mesh(p),mesh(q)). Neither the basic gap order nor the ordinary mesh lower bound is claimed as new. In particular, Li-Cheng Tsai, *Infinite dimensional stochastic differential equations for Dyson’s model*, PTRF 166 (2016), 801–850, DOI:10.1007/s00440-015-0672-2, arXiv:1405.6692, Lemma 3.7 compares ordered finite gap processes driven by common forcing and ordered external terms, and Remark 3.8 notes that the forcing need not be Brownian or a martingale in the stipulated setting. Taking zero forcing and zero external terms gives the finite deterministic order comparison. Oren Mangoubi and Nisheeth K. Vishnoi, *Private covariance approximation and eigenvalue-gap bounds for complex Gaussian perturbations*, PMLR 195 (2023), 1–66, https://proceedings.mlr.press/v195/mangoubi23a/mangoubi23a.pdf , Lemma 3, §3.2.2 Eq. 16 and Appendix D give exactly indexed consecutive-gap comparison for synchronous Dyson Brownian motion via pressure of the remote eigenvalues. Their proof mechanism is a direct antecedent to the deterministic gap ODE (5). Our Lemma 1 is an independent specialization for polynomial heat and explicit equality details, not a first general comparison theorem.
- The original-moment-coordinate condition number is a quantitative measure of transport diagonalization only. It does not diagnose kinetic-equation solutions, supply a uniform full relaxation-energy estimate, or imply a physical experiment. The new claimed scope is the sharp raw-coordinate EQMOM crossover (2), cubic profile (3), and worst-case symmetrizer exponent of Theorem 2; the indexed heat bound is supplied as an explicit application of the antecedent gap-order principle.
