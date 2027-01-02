# Exact Fourier observability for transverse finite-measure damping, and arbitrarily slow strong stabilization

2 January 2027 — proof manuscript.

## Abstract

For any nonzero finite positive measure μ on the circle, including atomic and singular continuous measures, we characterize exact invertibility and bounded uniform-in-spectral-offset inverse norms for the stationary pencil with damping iλμ. A fixed nonzero damping parameter has a finite supremum of inverse norms over the real offset if and only if the even Fourier coefficients are uniformly separated from the total mass: inf_{k≥1}(μ(T)−|μ̂(2k)|)>0. We give quantitative upper estimates in terms of the weak Fourier Gram eigenvalue at the nearest free oscillation frequency, and matching two-dimensional Schur estimates near high free eigenvalues. On compact transverse products these imply polynomial wave decay when the Fourier Gram has a polynomial lower bound; in the nonatomic case subquadratic inverse Gram growth excludes saturation of the linear stationary scale. Conversely we construct a single singular continuous damping measure whose wave semigroup is strongly stable but has graph-domain regularized energy decay slower along a subsequence than any arbitrarily prescribed decaying function. More strongly, at any fixed positive mass this is a Baire-generic property of full-support singular continuous measures for every member of a prescribed countable family of decaying rates. The abstract positive compact measure-form stabilization criterion of Christianson–Schenck–Taylor is credited; our new statements concern exact uniform offset bounds, arithmetic rates, and fixed singular-measure quasimodes.

## 1. Statements

Let T=R/(2πZ), L=2π, and μ be any finite nonzero positive Borel measure, of mass m=μ(T). It may have atoms. For real λ and E define P_{λ,E} on L²(T,dx) by the weak form on H¹(T),

    p(u,v)=∫(u' overline(v')−E u overline(v)) dx
                               + iλ∫u overline(v)dμ.

Its operator domain consists exactly of those u∈H¹ for which this distribution is in L². Write

    μ̂(n)=∫e^{−inx}dμ(x),
    h_k = (m−|μ̂(2k)|)/L       (k≥1).

The Gram of the two free normalized plane waves e^{±ikx}/√L in L²(μ) has eigenvalues h_k and H_k=(m+|μ̂(2k)|)/L. In particular 0≤h_k≤m/L, and H_k≥m/L.

Theorem 1.
(a) For λ≠0 and E∈R, P_{λ,E} is invertible except precisely when E=k² for some positive integer k with h_k=0. It is singular at those offsets for every λ≠0. Thus each real offset is invertible exactly when every h_k>0.
(b) For E≥1 put K=√E and let k≥1 be a nearest integer to K (arbitrary choice in a tie). For λ>0 and every normalized u in its operator domain,

    ||P_{λ,E}u||₂ ≥ c_m h_k min{K²/λ, λ},                     (1)

where c_m>0 depends only on the mass and circle length. If h_1>0, there is also a fixed profile constant c_μ>0 such that for −1≤E≤1,

    ||P_{λ,E}u||₂ ≥ c_μ min{1/λ,λ}.                           (2)

For E<−1 the coercive lower |E| holds.
(c) For any k with h_k>0, and λ>0 with k≥λ, one has

    ||P_{λ,k²}^{−1}|| ≥ c_m/(λ h_k).                            (3)

Together with (1) this gives comparable order (λ h_k)^{-1} throughout k≥λ, with constants depending only on m. If h_k=0 the corresponding exact homogeneous free mode has zero residual.
(d) Defining an inverse norm to be infinite at a noninvertible offset, for any fixed λ≠0,

    sup_{E∈R} ||P_{λ,E}^{−1}|| <∞
              if and only if inf_{k≥1} h_k >0.                (4)

The condition is independent of the nonzero fixed λ.

Corollary 2. For every closed connected compact transverse factor Y and X=T×Y with damping form B defined by μ⊗dV_Y, the stationary operators and natural quotient energy generator are invertible on the real nonzero/imaginary frequencies, respectively, if all h_k>0. Suppose (h_k≥c k^{-r}) for every k≥1, for some r≥0. Then

    ||P_X(λ)^{-1}||=O(|λ|^{max{1,r−1}}), 
    ||e^{tA}A^{-1}||=O(t^{-1/(1+max{1,r−1})}).                (5)

