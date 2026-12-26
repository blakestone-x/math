# The large-environment stationary state law for the asymptotic induced ensemble, uniformly over ancilla spectra

Mathematical asymptotic answer to the statistics question for Nechita and Pellegrini's asymptotic induced ensemble, *Random repeated quantum interactions and random invariant states*, arXiv:0902.2634 §4 (definition on pp. 10–11), and Collins and Nechita, *Random matrix techniques in quantum information theory*, arXiv:1509.04689 Question 9.5, p.29. The latter explicitly asks to compute the statistics of the fixed state of one Haar-drawn channel with fixed environment spectrum. We give complete limiting fluctuation laws, including all moments, every varying ancilla spectrum as the environment tends to infinity, fixed system dimension. This is not an answer to finite-dimensional density formula or growing-system-dimensional limits. Independent internal mathematical audits passed; publication priority and external review remain provisional.

## 1. Model and theorem

Fix integer d≥2. For each k→∞, let b=(b_1,...,b_k) be an arbitrary deterministic probability vector, possibly depending on k and possibly with zero entries. Let B=diag(b), u_k=I_k/k, U Haar on U(dk), and the CPTP channel

    Φ(X)=Tr_environment[U (X⊗B) U*].

Here U is drawn once, not refreshed upon iteration. Its stationary state ρ is unique almost surely when k≥d² by the direct argument in §4 below (the source Theorem 4.4 gives uniqueness in broader finite-dimensional cases). Put H_0={X=X*, Tr X=0}, the real Hilbert space with inner product Tr(XY), dimension q=d²−1. Let

    T=Φ|_{H_0}, F=Φ(I_d/d)−I_d/d, Y=ρ−I_d/d,
    s=||B−u_k||_2/√k, t=||B||_2/√k,

where ||·||_2 is the Hilbert–Schmidt norm. Then if b is uniform F=Y=0 exactly almost surely. Otherwise s>0, s≤t≤k^−1/2, and k^−1≤t. No lower bound on s is required: b may approach uniform faster than any prescribed function of k.

**Theorem.** Along any sequence with s>0,
    
    (F/s, T/t, Y/s, (Y−F)/(s t)) ⇒ (g, G, g, G g),

jointly in finite-dimensional real spaces, with convergence of every polynomial moment and of every positive real moment of the Euclidean norms. Here g is centered isotropic Gaussian on H_0 with covariance d^−3 I_q in any real orthonormal basis, G is an independent real q×q matrix of independent centered normal entries of variance d^−2. In particular every fixed-dimensional stationary-state fluctuation is described by the same trace-zero GUE law, independently of the varying shape of the nonuniform environmental spectrum.

The following scalar consequences hold in distribution and every positive integer moment:

    (Tr ρ²−1/d)/s² ⇒ d^−3 χ²_q,
    (log d−S(ρ))/s² ⇒ (1/(2d²)) χ²_q.

Logarithms are natural. Consequently
    
    E Tr ρ² = 1/d + (d²−1)d^−3 s² + o(s²),
    E S(ρ) = log d − (d²−1)/(2d²) s² + o(s²).

The ordered eigenvalue displacements (λ_i(ρ)−1/d)/s converge jointly to the ordered eigenvalues of g, with all polynomial moments. Also Eρ=I_d/d exactly, by Haar covariance under simultaneous conjugation of input and output. No claim that G is itself an admissible finite channel; it describes the small deviations on the traceless space.

## 2. A uniform Haar Gaussian lemma

Let N=dk, A_1,...,A_m be Hermitian traceless d×d matrices of bounded fixed norm, and C_{1,k},...,C_{m,k} arbitrary Hermitian traceless N×N matrices of uniformly bounded Hilbert–Schmidt norm. Assume every Tr(C_{i,k} C_{j,k}) converges to c_ij (in this application it is exactly constant). Define real scalars

    Z_i=√k Tr[(A_i⊗I_k) U C_{i,k} U*].

The joint moments for any finite list, with repetitions permitted, converge to the centered Gaussian Wick moments with covariance

    Cov(Z_i,Z_j) → d^−2 Tr(A_i A_j)c_ij.                    (1)

