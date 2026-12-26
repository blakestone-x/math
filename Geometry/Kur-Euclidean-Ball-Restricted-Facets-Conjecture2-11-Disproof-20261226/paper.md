# Exponential-budget ball approximation by random slabs: a counterexample to Kur Conjecture 2.11 and an exact limiting error

**Two independent internal cold mathematical and source audits passed, December 26, 2026; priority remains provisional.** 

## Exact source and scope

Gil Kur, *Approximation of the Euclidean ball by polytopes with a restricted number of facets*, Studia Mathematica 251 (2020), 111–133, DOI 10.4064/sm180114-22-5, https://arxiv.org/abs/1705.00210 (v7, 27 Feb 2020), https://arxiv.org/pdf/1705.00210v7#page=5. Section 2.2, Conjecture 2.11 asks whether the optimal relative symmetric volume difference tends to one when the facet budget is at most 2^n. Section 2.1 defines the best approximation among polytopes with at most N facets, without requiring containment in either direction. Remark 2.10 gives the subexponential-budget limit one; Corollary 2.8 gives two-sided constant-order bounds for N=A^n, A≥10, and asks about existence of the best-error limit.

The random symmetric slab construction and its cap probability are already Kur's, Section 3.1, Eq. (3.1); Theorem 2.1 proves a sharp-order upper bound for N≥n^n, and Remark 2.2 extends it to N≥10^n with a changed constant. The contribution proposed here is the exact all-positive exponential-rate limit, including concentration, and its application to the literal small-exponential-budget conjecture. It is NOT an assertion that random slabs achieve the global best constant, nor a resolution of Conjecture 2.12 or the existence question for the optimal error in Corollary 2.8.

Priority search: direct current source v7 and publisher listing https://www.impan.pl/en/publishing-house/journals-and-series/studia-mathematica/all/251/2/113260/ confirm the publication. Conventional exact-title/author/conjecture and random-slab/Weibull/high-dimensional exponential facet searches, along with indexed specialist searches (aiXiv, Luminary, Hexagon), found the source and related approximation literature but no equivalent exact formula or counterexample in the retrieved results. Gorodzha–Hoehner–Kur, https://arxiv.org/abs/2610.34651 (v2, November 3, 2026), studies vertex-budget upper bounds and also proves a facet lower bound Ω(((1+ε)/(2√ε))^{d−1}) (Eq.111–112), crediting Kur's contrasting facet approximation rate. That lower bound is compatible with the strict exponential-budget upper bound here. The current GitHub search for arXiv ID 1705.00210 in blakestone-x/math returned zero both before investment and immediately before freezing. These searches do not establish priority; specialist archives may have unindexed material. The underlying cap/radial integration approach is prior, not a newly invented construction.

## Theorem

Let B_n be the Euclidean unit ball in R^n and let N_n be integers such that (log N_n)/n → c∈(0,∞). Set A=e^c and k=e^{2c}−1. Fix λ>0. For all sufficiently large n set M_n=floor((N_n−2n)/2), choose independent uniform U_1,...,U_{M_n} on S^{n−1}, and let h_n∈(0,1) be the unique solution

    M_n p_n(h_n)=λ,    p_n(t)=Pr(|U_1·e_1|>t).

Define the compact full-dimensional centrally symmetric polytope

    P_n=[−1,1]^n ∩ ⋂_{j=1}^{M_n} {x: |x·U_j|≤h_n}.

It has at most N_n facets. For uniform spherical probability measure σ_n, write R_n(θ)=sup{r≥0:rθ∈P_n} and W_n(θ)=R_n(θ)^n. Then the random probability law (pushforward of σ_n under W_n) converges weakly in probability to the Weibull law W=(E/λ)^{1/k}, E standard exponential. Its moments of every fixed positive order converge in L¹ of the normals. In particular,

    |P_n△B_n|/|B_n| → F_k(λ)= E| (E/λ)^{1/k}−1 |

in L¹ and probability, and the inside-missing and outside-excess volume fractions separately converge to E(1−W)_+, E(W−1)_+.