The wave estimate is on graph-domain energy, with static displacement removed. If μ is nonatomic and r<2, (5)'s stationary endpoint improves to o(|λ|); the conclusion about time decay remains the stated O power. This applies in particular to nonatomic measures with positive uniform even-Fourier gap, which include many genuinely singular measures. For absolute-continuous L^p profiles the stronger powers in [L27] still apply.

Theorem 3 (arbitrary slow decay at strong stability). Fix any positive function b(t)→0 as t→∞ and any prescribed mass m>0. There is a fixed, compactly supported, singular continuous measure μ on T of that total mass so that for every closed connected compact transverse factor Y, the contraction semigroup on the quotient energy space of T×Y is strongly stable, but

    limsup_{t→∞} ||e^{tA}A^{-1}||/b(t) = +∞.                  (6)

In particular the same conclusion as strong stability can coexist with the failure of every polynomial regularized decay bound, by a suitable choice of b. This construction asserts no lower bound for all times. It uses one fixed μ, not a μ depending on the quasimode index or time, and its singular-domain residual is in L² exactly.

Theorem 4 (generic full-support arbitrarily slow decay). Fix m>0 and any countable family of positive functions b_i(t)→0. In the compact metrizable space of measures of mass m on T with the weak topology, a residual set consists of singular continuous measures of full support for which on every closed connected compact transverse product the wave generator is strongly stable and (6) holds for every b_i. The times can be chosen from one sequence that works for every fixed i after its index appears. No assertion is made for all uncountably many possible rates at once.

We make no claim that positive Fourier lower bounds alone describe exact polynomial rates in every regime; Frostman restrictions and gap trapping can sharpen the upper (5), as in [F27]. The exact equivalence here is the uniform-in-all-offset fixed-λ criterion (4).

## 2. Forms, exact zero obstruction, and elementary Fourier Gram

Multiplication by μ is compact H¹(T)→H⁻¹(T) via compact embedding of H¹ in C(T) and the bound by m||u||∞||v||∞. The weak pencil is Fredholm index zero, as a compact perturbation of −∂²+1. Its L²-domain kernel is also the weak kernel.

If P u=0 and λ≠0, the imaginary part of the weak form implies ∫|u|²dμ=0 and therefore uμ=0. Thus the exact homogeneous free equation −u''=E u holds on the whole circle. The only nonzero free periodic solutions are a constant for E=0 or the span of e^{±ikx} for positive integer k and E=k². A nonzero constant cannot have μ-norm zero since m>0. In the latter span, the Hermitian Gram matrix in normalized basis is

    (1/L) [ m, μ̂(2k); conjugate(μ̂(2k)), m ]

up to the convention of which basis vector is first. Its eigenvalues are precisely h_k and H_k. Hence the weak kernel is trivial except precisely as in (a), and an actual smooth free nullvector annihilating μ proves singularity there. Fredholm gives all inverse assertions including the form inverse V′→V. In particular any non-atomic nonzero measure has h_k>0 for each k, since a nonzero free function has only a finite zero set (a finite measure assigning positive mass to no finite set cannot vanish on all but its zeros).

The observation obstruction for strong stability in this general compact measure form framework is already known [CST25, Theorem3 in arXiv version, Theorem4 in publisher version]. Here it is calculated explicitly and used for uniform offset bounds, not claimed as a new qualitative obstruction.

## 3. Quantitative comparison with high-frequency free oscillations

Let λ>0, E≥−1, normalize ||u||₂=1, and set f=P u, F=||f||₂, D=λ∫|u|²dμ. In all cases

    0≤D≤F,     ||u'||₂²=E+Re⟨f,u⟩.                           (7)