Proof. The standard unitary Weingarten integration formula (Collins–Śniady, 2006; also Collins–Nechita survey §3.2) gives the mixed moment

    E∏ Z_i = k^(m/2) ∑_{σ,τ∈S_m}
       Wg_N(σ^-1 τ) Tr_σ(A_1⊗I_k,...,A_m⊗I_k)
                       Tr_τ(C_{1,k},...,C_{m,k}),              (2)

where a trace indexed by a permutation is the product, over its cycles, of traces of the cyclically ordered matrix products. Depending on convention one of the cyclic orders may be inverted; all leading cycles have length two and this has no effect. For fixed m the coefficient obeys

    Wg_N(π)=O_m(N^(-m−|π|)), Wg_N(id)~N^(-m),

where |π|=m−#cycles(π). These are the familiar asymptotics from the inverse permutation Gram matrix with entries N^(#cycles(σ^-1τ)). Alternatively, divide the matrix by N^m and use its Neumann inverse: diagonal exactly 1, off-diagonal N^(-distance). In every product contributing to the inverse entry σ,τ, the sum of successive distances is at least total distance and at least number of nontrivial steps; summing finitely many paths up to that distance and geometric longer tails gives the stated O bound, and diagonal tends to 1. This argument applies for N≥m when the Gram matrix is invertible.

