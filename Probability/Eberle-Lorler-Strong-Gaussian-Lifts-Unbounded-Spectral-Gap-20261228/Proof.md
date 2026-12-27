# A fixed scalar Gaussian diffusion has strong second-order lifts with arbitrarily large asymptotic spectral gaps

Internally audited theorem. Negative answer to the dimension-free rate-only question in Eberle–Lörler Remark 12(ii), while their nonasymptotic square-root relaxation bound remains intact. Exact rank-one-noise Gaussian counterexamples and sharp order in lifted Gaussian dimension. Not a claim that actual mixing accelerates without bound, or a hardware/algorithm performance claim.

## 1. Source and prior

Andreas Eberle and Francis Lörler, *Non-reversible lifts of reversible diffusion processes and relaxation times*, PTRF 194 (2026), 173–203, DOI 10.1007/s00440-024-01308-x, first online 7 Aug 2024. Latest arXiv 2402.05041v3 (7 Mar 2024), https://arxiv.org/abs/2402.05041 and https://arxiv.org/pdf/2402.05041. The actual source Definition 1(i),(ii), Eqs. (6)–(9), p.5, specifies the second-order lift identities and strong domain equality. Definition 7, Eqs. (18)–(19), p.12, defines T-delayed contractivity and averaged exponential contractivity. Theorem 11 p.15 proves 1/ν+T≥1/√(2 gap(L)) and a corresponding lower bound for genuine relaxation time. Remark 12(ii) asks whether 1/ν itself can be bounded below in terms of 1/√gap(L), and notes that an upper bound on gap(Lhat) by a universal multiple of √gap(L) would suffice. The printed final journal Remark 12(ii) retains this question; direct author-form published PDF is https://d-nb.info/134626337X/34 pp.16–17 of file. The proposed counterexample concerns the unrestricted second-order lift definition and universal multiple, not a dimension-dependent rate estimate or a restricted equal position/velocity dimension subclass.

Known prior: classical linear OU spectrum and Hermite-chaos analysis, e.g. Arnold–Erb arXiv:1409.5425, and Arnold–Schmeiser–Signorello arXiv:2003.01405 exact L² propagator norm identity for linear Fokker–Planck, explicitly used below and briefly reconstructed. Arnold–Signorello arXiv:2106.15742 rank-one diffusion and nonsymmetric Gaussian rate optimization, a different constrained optimization. Particularly relevant same-author follow-up Brigati–Lörler–Wang, *Hypocoercivity meets lifts*, arXiv:2412.10890 latest PDF §4 Example4.2 pp.14–15, DOI10.3934/krm.2025020, already constructs a three-dimensional generalized Langevin Gaussian lift with exact asymptotic gap √(3m) of scalar base gap m/2, compared to critical standard Langevin gap √m. That is precisely the n=3 ratio attainable in our family, credited as prior; their Corollary2 concerns true relaxation and not an arbitrary-dimension rate-only bound. Eberle–Lörler Example14 likewise has critically damped n=2 Gaussian lift with gap √m. Our different contribution is an explicit all-dimensional family with exact diverging ratio and fixed base, plus a uniform finite-dimensional O(n) bound.

Latest source and journal wording checked directly, conventional searches of source ID/author, lift gap counterexample and Gaussian OU optimization, and indexed specialty archive search (WRS/AI Proof Watch/Left to Solve/Hexagon/certXiv/TrueTuring) found no matching all-dimensional counterexample. Direct related later authors: Lörler's generalized Langevin follow-up above and 2611.18548 subgeometric limitations use genuine relaxation notion, not same asymptotic-rate theorem; Li et al. 2505.12187 quantum lifts also concerns quantitative mixing. Live repository author/title search returned only a related Dietert–Evans harmonic-variable-friction manuscript, not this question. Priority remains provisional, not final external verification.

## 2. The result

Let γ_1 be standard Gaussian on R and let L=(1/2)(∂²−x∂) on L²(γ_1), gap(L)=1/2. For every n≥2 there is a genuine, conservative n-dimensional Gaussian OU diffusion with invariant γ_n, rank-one noise covariance, and a linear projection onto R, which is a strong second-order lift of exactly this same L in the source sense. Its lifted generator gap and exact asymptotic semigroup decay exponent are both

    c_n = cot(π/(2n)).