Within this limiting one-parameter slab family the unique optimal λ is λ_k, the median of Gamma(1+1/k, rate 1). The optimal limit is

    F_k(λ_k)=1−2 exp(−λ_k)∈(0,1).

Hence for every fixed A∈(1,2], taking N_n=floor(A^n), the limsup of the globally best relative symmetric difference is strictly below one. In particular the literal Conjecture 2.11 is false by the stated construction. The theorem also identifies the limiting random approximation at every fixed A>1.

## Proof

### 1. The exact cap ratio on the radial volume scale

For n≥3 the first coordinate density of a uniform sphere point is c_n(1−z²)^((n−3)/2), −1<z<1, where c_n=Γ(n/2)/(sqrt(π)Γ((n−1)/2)). This follows by the usual spherical slicing formula or a normalized standard Gaussian; Stirling's formula gives log c_n=o(n). Write

    I_n(t)=∫_t^1 (1−z²)^((n−3)/2) dz,    p_n(t)=2c_n I_n(t).

For 0<t<1, integrate using the derivative of (1−z²)^((n−1)/2). The exact identity is

    I_n(t) = (1−t²)^((n−1)/2)/((n−1)t)
              − (1/(n−1))∫_t^1 (1−z²)^((n−1)/2)/z² dz.

The second term is nonnegative and at most I_n(t)/((n−1)t²). Consequently

    I_n(t) = (1−t²)^((n−1)/2)/((n−1)t) × (1+O(1/n))

uniformly for t bounded below by a positive number (the relative error estimate does not require a uniform upper separation from one). In particular log p_n(t)/n → (1/2)log(1−t²) for every fixed 0<t<1.

As log M_n/n→c and M_n→∞, the strictly decreasing continuous function M_n p_n(t) ranges from M_n to zero on [0,1]. This proves the claimed unique h_n once M_n>λ. Bracketing by two fixed values of t using the preceding logarithmic limit gives

    h_n→h=sqrt(1−exp(−2c))∈(0,1).

Fix u∈R and let r_n=exp(u/n). For large n h_n/r_n∈(0,1). The preceding cap asymptotic gives

    p_n(h_n/r_n)/p_n(h_n)
       = exp(u/n) [(1−h_n² exp(−2u/n))/(1−h_n²)]^((n−1)/2)
           × (1+O(1/n))
       → exp(k u).

Indeed the logarithm of the ratio in square brackets equals 2u h_n²/[n(1−h_n²)]+O(n^−2) for fixed u, because h_n is eventually uniformly inside (0,1). The limiting coefficient is h²/(1−h²)=k.

### 2. Exact radial survival probability

For fixed θ, the slab-only radial extent is h_n/max_j |θ·U_j|; the cube radial extent is 1/max_i |θ_i|. Thus for each fixed r>0 the probability over the normals of slab-only radial extent exceeding r is

    [1−p_n(h_n/r)]^{M_n},

where p_n(t)=0 for t≥1. Equality at threshold has probability zero. The cube can only reduce this survival, and for r=r_n it has negligible effect when integrated over θ: if u≤0 the cube already contains every point of radius below r_n; if u>0, eventually r_n<2, and

    σ_n(max_i|θ_i|≥1/r_n) ≤ σ_n(max_i|θ_i|≥1/2)
                           ≤16n Eσ_n θ_1^4 = 48/(n+2).

Here the standard fourth spherical coordinate moment is 3/[n(n+2)]. It follows, for independent uniform θ and normals, that

    Pr(W_n(θ)>w) → S(w)=exp(−λ w^k),   w>0,

by taking u=log w and M_n p_n(h_n/r_n)→λ exp(k u). The negligible cube-boundary equality at r=1 is harmless (σ_n-null).

### 3. Uniform upper tails, including extreme rare directions

The cube gives the deterministic bound W_n≤n^{n/2}. We still need a bound much stronger than that alone. Differentiate the exact cap integral:

    d/d(log r) log p_n(h_n/r)
      = t(1−t²)^((n−3)/2)/I_n(t),      t=h_n/r.