Any σ or τ with a singleton cycle gives zero because all matrices are traceless. Otherwise #σ≤m/2. The A trace product grows as O(k^(#σ)) since each cycle contributes one factor k. The C trace product is uniformly O(1) because for any cycle of length ℓ≥2, the Schatten Hölder estimate |Tr C_{i1}...C_{iℓ}|≤∏||C_ij||_ℓ≤∏||C_ij||_2 applies. Consequently each summand in (2) is

    O(k^(#σ−m/2−|σ^-1τ|)).

If m is odd the exponent is strictly negative for all terms. If m is even, exponent zero requires σ to be a fixed-point-free involution (a pairing) and τ=σ. The covariance of each paired factor is exactly d^−2 Tr(A_i A_j) Tr(C_i C_j) after counting k powers and N=dk, giving (1). All other terms vanish. Uniform bounds of all fixed even absolute moments also follow, without any convergence hypothesis on C overlaps. By the real method of moments (the limiting multivariate Gaussian is moment-determinate, or apply one-dimensional Cramér–Wold moment convergence to every linear combination), this proves joint Gaussian convergence. For finite-dimensional vectors, the uniform even moment bounds imply uniform integrability of any fixed polynomial or positive real norm power. QED.

## 3. Application to the channel and its affine displacement

Choose an orthonormal real basis E_1,...,E_q of H_0. The coordinates are

    (F/s)_i = √k Tr[(E_i⊗I_k) U C_0 U*],
    (T/t)_ij = √k Tr[(E_i⊗I_k) U C_j U*],

where

    C_0=(I_d/d)⊗(B−u_k)/||B−u_k||_2,
    C_j=E_j⊗B/||B||_2   (j≥1).

The first equality uses U(I_d/d⊗u_k)U*=I_(dk)/(dk), so its partial trace is I_d/d. All C_j are traceless, with Tr C_0²=1/d, Tr C_j C_l=δ_jl for j,l≥1, and Tr C_0 C_j=0 because E_j traceless. Thus the Gaussian lemma gives jointly (F/s,T/t)⇒(g,G) with exactly the independence and covariance constants stated. For every fixed r>0,

    E||F/s||_2^r ≤ C_(r,d), E||T/t||_(2→2)^r ≤ C_(r,d).        (3)

For the operator norm, bound by the Euclidean norm of its finitely many entries. These bounds do not depend on b or any minimal separation from uniform.

In particular T→0 in probability. The event A={||T||_(2→2)≤1/2} has complement of probability O_{M,d}(k^-M) for every fixed M>0, by Markov and (3) with sufficiently high moment and t≤k^-1/2. Merely knowing this high-probability event is not sufficient to establish stationary moment convergence when s is extremely tiny. The next section controls exceptional channels without ever using a lower bound on s.

## 4. Uniform inverse-mixing bound via one Haar isometry

Use an unnormalized Choi matrix J(Ψ)=∑_{a,b=1}^d |a><b|⊗Ψ(|a><b|). The depolarizing channel D(X)=Tr(X) I_d/d has Choi I_(d²)/d. Pick an index j maximizing b_j, so b_j≥1/k. The pure-environment channel Ψ_j defined by input environment |j><j| has Haar Stinespring isometry V:C^d→C^(dk): its columns are the corresponding d columns of U. A marginal distribution of V is G_0(G_0*G_0)^-1/2, where G_0 is a dk×d matrix of independent standard complex Gaussian entries (density π^-1e^-|z|² per entry). This follows from left-unitary invariance and full column rank almost surely.

Split G_0 into k blocks Z_e of size d×d, so the Kraus matrices of Ψ_j are K_e=Z_e R, R=(G_0*G_0)^-1/2. With the standard vectorization compatible with the Choi ordering, J(Ψ_j)=Σ_e vec(K_e)vec(K_e)*. Let H be the d²×k matrix whose e-th column is vec(Z_e), so H has independent standard complex Gaussian entries. Then

    J(Ψ_j) = (R^T⊗I_d) H H* (R^T⊗I_d)*,
    λ_min J(Ψ_j) ≥ λ_min(HH*) / ||G_0*G_0||_op.              (4)

The transpose in this identity is consistent with column-vectorization, and a permutation of tensor factors would give the same eigenvalue inequality. For k≥d² the matrix HH* is positive definite almost surely, hence so is the Choi matrix. Since Ψ_j trace preserving, Tr J(Ψ_j)=d and λ_min≤1/d.

The full Φ=Σ b_i Ψ_i dominates b_j Ψ_j in completely positive order. With

    η= d λ_min(J(Ψ_j))/k ∈ (0,1],

we have J(Φ)≥η J(D), so Φ=η D+(1−η) Ψ' for a CPTP map Ψ' if η<1 (and Φ=D if η=1). For every traceless Hermitian X,

    ||T X||_1≤(1−η)||X||_1,

by trace-norm contractivity of CPTP maps on Hermitian matrices (positive/negative part decomposition). This strict contraction implies a unique invariant state, since the state space is complete in trace norm and invariant under Φ. In particular we need no new draw of U between iterations. The identity Y=F+T Y then gives

    ||Y||_1≤η^-1 ||F||_1.                                    (5)

We prove the uniform polynomial inverse-moment estimate

    E η^-r ≤ C_(d,r) k^r,                                    (6)

for any fixed r>0 and sufficiently large k. Put p=d². The Gaussian numerator ||G_0*G_0||_op ≤ ||G_0||_2² has Gamma(d² k,1) law as an upper bound, hence any fixed positive r moment is O(k^r). For W=HH*, diagonal entries of W^-1 by the Schur complement are reciprocal squared Euclidean distances of the corresponding row of H to the linear span of all other p−1 rows. Conditional on the other rows (independent Gaussian rows, almost surely independent when k≥p), that distance squared has Gamma(k−p+1,1) distribution by unitary invariance. For fixed r and large k,

    E[(W^-1)_{ii}^r] = Γ(k−p+1−r)/Γ(k−p+1)=O(k^-r),

e.g. by Stirling or elementary integer-moment bounds and interpolation. Since λ_min(W)^-1≤Tr W^-1 and dimension p fixed, E λ_min(W)^-r=O(k^-r). Cauchy–Schwarz bounds the r-th moment of the ratio ||G_0*G_0||/λ_min(W) by O(1); no independence required between the reshaped Gaussian matrices. Equations (4) and the definition η prove (6), uniformly in b and chosen deterministic j.

## 5. Stationarity and all-moment transfer, including second order

If s=0, Φ is unital, F=0, and strict contraction above gives Y=0. Now assume s>0. On A, invert I−T by a Neumann series, yielding

    ||Y−F||_2 ≤2||T||_(2→2)||F||_2,
    ||Y−F−TF||_2 ≤2||T||_(2→2)^2||F||_2.

Using (3), Hölder and t→0, for every fixed r>0 the r-th moments over A of (Y−F)/s and of (Y−F−TF)/(s t) tend to zero; the respective bounds on the norms are 2t||T/t||||F/s|| and 2t||T/t||²||F/s||.

On A^c use (5), dimension norm comparison, and the deterministic operator bound ||T||_(2→2)≤√d from trace-norm contraction. Thus the norm of (Y−F)/s is bounded by C_d(η^-1+1)||F/s||, and the norm of (Y−F−TF)/(s t) by C_d t^-1(η^-1+1)||F/s||. Here t^-1≤k, irrespective of s. Hölder in three factors (η, F, indicator A^c) with exponents 3,3,3, together with (3),(6) and arbitrary-polynomial decay of P(A^c), gives negligible r-th moments: for the second expression the bound is O(k^(2r)) times P(A^c)^(1/3), which tends to zero on choosing M>6r. No factor 1/s appears uncanceled.

Consequently both differences tend to zero in L^r for every finite r. The mixed polynomial moment and joint law convergence (F/s,T/t) above transfer to (F/s,T/t,Y/s,(Y−F)/(st)) by these L^r approximations, continuous multiplication and Hölder. This proves the theorem. Positive real norm moments follow by UI from larger even moments, or by the same difference estimates.

## 6. Spectral and entropic statistics

Eigenvalues of Hermitian matrices in sorted order vary continuously (indeed Lipschitz in operator norm), giving their joint law and polynomial moment convergence with the norm bounds above. Purity identity Trρ²=1/d+TrY² is exact. If Z is a vector of q independent standard normals then ||g||_2²=d^-3 ||Z||², so the purity statement follows.

Let f(ρ)=log d−S(ρ) with 0 log0=0. By scalar Taylor expansion around constant eigenvalue 1/d, on ||Y||_op≤1/(2d),

    f(I/d+Y)=(d/2)||Y||_2²+O_d(||Y||_2³),

since Σ eigenvalue displacements is zero. Moreover f(ρ)≤C_d ||Y||_2² on the entire compact state space: near I/d by Taylor; outside that neighborhood by boundedness 0≤f≤log d. The ratio of the Taylor remainder in absolute value to ||Y||_2², with value zero at Y=0, is bounded globally and tends to zero as ||Y||→0. Since s→0 and Y/s has uniform moments of every order, Y→0 in probability and Hölder/UI shows that (f−(d/2)||Y||²)/s²→0 in every finite L^r. This proves all entropy-deficit assertions including expectation. Finally, conjugating U by W⊗I gives a channel whose stationary state is WρW*, with unchanged Haar law, so Eρ=I/d. The formulas therefore describe invariant-state variance and entropy shift at the first nonconstant order even for nearly uniform environments.

## 7. Primary source and limitations

Nechita–Pellegrini, arXiv:0902.2634, Theorem 4.4 gives almost-sure uniqueness for the source Haar channel (auxiliary dimension >1), and §4 constructs ν_b as the pushforward of Haar by its unique stationary density. Collins–Nechita arXiv:1509.04689 §9, Q9.5 directly poses the statistics of ν_b with Φ(X)=Tr_k[U(X⊗diag b)U*]. This is precisely our once-sampled channel, not source §5 independently resampled channels and not the ordinary induced ensemble from one Haar random pure state. Ordinary induced/Wishart ensembles, Haar integration, asymptotic spectral properties of random quantum channels, and Gaussian isometry representation are established tools and are not claimed original.

The present theorem answers the large-environment, fixed-system-dimensional statistics regime for all deterministic sequences of nonuniform environment spectra, with uniform moment control and explicit second-order fixed-point displacement. No first proof claim; no finite-(d,k) exact law, growing d limit, non-Haar dynamics, or full resolution of source's broad statistics question. Conventional searches by source IDs, exact title, asymptotic induced ensemble, invariant state large environment fluctuation and Gaussian terms on 26 Dec 2026 found the original papers and related standard random induced laws, not an exact theorem for ν_b of this scope. Exact internal repo search for 0902.2634 and 1509.04689 empty. Priority remains provisional, specialist archives not checked, no peer review.

References:
- I. Nechita and C. Pellegrini, Random repeated quantum interactions and random invariant states, arXiv:0902.2634, https://arxiv.org/pdf/0902.2634 .
- B. Collins and I. Nechita, Random matrix techniques in quantum information theory, arXiv:1509.04689, §3.2 and Q9.5; https://arxiv.org/pdf/1509.04689 .
- B. Collins and P. Śniady, Integration with respect to the Haar measure on unitary, orthogonal and symplectic group, Communications in Mathematical Physics 264 (2006), 773–795, arXiv:math-ph/0402073.