For every 0<q<1 the lift is T_n-delayed exponentially contractive at rate ν_n=q c_n for finite explicit T_n; e.g. q=1/2 admits T_n=2(n−1)log3/c_n=O(1). Thus no universal finite upper bound on ν/√gap(L) or gap(Lhat)/√gap(L) exists, even for an identical fixed scalar base diffusion. It also admits finite-window averaged exponential contractivity of the same ν_n (window can depend on n). The actual e^-1 relaxation times stay bounded above and bounded away from zero; there is no violation of Theorem11. For arbitrary stable finite-dimensional Gaussian OU strong second-order lifts by linear projection, the ratio gap(Lhat)/√gap(L) is at most O(n), so linear dimensional divergence is sharp in order.

## 3. Explicit rank-one diffusion and projection

Let S denote the real n×n forward shift Se_j=e_{j+1} for j<n, Se_n=0. Put

    A=(S−I)(I+S)^−1,   g=(I+S)^−T e_n,   Q=2ggᵀ.

The inverse is a finite polynomial since S^n=0. A is lower triangular with diagonal −1, all eigenvalues −1. Direct multiplication gives

    (I+S)ᵀ(A+Aᵀ)(I+S)=−2(I−SᵀS)=−2e_ne_nᵀ.

Hence A+Aᵀ=−Q, Q is positive rank one, and the OU SDE dZ=A Zdt+√2g dW has invariant γ_n by the algebraic Lyapunov identity and stability. Its transition covariance is

    Q_t=∫_0^t e^{sA}Qe^{sAᵀ}ds=I−e^{tA}e^{tAᵀ}.

This is strictly positive definite for t>0: if its quadratic form in a vector vanishes, gᵀe^{sAᵀ}v vanishes identically on [0,t], hence all s by analyticity. Then ∫_0^∞ the quadratic form vanishes, but that integral equals ||v||² by stability. Thus the Gaussian diffusion is nonexplosive, has a positive transition density for t>0 and unique invariant law (stability gives convergence for every initial point). The algebraic rank-one noise causes no ergodicity defect.

Set y_j=sin(πj/n) for 1≤j≤n with y_0=y_n=0, and define the unit vector

    e=(I+S)y/||(I+S)y||.

Then gᵀe=y_n/||(I+S)y||=0, so Qe=0 and Aᵀe=−Ae. Compute

    Ae=(S−I)y/||(I+S)y||,
    δ_n:=||Ae||=||Aᵀe||=tan(π/(2n)).

Indeed with θ=π/n, the differences y_j−y_{j−1}=2sin(θ/2)cos((j−1/2)θ) and sums y_j+y_{j−1}=2cos(θ/2)sin((j−1/2)θ); the two trigonometric squared sums over j=1,...,n both equal n/2 (finite geometric series). Thus δ_n>0. Projection x=eᵀZ has standard Gaussian invariant marginal, independent of complementary standard Gaussian coordinates after an orthogonal coordinate change. The diffusion has no instantaneous noise in the x coordinate. By skew coupling on e, eᵀAe=0, and its drift is wᵀZ with w=Aᵀe⊥e and ||w||=δ_n.

First analyze the unscaled OU. Its backward generator Lhat=(Az)⋅∇+(1/2)Q:∇² applied to lifted f(x) yields

    Lhat(f∘π)=(wᵀz) f'(x).

Under γ_n the velocity coefficient wᵀZ is independent of x, mean0, variance δ_n². Therefore for smooth f,k of position,

    ⟨Lhat(f∘π),k∘π⟩=0,
    (1/2)⟨Lhat(f∘π),Lhat(k∘π)⟩
       =(δ_n²/2) ∫ f'k' dγ_1.

The scalar reversible collapse is L_n=(δ_n²/2)(∂²−x∂), with gap δ_n²/2. Now rescale lifted time by c_n=1/δ_n, i.e. replace A by c_nA and Q by c_nQ. Invariance and rank-one noise are preserved, and the new coefficient c_nw has norm1. Consequently the resulting lift is of exactly L=(1/2)(∂²−x∂), not merely a varying base.