By the upper bound on I_n in step 1 this is at least (n−1)t²/(1−t²). For 1≤r≤2 and all sufficiently large n, h_n≥h/2 and hence t≥h/4. In particular the derivative is at least κ_0 n with κ_0=h²/32>0, since n−1≥n/2 and 1−t²≤1. Integrating from r=1 yields

    M_n p_n(h_n/r) ≥ λ r^{κ_0 n},  1≤r≤2.

Using (1−p)^M≤exp(−Mp) and possible cube clipping,

    Pr(W_n(θ)>w) ≤ exp(−λ w^{κ_0}),    1≤w≤2^n.

Above 2^n, monotonicity bounds survival by exp(−λ 2^{κ_0 n}), until the deterministic upper endpoint n^{n/2}. For every fixed a>0,

    ∫_{2^n}^{n^{n/2}} a w^{a−1} Pr(W_n(θ)>w)dw
          ≤ n^{an/2} exp(−λ 2^{κ_0 n}) →0,

with an empty interval interpreted as integral zero. On [1,2^n] the integrable envelope a w^{a−1} exp(−λ w^{κ_0}) holds. Thus the layer-cake tails are uniformly integrable in the limiting sense, for every fixed a>0. This proves convergence of all mixed-direction moments by dominated convergence, and in particular establishes the mean symmetric difference limit without any exchange over an unchecked unbounded radial tail.

### 4. Concentration of the random directional law

Define the random survival volume H_n(w)=σ_n{θ:W_n(θ)>w}. Step 2 gives E H_n(w)→S(w). Fix w,w'>0 and independent θ,η uniform on S^{n−1}, independent of all normals. Write thresholds t_1=h_n w^{−1/n}, t_2=h_n (w')^{−1/n}, both tending to h. The event |θ·η|≤δ, δ=1/2, has probability tending to one since E(θ·η)^2=1/n.

For any such pair, let Q be orthogonal projection onto span{θ,η}. The sum of squared inner products of any U with θ,η is at most (1+δ)|QU|² (largest eigenvalue of the two-vector Gram matrix). Consequently a normal U violating both slab tests must satisfy

    |QU|² > (t_1²+t_2²)/(1+δ).

Choose b strictly between h² and min(1,2h²/(1+δ)), possible because h<1 and δ<1. Uniformly over those pairs, for sufficiently large n the simultaneous violation probability is at most Pr(|QU|²≥b). The squared norm of a uniform sphere projection onto any two-dimensional plane has Beta(1,(n−2)/2) law by the normalized Gaussian representation; the last probability is (1−b)^((n−2)/2). Therefore M_n times this intersection probability tends to zero, uniformly over the good pairs, because c+(1/2)log(1−b)<c+(1/2)log(1−h²)=0.