For E<−1 this gives coercivity. For E≥1 let K=√E. If F≤K, the state Y=(u,u'/K) has 1≤||Y||²_{L²}≤3. The distribution u''=iλ uμ−(Eu+f)dx is a finite measure, so u' has a BV representative (locally a constant plus cumulative of the measure). It can have jumps exactly at atoms of μ, with jump iλu(x)μ({x}); take right-continuous representatives. The function u belongs to H¹ with continuous representative and is absolutely continuous; its a.e. derivative is this BV function. Select a base point not an atom at which |Y(0)|≤C_L, possible by the upper L² bound. A non-atomic coordinate cut makes Y periodic across the chosen endpoint. Translation changes μ̂ by a phase only, not h_k, and leaves m unchanged.

For S_q(x)=exp(x[0,K;−E/K,0]) the free matrix is a rotation on C². The right-continuous BV vector Z=S_q(−x)Y has exact distribution derivative

    dZ = S_q(−x)(0,(iλ u dμ−f dx)/K).

The smooth/BV product rule follows directly by integration against smooth tests or from distribution differentiation; it is valid including jumps, without assuming continuity of u'. Consequently

    sup_{x∈[0,L]} |Z(x)−Z(0)|
       ≤ (λ∫|u|dμ + √L F)/K
       ≤ (√(λm F)+√L F)/K =: e.                             (8)

Here Cauchy-Schwarz in μ and (7) were used. We use e merely as an explicit nonnegative error bound. If e is sufficiently small (absolute threshold), then the L² lower for Y and its uniform proximity to the free solution imply |Y(0)|≥L^{-1/2}−e≥1/(2√L). By periodic endpoint Y(L)=Y(0),

    |(S_q(L)−I)Y(0)|≤ e.

For the Euclidean rotation with angle K L, the squared norm of (S_q(L)−I)z is exactly 4 sin²(KL/2)|z|² even for complex z (adjoint multiplication yields a scalar identity). Thus |sin(π K)|≤C_L e. For nearest integer k (K≥1), |K−k|≤1/2, and the sine lower bound on that interval gives |K−k|≤C_L e. The two rotation matrices S_q(x), S_k(x) differ in norm by at most L|K−k|, uniformly on the circle. Hence for the first components,

    ||u−v_k||∞ ≤ C_L e, 
    v_k(x)=cos(kx)Y_1(0)+sin(kx)Y_2(0).                       (9)

The chosen base point bounds Y(0) above, and its lower bound gives

    ||v_k||_{L²(dx)}² = (L/2)|Y(0)|² ≥ c_L>0.

By the Gram eigenvalue h_k, ||v_k||_{L²(μ)}≥c_L√h_k. By (9), the L²(μ) error is at most C_L√m e.

Choose a small c_m′>0 depending only on m,L so that whenever e≤c_m′√h_k, the preceding absolute smallness hypotheses hold (h_k≤m/L) and the error is at most half c_L√h_k. Then

    ||u||²_{L²(μ)} ≥ c_L h_k,    F≥D≥c_L λ h_k.             (10)

If e>c_m′√h_k, at least one of the two nonnegative summands in (8) is >half the threshold, so

    F ≥ c_m min{K² h_k/λ, K√h_k }.

Since h_k≤m/L, we have

    min{K² h_k/λ, λ h_k} ≤ K h_k ≤ C_m K√h_k.

This minimum is also bounded by C_m K. Thus both the case F>K omitted initially and the larger-error alternative imply (1) after changing c_m. Equation (10) handles the remaining case. If h_k=0 the stated bound is trivial. No bound on the number of atoms, support location, or measure concentration was used.

### Bounded offsets

For −1≤E≤1 set K=1 and use B_E=[0,1;−E,0], whose exponentials on [0,L] and inverses are uniformly bounded. The BV calculation gives the same approximation uniformly with error at most C(√(λmF)+F). If F≤1, the normalized Y obeys the same upper/lower L² bounds and a non-atomic base point with bounded value; for small error its initial norm is bounded below by a fixed positive constant, because of the uniform free matrix bound and L² lower.

Assume h_1>0. Consider the continuous function of E∈[-1,1] and z∈C² with |z|=1,

    G(E,z)= |(S_E(L)−I)z|² + ∫|π_1 S_E(x) z|² dμ(x),

where π_1 selects the first component. It is continuous by dominated convergence and compactness of the parameter set. Its minimum is strictly positive: if zero, the free solution periodic with first component u would vanish μ-a.e.; this is impossible for E in this interval by §2, since at E=0 a nonzero constant cannot vanish, at E=1 the Gram h_1>0, and no other E permits a nonzero periodic free solution. (The first component cannot be identically zero with nonzero initial state.)

For this bounded-offset argument choose the origin once and for all to be a non-atom of the fixed measure, instead of the variable base point of the high-frequency proof. This requires no upper hypothesis on the initial state: if the global interaction error is small, the L² upper and lower bounds for Y and the uniform free matrix estimates give uniform upper and positive lower bounds on |Y(0)|. The periodicity residual at that fixed cut is bounded by the same global error. Thus the compact positive minimum G applies to the normalized initial state with the fixed measure, without any continuity assumption for translations across atoms.

If the global error is small enough (profile-dependent), then periodicity and the bound for G imply that the free first component has μ-norm bounded below by a positive constant; its uniform difference from u is also small. Thus D≥c_μ λ. If the global error is larger than this threshold, its bound C(√(λmF)+F) implies F≥c_μ min(1/λ,1), and if F>1 the same bound holds trivially. Since min(1/λ,λ)≤min(1/λ,1) for λ>0, (2) follows upon combining all cases. All estimates for negative λ follow by conjugation.

## 4. Exact high-resonant lower bound and uniform-offset equivalence

We use the reduced Green and two-mode correction proved in [F27, Lemma4 and §6], also recalled here with arbitrary λ. For integer k≥1, let Q_k be complement of the orthogonal projection P_k onto the two free modes. The periodic reduced free inverse G_k has kernel g_k(x−y)=Q_k[x sin(kx)/(Lk)] on [0,L], translated periodically. This distribution solves (−∂²−k²)g_k=δ_0−(2/L)cos(kx): the interior forcing comes from differentiating x sin(kx) twice, the derivative jump across the identified endpoint is −1, and subtracting its free components preserves the equation. It is real even by uniqueness of the Q_k solution and reflection. It has sup norm ≤C/k and bounded H¹ norm, so for any finite complex measure ν its convolution is H¹, lies in Q_k, and solves (−∂²−k²)G_kν=Q_kν exactly. 

Let C_k:P_k L²(dx)→L²(μ) be restriction and B_k:L²(μ)→L²(μ) the real symmetric kernel g_k restricted to μ×μ. Its norm ≤C m/k by Schur. Since B_k is selfadjoint, T=(I+iλ B_k)^{-1} is a contraction and its Hermitian real part is

    Re T=(I+λ² B_k²)^{-1}≥ (1+(C m λ/k)²)^{-1} I.

For k≥λ the last coefficient is bounded below by c_m>0, with no smallness restriction on the mass. For any free φ set

    U(φ)=φ−iλ G_k((T C_k φ)μ).
    
Its restriction to μ equals T C_kφ by the integral equation, and its free projection is φ. Thus its exact distribution residual lies in L²:

    (−∂²−k²+iλμ)U(φ)=iλ P_k((T C_k φ)μ)
                             =M φ,  M=iλ C_k* T C_k.

Choose Gram orthonormal eigenvectors φ_−,φ_+ with eigenvalues h_k,H_k. All entries obey |M_{ij}|≤λ√(h_i h_j), while |M_{++}|≥c_m λ H_k by the displayed Hermitian real-part bound. For φ=φ_−−(M_{+−}/M_{++})φ_+, the plus row vanishes, minus row is O(λ h_k), and ||U(φ)||₂≥||φ||₂≥1. The normalized output is therefore in the true operator domain with residual ≤C_m λ h_k. This proves (3), including arbitrary fixed λ and k≥λ. In the h_k=0 case the free nullvector is exact.

Suppose inf h_k>0. Every pencil is invertible, (1) gives a uniform positive lower for E≥1 at the fixed λ because K≥1, (2) handles [−1,1], and the negative offsets are coercive. Thus the supremum is finite. Conversely if some h_k=0 an offset is singular. Otherwise if inf h_k=0, there exist k_j→∞ with h_{k_j}→0 (all individual h_k are positive and every finite set has positive minimum); (3) applies for all sufficiently large j at the fixed λ to yield unbounded inverse norms. This proves (4) for every nonzero λ.

## 5. Product consequences and fixed atomless endpoint

On X=T×Y we use the same natural form and quotient energy generator as [F27, §3]. Briefly every H¹(X) function admits a continuous representative x→L²(Y) satisfying

    sup_x ||u(x)||²_{L²(Y)}≤C(||u||²_{L²(X)}+||u||_{L²(X)}||∂_x u||_{L²(X)}).

The trace into L²(μ;L²(Y)) is compact by this bound and Rellich, whether μ has atoms or not. Therefore its form B is compact V→V′ and the compact measure-form generator construction applies. For any transverse Laplacian eigenvalue ν∈[0,∞), the product stationary coefficient has scalar offset E=λ²−ν. If every h_k>0, the scalar pencils are injective and all nonzero-frequency product pencils are invertible weakly by Fredholm. Parseval gives the inverse estimate on L². The quotient wave generator

    A([u],v)=([v],Δu−Bv),   
    D(A)={u,v∈H¹, Δu−Bv∈L²}

is maximally dissipative by the coercive weak solve (I−A), as proved in [F27], and zero belongs to its resolvent by the mean equation choosing v=−f+c. At λ≠0 the exact resolvent uses u=f/(iλ)+w, v=iλw, w=P_X(λ)^{-1}(g+Δf/(iλ)); the Sobolev comparison in [F27, §3] gives

    |λ| ||P_X(λ)^{-1}|| ≤ ||(iλ−A)^{-1}||
                ≤ C |λ| max(1,||P_X(λ)^{-1}||),       |λ|≥1.

Hence a stationary upper power γ≥0 gives energy regularized power 1/(1+γ) by Borichev–Tomilov; all domain and inverse details apply unchanged to atomic μ because the trace compactness proof did not use nonatomicity.

Assume h_k≥c k^{-r}. For E≥1 with K≤λ and nearest k we have k≤K+1/2≤(3/2)K, so (1) gives

    F≥ c′ K^{2−r}/λ.

Minimizing over 1≤K≤λ gives F≥c′ min{1/λ, λ^{1−r}}. The other offsets are covered by (2) and negative coercivity. This proves the stationary part of (5) and the stated energy consequence.

Suppose now μ is nonatomic, r<2, but there is a sequence of λ_j→∞, E_j≤λ_j² and normalized u_j with F_j≤C/λ_j. Negative E<−1 are excluded by coercivity. For E_j≥1 the bound F_j λ_j≥c K_j^{2−r} and r<2 force K_j bounded. Thus K_j stays bounded in all cases. In particular the distribution u_j'' is a nonatomic finite measure plus an L¹ density, so u′_j is continuous BV.

The first-excursion argument of [F27, §2] applied with K bounded yields that, before the first exit of the free interaction vector, the ε-sublevel set is covered by at most a fixed number N of intervals of length ≤Cε (uniform in j, since K_j≥1). Define

    ω(h)=sup{μ(I): I an interval of length ≤h}.

For a fixed nonatomic finite μ on a compact circle, ω(h)→0 as h↓0. Indeed if intervals of lengths→0 had masses bounded below, a convergent subsequence of their centers would imply positive mass of the limit point by continuity from above. Thus before the exit, the damping mass of the small set is at most N ω(Cε), and

    ∫|u_j| dμ ≤ ε N ω(Cε) + D_j/(λ_j ε).

Choose ε=A/λ_j with A large but fixed to make C F_j/(K_j ε)≤C′/A less than δ/4, where δ is the absolute excursion threshold of [F27]. The other forcing terms in its integral variation bound are bounded by C A N ω(CA/λ_j)+C F_j, which tend to zero for this fixed A. Therefore no first exit occurs for all sufficiently large j. We now have the stated sublevel cover on the full circle. Choose a fixed observation level ε_0>0 sufficiently small that N ω(C ε_0)≤m/2. Then D_j≥λ_j (m/2) ε_0², contradicting D_j≤F_j≤C/λ_j. This excludes saturation and proves o(λ) for the offset supremum restricted to E≤λ², hence for the product.

The same little-o proof applies to all real offsets when the uniform Fourier gap holds: for E≥1, if K≥λ the bound is F≥cλ, excluding all normalized F=O(1/λ) quasimodes; if K≤λ the preceding bounded K argument applies. The finite-dimensional small-level reasoning remains valid for singular continuous μ without any Frostman power.

## 6. Arbitrarily slow regularized decay with one compactly supported singular continuous measure

Let b(t)>0 with b(t)→0. We construct nested intervals as in [F27, §5] but without a Frostman dimension requirement. Choose a fixed short parent interval J_0⊂(0,π), and then choose successive integers k_j growing sufficiently fast that within the middle half of every parent at stage j−1 there are at least two distinct points of the lattice πZ/k_j. All parents at each level have equal positive length, so this is possible; require k_j→∞. Select exactly two such points in every parent, and give two equal-mass closed child intervals centered there a common length ℓ_j>0. Choose ℓ_j small enough that all children lie strictly in their parents, remain disjoint with separations >5ℓ_j, and ℓ_j<2^{−2j}. There is no lower restriction on ℓ_j. The product probability of the two choices at every step gives a measure μ_0 supported on the nested intersection; each interval has probability 2^{-j}, so it is nonatomic, and its support has zero Lebesgue measure because 2^jℓ_j→0. It is compactly supported in J_0.

Take μ=m μ_0 for the arbitrary fixed prescribed mass m>0. At every k_j, all support is within ℓ_j of zeros of sin(k_j x); thus

    h_{k_j}≤C m (k_j ℓ_j)².                                 (11)

All individual h_k are nevertheless strictly positive because of nonatomicity. We can prescribe how small the upper bound in (11) shall be after choosing k_j: no later stages enlarge any existing interval, so the measure at the end retains the required bound.

We now choose lengths in terms of b. For each chosen k_j select a time t_j≥j large enough that b(t_j) ≤1/(j² k_j), using the hypothesis b(t)→0. Require in addition

    C_* m (k_j ℓ_j)² t_j ≤ 1/100,

where C_* is the mass-dependent constant from the normalized scalar residual in §4. This is compatible with all previous strict upper restrictions on ℓ_j. The construction is therefore a fixed measure with h_{k_j}≤C m(k_jℓ_j)².

Apply §4 at λ=k_j, valid for the same prescribed mass for every j. We obtain u_j∈D(P_{k_j,k_j²}), ||u_j||₂=1 and ||f_j||=||P_{k_j,k_j²}u_j||≤C_* k_j h_{k_j}, where C_* depends only on the prescribed mass and circle. Extend via the normalized constant transverse mode to X, retaining all residual/domain statements. Form an energy vector

    x_j = ([u_j], i k_j u_j)/k_j.

It belongs to the graph domain D(A): the first component has H¹ representative, the second is H¹, and Δu_j−i k_j B u_j= −k_j² u_j−f_j∈H follows from the stationary equation. By the real identity,

    ||∇u_j||²=k_j²+Re⟨f_j,u_j⟩,

so ||x_j||_ℋ² = ||∇u_j||²/k_j²+1 is bounded above by a fixed constant and bounded below by 1. Moreover

    (i k_j−A)x_j=(0,f_j)/k_j,

so its norm is at most C_* h_{k_j}. In particular ||A x_j||≤C k_j for a fixed C_m independent of j. By decreasing ℓ_j at selection we ensured t_j||(ik_j−A)x_j||≤1/4 for every j (enlarging constants in the selection condition if needed).

The contraction Duhamel identity for graph-domain vectors gives

    ||e^{t_j A} x_j − e^{i k_j t_j} x_j||
              ≤ t_j ||(A−i k_j)x_j|| ≤1/4.
    
Hence ||e^{t_j A}x_j||≥3/4. Since A is invertible, take data y_j=A x_j to conclude

    ||e^{t_j A} A^{-1}|| ≥ (3/4)/||A x_j|| ≥ c/k_j.

The choice of b(t_j) proves (6) because the ratio is at least c j². No choice after the measure is fixed was used in these lower bounds.

To check strong stability, every h_k>0 as noted; thus the quotient A has iR in its resolvent set by §5. A bounded strongly continuous semigroup on a Hilbert space with empty imaginary-axis spectrum is strongly stable by the standard Arendt–Batty–Lyubich–Vũ theorem (the spectral intersection is countable and there are no imaginary-axis adjoint eigenvalues, since these frequencies are in the resolvent). Equivalently use the known qualitative measure framework [CST25], here after removing static constants. This verifies genuine strong stability despite arbitrary slow graph-domain decay along a subsequence. For example choosing b(t)=1/log(e+t) excludes every polynomial upper decay rate, because it tends to zero more slowly than any positive power. The result does not guarantee a rate lower bound at every time or for every initial vector.

## 7. Baire generic full-support arbitrarily slow stability

We prove Theorem 4. Work first in the space P(T) of probability measures with the weak topology (integration of continuous functions). The circle is compact metrizable, so P(T) is compact metrizable and is a Baire space. Multiplication by any fixed positive mass m is a homeomorphism onto the space of measures of that mass.

First, a residual subset of P(T) consists of nonatomic, singular measures with full support. Here are the separate elementary arguments.

* For every nonempty member O of a countable basis of open intervals, the condition μ_0(O)>0 is open by the weak lower semicontinuity of mass of an open set. It is dense by mixing any probability with an arbitrarily small positive amount of normalized Lebesgue measure. Intersect these countably many open dense sets to obtain full support.
* For each integer n≥1, the set of probabilities having an atom of mass at least 1/n is closed: if μ_j→μ_0 weakly and μ_j has such an atom at x_j, choose a convergent subsequence x_j→x. For any closed radius-r ball about x, eventually the atom lies there. The weak upper semicontinuity of closed-set mass implies μ_0 of the ball is at least 1/n. Let r↓0 to get μ_0({x})≥1/n. The complement is dense since atomless probabilities are weak dense (smooth convolution with positive-width approximate identities, or approximating atoms by short interval distributions). Their intersection is exactly nonatomicity.
* For each n≥1 take the union over open sets U⊂T with Lebesgue measure less than 2^{−n} of the open conditions μ_0(U)>1−2^{−n}. This union is open and dense: finitely supported probabilities are weak dense and are included via tiny open neighborhoods of their finite support. For a probability in the intersection choose such U_n. Since Σ Leb(U_n)<∞, the set limsup U_n has zero Lebesgue measure. Since Σ μ_0(T−U_n)<∞, elementary summability of tail union masses gives μ_0(liminf U_n)=1. Thus μ_0 is singular.

Now let δ_k>0 be any prescribed sequence of positive numbers. Define h_k for m μ_0 as above. This is a continuous function of μ_0 because e^{−2ikx} is continuous. For each N, the union over k≥N of {h_k<δ_k} is open and dense. To see density, take any probability and map every point of the circle to a nearest lattice point of πZ/k (with a deterministic measurable choice for ties). This gives a probability supported on that lattice. The map moves each point a distance ≤π/(2k), so the pushforward approaches the given probability weakly as k→∞ by uniform continuity of every continuous test. On the lattice e^{−2ikx}=1, so h_k=0 exactly. Thus every weak neighborhood contains a member of the union. The intersection over N is residual, and each of its members has arbitrarily large indices with h_k<δ_k.

Fix the countable family b_i tending to zero. For each positive integer k choose t_k≥k such that

    b_i(t_k) ≤ k^{−2}             for all 1≤i≤k.

This is possible by the finite intersection of the tail conditions for the first k functions. Set δ_k=t_k^{−2}, for example. Intersect the above Fourier residual set with the full-support, singular and nonatomic residual sets. For every μ=m μ_0 in this resulting residual set, all individual h_k are strictly positive by nonatomicity, so the generator on any indicated product is strongly stable as in §6. There are k_j→∞ with h_{k_j}<t_{k_j}^{−2}. Apply the exact measure-domain Schur correction at λ=k_j from §4, now for the arbitrary prescribed mass m. Its normalized energy vector as in §6 has norm at least 1, graph image norm ≤C_m k_j, and residual norm ≤C_m h_{k_j}. At time t_{k_j} the Duhamel error is at most C_m/t_{k_j}→0. Hence

    ||e^{t_{k_j} A}A^{−1}|| ≥ c_m/k_j

for all sufficiently large j. For each fixed i, eventually k_j≥i, and the ratio to b_i(t_{k_j}) is at least c_m k_j→∞. The same constant-transverse-mode quasimode and same times apply to every compact closed connected Y (using its normalized constant mode); the quotient strong stability was proved for each such product. This proves Theorem 4.

We stress the precise quantifier: for each fixed countable family of rates one obtains a residual set, not a uniform residual set simultaneously dominating every possible rate including ones adaptively chosen from the resulting measure's own norm. The generic measures have dense support, so the arbitrary slow behavior does not arise simply from a missing open damping interval. It is arithmetic concentration of their mass near infinitely fine oscillatory nodes.

## 8. References and exact scope

[CST25] H. Christianson, E. Schenck, M. Taylor, *Wave Decay with Singular Damping*, arXiv:2503.04917, actual primary https://arxiv.org/html/2503.04917v1 and publisher DOI 10.1177/09217134261469835. Their Theorem1 compact measure form and Theorem3 (publisher Theorem4) strong stabilization spectral criterion are credited, and their exponential theorem concerns general spectral resolvent conditions rather than the explicit circle Fourier criterion here.

[F27] *A sharp dimension-dependent decay law for transverse Frostman measure damping: a localization–arithmetic phase transition*, same date; immutable parent: https://github.com/blakestone-x/math/blob/2a4c6eff4c07200e1f87d6a0da2d5dd0a5a7200e/Analysis/ChristiansonSchenckTaylor-KleinhenzWang-FrostmanTransverseMeasureDamping-SharpDimensionDependentWaveDecay-ArithmeticPhaseTransition-20270102/proof.md . Its exact reduced Green function and Schur mechanism are used in §4, and form/energy construction in §5. The present main theorem (4) includes atomic measures and arbitrary singular continuous measures without any Frostman power; the inverse-rate construction differs from its prescribed positive-dimension construction.

[B27] Bounded profile companion, immutable https://github.com/blakestone-x/math/blob/e7da7b0e79a61a80b12fe4f4a5653bb3fdb00d25/Analysis/Kleinhenz-Deng-ArbitraryBoundedTransverseDamping-UniformSquareRootResolvent-UndampedGapSaturationQuantization-20270102/proof.md.

[L27] Finite-p integrable profile companion, same date, immutable https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Analysis/KleinhenzWang-Deng-ArbitraryIntegrableTransverseDamping-SharpLpUniformResolvent-FixedProfileLittleO-20270102/proof.md . Exact fixed profile little-o for all finite p using integral absolute continuity.

[KW26] P. Kleinhenz, R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE 12(1), 6 (2026), DOI 10.1007/s40818-025-00230-2. Earlier normally L^p damping semigroup and Sobolev comparison credited.

[BT10] A. Borichev, Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347 (2010), 455–478.

[AB88] W. Arendt, C. J. K. Batty, *Tauberian theorems and stability of one-parameter semigroups*, Trans. AMS 306 (1988), 837–852; Y. I. Lyubich, V. Q. Vũ, *Asymptotic stability of linear differential equations in Banach spaces*, Studia Math. 88 (1988), 37–42. Standard strong stability theorem credited.

Classical finite-point damping and observation involve Diophantine sampling. See A. Y. Khapalov, *Interior point control and observation for the wave equation*, Abstract and Applied Analysis 1(2), 219–236 (1996), DOI 10.1155/S1085337596000115, actual publisher PDF §3 on point observation and strategic points; S. Jaffard, M. Tucsnak, E. Zuazua, *Singular internal stabilization of the wave equation*, J. Differential Equations (1998), DOI 10.1006/JDEQ.1997.3385, nonlinear concentrated point/curve damping with strong stabilization under geometric/arithmetic conditions. We fully credit that antecedent and do not assert a first point-damping theory. The new scope is the exact all-offset criterion and quantitative comparison for arbitrary transverse finite measures, together with fixed and generic singular continuous arbitrary-slow graph-domain decay.

Three independent cold mathematical reconstructions (research director, prior-art reviewer, discovery reviewer) accepted the complete proof and the Baire generic/arbitrary-mass Schur delta. Fresh WRS (14,045) and AIRR (5,391) normalized topic and independent statement-level searches found no exact arbitrary finite-measure all-offset even-Fourier criterion or generic full-support singular continuous graph-domain arbitrary-slow construction. Focused current direct searches identified CST's actual qualitative and uniform-resolvent framework, classical concentrated point control/observation, general nonlocal rank-one damping, and nonlinear saturation, but no exact matching theorem; the prior frameworks are credited above. No arbitrary multidimensional nontransverse claim is made.