## 4. Strong lift domain and true full-space L² rate

The following argument checks the closed operator domains, rather than only formal action on polynomials. For any stable normalized Gaussian OU as above, write C_t=e^{tA}. The transition law gives on the exponential generating functions

    P_t exp(aᵀz−||a||²/2)
      = exp((C_tᵀa)ᵀz−||C_tᵀa||²/2).

Comparing coefficients identifies the orthogonal homogeneous Gaussian chaoses H_k as reducing spaces for the semigroup, with the kth chaos operator equal to the kth symmetric tensor power of C_tᵀ under the standard normalized Hermite isometry. This follows either by differentiating a at zero and polarizing, or via the Gaussian Wick exponential inner product exp(aᵀb). Its operator norm is exactly ||C_t||^k: upper from the tensor product, lower by symmetric pure kth tensor of a maximal singular vector. In particular, since ||C_t||≤1, on the mean-zero orthogonal sum of k≥1,

    ||P_t||_{L²_0→L²_0}=||C_t||.

This known identity is prior as credited. The orthogonal chaos projections commute with the semigroup and hence its generator on its closed domain. Each chaos is finite dimensional and polynomials in the domain, as follows also by differentiating the finite-dimensional tensor evolution.

For f(x)=Σ_{k≥0}a_k h_k(x) in scalar normalized Hermite basis, the kth lifted term h_k(eᵀz) belongs to H_k. The exact derivative formula

    Lhat(h_k∘π)=√k h_{k−1}(eᵀz) (wᵀz)

lies in H_k because w⊥e, and has squared norm kδ_n². Thus if f∘π∈Dom(Lhat), applying commuting projections and summing squared norms shows Σ k|a_k|²<∞. Conversely if this sum is finite, the Hermite partial sums converge in graph norm, so closedness gives f∘π∈Dom(Lhat). This condition is exactly the Gaussian Sobolev form domain Dom(E_n) of the scalar reversible collapse, by its Hermite spectral expansion. Hence equality (9) holds, and identities (7),(8) extend from finite Hermite polynomials by form/graph continuity. Unscaled and scaled lifts are strong in the literal source Definition1(ii).

A is −I plus a nilpotent polynomial in S, hence C_t=e^−t times a polynomial matrix in t of degree at most n−1. It also has eigenvalue e^−t, giving norm at least e^−t. Therefore −lim_{t→∞}t^-1log||P_t||=1. In fact spectral gap of full generator on mean-zero is precisely1: for every q<1 the operator norm is bounded by M_q e^−qt, so Laplace resolvent integral on mean-zero rules out spectrum of −Lhat with real part<1; first chaos contains eigenvalue1. No spectral-mapping assumption for a nonnormal infinite-dimensional generator needed. Rescaled operator has exact gap c_n and exponential rate c_n in this asymptotic sense. The maximum rate c_n itself may not admit a finite delay owing to the nontrivial Jordan polynomial; every strict smaller rate does, which suffices.

## 5. Quantitative delay and actual relaxation

For 0<r<1 let D_r=diag(1,r,...,r^{n−1}), so D_r S D_r^−1=rS and conjugated drift is A_r=(rS−I)(I+rS)^−1. For any vector v=(I+rS)u,

    −Re⟨A_r v,v⟩=||u||²−r²||Su||²
                 ≥(1−r²)||u||²
                 ≥[(1−r)/(1+r)] ||v||².

Thus ||exp(tA_r)||≤exp[−(1−r)/(1+r)t] by differentiation of norm². Undoing similarity yields

    ||P_t||=||exp(tA)||≤ r^{−(n−1)} e^{−q t},
    q=(1−r)/(1+r).