Denote the single-violation probabilities p_1,p_2 and their intersection p_{12}. Conditional on a pair satisfying the dot-product bound the joint slab survival equals

    (1−p_1−p_2+p_{12})^{M_n} → exp(−λ(w^k+(w')^k)),

uniformly in the pair, by step 1 and the intersection bound. The probability that either ray is clipped at its fixed threshold tends to zero by step 2. The complement of the good dot-product event contributes at most its probability. Thus

    E[H_n(w) H_n(w')] → S(w) S(w').

In particular H_n(w)→S(w) in L² and L¹ for every w>0. This implies weak convergence in probability of the directional probability laws: along any subsequence one can choose a further subsequence with almost sure convergence at all positive rational w (enumeration and diagonal subsequence), then monotonicity and continuity of S give weak convergence almost surely along that further subsequence. This subsequence property proves weak convergence in probability.

Moreover the random a-th moment is ∫_0^∞ a w^{a−1} H_n(w)dw. On finite intervals the expected absolute difference from the limiting layer-cake integrand tends to zero by bounded dominated convergence; near zero a w^{a−1} is integrable for a>0. On the tail the expected absolute difference is bounded by the sum of the two expected tail integrals, uniformly vanishing by step 3 and integrability of the Weibull law. This proves the claimed L¹ moment convergence.

The polar-coordinate volume identity for any origin-containing star-shaped compact body gives

    |P_n△B_n|/|B_n|=∫_{S^{n−1}} |R_n(θ)^n−1| dσ_n(θ)
                   =∫_0^1 [1−H_n(w)]dw +∫_1^∞ H_n(w)dw.

(The integrals for missing and excess parts are respectively the first and second terms.) The same compact-interval and tail convergence proves all the stated normalized volume limits in L¹. Full-dimensionality holds because the intersection contains h_n B_n, and the facet count follows directly from the at most 2M_n+2n bounding half-spaces. All claims apply to ordinary bounded convex polytopes in the source admissible class.

### 5. Exact one-parameter optimization and conjecture consequence

Put X=E^{1/k} and a=λ^{−1/k}. Then g(a)=E|aX−1| is continuous for a≥0, differentiable for a>0 by domination by X (there is no atom at 1/a), with derivative

    g'(a)=E[X 1_{X>1/a}]−E[X 1_{X<1/a}].

This is strictly increasing from −E X to +E X as a varies from zero to infinity, since X has a strictly positive continuous density on (0,∞). It has exactly one root. In λ notation the root is

    ∫_0^λ y^{1/k}e^{−y} dy = Γ(1+1/k)/2.

Equivalently λ=λ_k is the median of Gamma(1+1/k,rate 1), unique by strict positivity of the gamma density. At the root the positive and negative weighted-X contributions to g cancel, leaving

    g(a)=Pr(aX<1)−Pr(aX>1)=1−2 exp(−λ_k).

Since Gamma(1+1/k,1) is the independent sum of an Exp(1) and a positive Gamma(1/k,1), its distribution strictly stochastically dominates Exp(1) on (0,∞); hence λ_k>log 2. The limit lies strictly between zero and one. Taking N_n=floor(A^n), 1<A≤2, gives a legal facet count at most 2^n. For each sufficiently large n some realization has error at most its mean (or choose an error within o(1) of the limiting constant, an event of probability approaching one). Consequently the best-error limsup is at most 1−2 exp(−λ_k)<1. This contradicts the source conjecture, with no optimality assumption on the constructed polytopes.

### 6. Relation to Kur's asymptotic coefficient

This step is optional for the conjecture consequence; it illustrates compatibility with the source's large-budget result. As k→∞, λ_k→log 2 by dominated convergence for the gamma distribution cdf, since shape 1+1/k→1 and the limiting cdf strictly crosses 1/2. For E>0,

    k |(E/λ_k)^{1/k}−1| → |log(E/log 2)|.

Uniform integrability follows from the mean value bound |(x^ε−1)/ε|≤|log x| max(1,x^ε), ε=1/k, with λ_k bounded away from zero and infinity and eventually ε≤1; exponential E has integrable |log E|(1+E). Thus

    k F_k(λ_k) → E|log(E/log 2)|
       = ∫_0^1 [1−exp(−(log 2)t)]dt/t
          +∫_0^∞ exp(−(log 2) exp(t))dt.

This is precisely I+II in Kur (2.1), with the limit taken in the order n→∞ at fixed c and then c→∞. It does not establish a simultaneous growing-c asymptotic. At the opposite extreme k↓0, the gamma shape diverges; for any fixed R, Chebyshev's inequality applied to mean and variance both equal to shape implies P(Gamma≤R)→0, so λ_k→∞ and F_k(λ_k)→1.

## Review and limitations

The only scope for the exact error constant and gamma-median optimal calibration is the stated random-slab scheme. The globally optimal polytope might have strictly smaller error; no deterministic matching lower bound or optimal-limit existence is asserted. The two-direction concentration is enough for L¹ and probability, not asserted to be almost sure between dimensions. The cube's 2n extra facets cost no exponential rate, and clipping is explicitly controlled both for fixed thresholds and for the full unbounded radial integral. The proof gives a counterexample to the literal source conjecture, not an accepted correction or a priority-settled discovery. No external peer acceptance or priority certification.