For scaled lift replace t by c_n t. This is Definition7(i) T-delayed contractivity with exact admissible T_n=(n−1)log(1/r)/(q c_n). Every q∈(0,1) occurs by choosing r=(1−q)/(1+q). For q=1/2, r=1/3 and T_n=2(n−1)log3/c_n; since c_n~2n/π, T_n remains O(1). Alternatively average over a window H_n≥r^{−(n−1)}/(q c_n), giving (1/H_n)∫_t^{t+H_n}||P_s f||ds≤e^-q c_n t||f|| by simple integration. Both ν_n=q c_n→∞ are valid in the source without restrictions on delay/window. In particular the delayed rate-only and averaged rate-only lower bounds for inverse ν fail for the same fixed base.

The actual relaxation time t_rel(e^-1) is at most T_n+1/(q c_n)=O(1), NOT tending to zero: for f(z)=eᵀz of norm1, ||Lhat f||=1 after scaling; contraction yields ||P_t f−f||≤t via integrated generator identity, hence ||P_t||≥1−t. Therefore t_rel≥1−e^-1. This directly illustrates the distinction from the asymptotic rate, and is fully consistent with source Theorem11. No claim of violating its square-root bound or a speedup for real samplers.

## 6. General Gaussian dimensional-order ceiling

Let any stable n-dimensional Gaussian OU have nonsingular invariant covariance, whitened to I by a linear change of variables, with drift A and noise Q=−A−Aᵀ≥0. Suppose a linear projection onto a nontrivial base Gaussian of dimension m≤n defines a second-order lift. Whiten base coordinates too, so projection matrix U has UUᵀ=I_m. The first identity (7) applied to all linear test functions implies UAUᵀ=0; in particular UQUᵀ=0 (hence Q Uᵀ=0). The second identity implies the base linear test Dirichlet form for f(x)=aᵀx equals (1/2)||AᵀUᵀ a||². If the collapse is the Gaussian OU generated by this constant coefficient form (in particular for strong lifts), its spectral gap equals δ²/2 where δ=min_{||a||=1}||AᵀUᵀa||. Indeed the lift formula on smooth arbitrary f identifies the base Dirichlet form with (1/2)∫∇fᵀUA AᵀUᵀ∇f dγ_m, and the Hermite diagonalization of its symmetric coefficient matrix gives first eigenvalue δ²/2. Alternatively the same expression gives an upper bound on gap of a general weak collapse from linear tests, but we do not assert the present rate bound for non-Gaussian or weak nonstandard form extensions. For strong Gaussian lift δ>0 by invertibility of A.

Set B=−A, accretive and positive stable, with g_*=min Re spectrum B>0. As above the full OU spectral gap equals g_* by finite first chaos and matrix exponential bound, independent of drift normality. For the following elementary estimate, B^-1 is accretive because its symmetric part is B^{-*} (B+B*) B^-1/2≥0. In a complex unitary Schur basis B^-1 is upper triangular T with diagonal λ_j satisfying |λ_j|≤1/g_* (since λ_j reciprocal of eigenvalues of B). H=(T+T*)/2≥0 gives |T_ij|≤2sqrt(Re λ_i Re λ_j)≤2/g_* for i<j by 2×2 minors. Therefore

    ||B^-1||≤||T||F≤sqrt(2n²−n)/g_*.

As Uᵀ is isometric, δ≥1/||B^-1||. Consequently every such strong Gaussian projection lift satisfies

    gap(Lhat)/√(2 gap(L)) = g_*/δ ≤ sqrt(2n²−n).

Our rank-one family has ratio cot(π/(2n))~2n/π at the same fixed scalar base, proving sharp linear dimensional order, though not claiming the exact best dimensional constant. This elementary comparison is a useful additional restricted statement, not a proposed nonlinear bound.

## 7. Scope

The negative answer applies to the unrestricted rate-only question of Remark12(ii), whose source only imposes second-order lift identities. The fiber dimension grows and the drift/noise coefficients are allowed to depend on n. The base diffusion itself is fixed, all individual lifts are finite-dimensional genuine Gaussian diffusions and satisfy the stronger domain equality, and no hidden time-renormalization changes the base. If a separate dimension-dependent or structural condition (e.g. specific nearest-neighbor GLE, uniformly bounded coefficients, or a comparable delay) is imposed, no universal negative claim made outside the stated construction. Prior Gaussian OU spectral identity and n=2,3 benchmarks explicitly credited. Two independent internal cold mathematical and source audits passed.