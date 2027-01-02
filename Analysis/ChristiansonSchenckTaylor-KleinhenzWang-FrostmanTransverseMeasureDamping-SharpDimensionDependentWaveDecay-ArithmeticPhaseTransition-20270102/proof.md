# A sharp dimension-dependent decay law for transverse Frostman measure damping: a localization–arithmetic phase transition

2 January 2027 — proof manuscript.

## Abstract

For any finite nonzero nonnegative measure μ on the circle satisfying the Frostman upper interval bound μ(I)≤A|I|^s with 0<s≤1, we determine the sharp universal polynomial exponent of the stationary damped-wave resolvent on compact transverse products. It is

    γ(s)=max{1/(1+s), 2/s−3}.

Thus the energy-square-root decay exponent on the energy generator domain is 1/(1+γ(s)). The transition at s=(√7−1)/3 separates two genuinely different obstructions: strong damping near a spatial gap, and high longitudinal frequencies simultaneously nearly vanishing on a singular support. The first contribution comes from a complex-ODE first-excursion bound with fractal small-level mass, and is sharp by known power-singular strip dampings. The second contribution is achieved in exponent by explicit nested lattice Cantor measures saturating the Frostman restriction on Fourier concentration, together with an exact reduced free Green function and two-dimensional Schur elimination giving stationary quasimodes in the correct measure-perturbed operator domain. In particular a positive Frostman dimension alone does not give a uniform t^{-1/2} energy bound. We credit the earlier abstract measure-valued damping and strong-stability results of Christianson–Schenck–Taylor, and the exact singular-strip rate results of Kleinhenz–Wang. The result here is restricted to transverse measure damping, not general multidimensional fractal damping.

## 1. Precise statements

Let T=R/(2πZ), with unnormalized Lebesgue measure and length L=2π. Let μ be a finite positive nonzero Borel measure. Assume

    μ(I)≤A |I|^s  for every circle interval I,     0<s≤1,      (1)

where m=μ(T)>0. In particular μ has no atoms. We refer to s as the certified Frostman exponent, not necessarily the exact dimension of its support. Use the natural form pencil P_{λ,E} on L²(T) defined by

    p_{λ,E}(u,v) = ∫_T(u' overline(v')−E u overline(v)) dx
                              + iλ ∫_T u overline(v) dμ,
    D(P_{λ,E}) = {u∈H¹(T): −u''−Eu + iλuμ∈L² in distributions}.
                                                                    (2)

All forms and operator domains are in the indicated weak sense. For λ≥1, E≥−1 write K=max(1,√E_+).

Theorem 1. For constants c>0 depending only on s,A,m and the fixed circle, every u in (2) satisfies

    ||P_{λ,E}u||₂ ≥ c min{ K, 
                          K^{(1+2s)/(1+s)} λ^{−1/(1+s)},
                          λ K^{−2(1−s)/s} } ||u||₂.            (3)

For E<−1 the lower bound |E| ||u||₂ holds. The pencil is invertible for all E∈R and λ≠0. For λ≥1, restrict the spectral offset to E≤λ²; then

    sup_{E≤λ²} ||P_{λ,E}^{−1}|| ≤ C λ^{γ(s)},
       γ(s)=max{1/(1+s), 2/s−3}.                              (4)

In particular the constants are uniform over all profiles with fixed s, bounded A and positive lower bound m.

The bound (4) only asserts uniformity over E≤λ², which is the exact range needed for a transverse compact product. For singular μ with poor Fourier observability one cannot generally take a supremum over all E at a fixed λ.

Corollary 2. Let Y be any connected compact smooth Riemannian manifold without boundary and X=T×Y endowed with the product metric. Replace scalar multiplication by a density of μ by the weak form damping

    ⟨B u,v⟩= ∫_T ⟨u(x,·),v(x,·)⟩_{L²(Y)} dμ(x).

Then P_X(λ)=−Δ_X−λ²+iλB is the invertible natural form realization on L²(X) for λ≠0, and

    ||P_X(λ)^{−1}||_{L²→L²}=O(|λ|^{γ(s)}).

The energy-space contraction wave generator A with this measure damping and the static constant displacement removed has iR in its resolvent set and

    ||e^{tA} A^{−1}|| = O(⟨t⟩^{−1/(1+γ(s))}).                (5)

Its energy-space and graph domain are given in §3. The same upper result holds under standard transverse selfadjoint Neumann/Dirichlet boundary conditions, without constants in the Dirichlet quotient.

Theorem 3 (sharpness in exponent). For every fixed s∈(0,1], no smaller universal power than γ(s) in Corollary 2 can hold even on the fixed two-torus X=T², with constants allowed to depend on the profile. Nor can the energy exponent in (5) be improved to any larger universal power. This is a supremal power assertion: the lower examples need not achieve a positive finite leading coefficient at the exact endpoint. In the regime where γ(s)=1/(1+s), use known polynomially singular strip examples (or the bounded step at s=1). For the second regime we construct a fixed compactly supported singular nonatomic probability distribution (then scale its mass down by a fixed positive constant) satisfying (1) and a sequence k_j→∞ of integers such that

    ||P_X(k_j)^{-1}|| ≥ k_j^{2/s−3−o(1)}.                     (6)

The lower mechanism of (6) already uses the constant transverse mode. In fact the same construction proves (6) for every s∈(0,1), although it is only the dominant exponent below the transition. The positive solution of 1/(1+s)=2/s−3 is s=(√7−1)/3.

We do not assert a single asymptotic rate for every Frostman profile. In particular a Fourier-spread or absolutely continuous profile can decay faster than the worst class exponent. Nor do we assert a result for arbitrary singular damping with no transverse structure.

## 2. Measure form and fractal sublevel estimate

For each fixed λ,E the form (2) is closed and sectorial after a real shift. Indeed H¹(T) embeds compactly into C(T), so

    |∫u overline(v)dμ| ≤ m||u||∞||v||∞ ≤ C m||u||_{H¹}||v||_{H¹},

and multiplication by μ is compact H¹→H⁻¹. The weak pencil is a compact perturbation of the isomorphism −∂²+1, hence Fredholm index zero. For a homogeneous solution, the weak imaginary identity implies ∫|u|²dμ=0. Then uμ=0 and −u''=Eu freely on the full circle. Nonzero periodic free solutions exist only at E=k² for integers k≥0; if k=0 they are constant, and if k≥1 their zero set is finite unless identically zero. This follows directly from the two-dimensional free ODE and its analytic solutions. A nonzero nonatomic μ cannot be supported on such a set. Therefore the kernel is trivial for every λ≠0,E∈R, and Fredholm gives invertibility H¹→H⁻¹ and the L² inverse in the domain (2).

For the bound fix λ≥1, E≥−1, normalize ||u||₂=1 and put f=P_{λ,E}u, F=||f||₂, D=λ∫|u|²dμ. Weak form identities yield

    0≤D≤F,          ||u'||²= E + Re⟨f,u⟩.                    (7)

The real part gives the asserted bound for E<−1. Since u∈C(T), its distributional second derivative is the finite complex measure

    d u' = iλ u dμ − (Eu+f) dx.

Locally u' therefore has a function representative of bounded variation, obtained by taking the cumulative of that measure and adding a constant. Since μ is nonatomic it has no jumps, so this representative is continuous. The primitive u is continuously differentiable and agrees with the original Sobolev representative. These are exactly the regularity facts needed for the argument below. Absolute continuity of u' is neither assumed nor used.

If F≤K, the state Y=(u,u'/K) has 1≤∫_T |Y|²≤3 by (7), so choose the translated base point where |Y(0)|² equals its spatial average. Write

    S_E(x)=exp(x[0,K;−E/K,0]),       Z(x)=S_E(−x)Y(x).

The free matrices and their inverses obey ||S_E(±x)||≤C_0, and ||S_E(x)−S_E(y)||≤C_0 K|x−y| on [0,L], by the rotation when E≥1 and bounded matrix norm otherwise. The exact Stieltjes product rule (one factor smooth, one continuous BV) gives

    dZ = S_E(−x)(0,(iλ u dμ−f dx)/K).                         (8)

Fix a small absolute δ. On any interval [0,T] up to the first excursion |Z−Z(0)|=δ, the same elementary estimates as in [B27] give |Y|≥a_0>0 and pointwise variation ≤a_0/4 within a cell of length at most η/K for fixed small η. Partition [0,T] into O(K) such cells. In each cell containing a point p with |u(p)|≤ε≤a_0/2, choose a unit complex ζ making ζu'(p) positive real. Then throughout the cell Re(ζu')≥Ka_0/4 (including endpoints, since u' is continuous). Thus the small-modulus set in that cell lies in a single interval of length at most C ε/K: any two of its points are separated by no more than that distance, by integrating the derivative of the real part. The closed hull of all such points has that bound as well. There are O(K) cells. Apply (1) to their hulls, now rather than Lebesgue length, to obtain

    μ({|u|≤ε}∩[0,T]) ≤ C_s A K^{1−s} ε^s.                    (9)

The translated measure satisfies exactly the same Frostman property (1). This step does not replace the sparse sublevel union by one interval, which would be incorrect for large K.

Splitting at the same ε and using (7),

    ∫_[0,T] |u| dμ ≤ C_s A K^{1−s} ε^{1+s} + D/(λ ε).       (10)

Let α=1/(1+s) and set

    ε_s = η_0 min{1,(K^s/(λ A))^α},

with η_0≤min(1,a_0/2) sufficiently small. Then λ A K^{-s} ε_s^{1+s}≤η_0^{1+s}. Assume F≤γ K ε_s with small γ≤1 so F≤K. If the first exit T exists, integrate the total variation of (8) and apply (10):

    δ ≤ C_0 [ C_s η_0^{1+s} + γ + √L γ η_0 ].

Choose η_0 and γ so the right side is less than δ/2. This is a contradiction, so (9) holds on the full circle. For its observation level take

    ε_obs(K)= min{ a_0/2,
                    (m/(2 C_s A K^{1−s}))^{1/s} }.

The μ mass of the sublevel is at most m/2 by (9). Hence D≥λ (m/2) ε_obs(K)². Since m/A≤L^s, the observation level is bounded below by a positive constant depending only on m,A,s times K^{−(1−s)/s}. This proves

    F ≥ c λ K^{−2(1−s)/s}

whenever F≤γ K ε_s. Otherwise F>γ K ε_s. Expanding ε_s and absorbing A-dependent constants proves (3). If E≤λ² then K≤λ, so the first term is at least 1, the second at least λ^{−1/(1+s)}, and the last at least λ^{1−2(1−s)/s}=λ^{3−2/s}. Combining coercivity below −1 proves (4).

Negative λ follows by complex conjugation. No Fourier gap, local thickness, or regularity of the support beyond (1) was invoked.

## 3. Product form, imaginary-axis invertibility and wave transfer

The abstract framework for measure damping is earlier work of Christianson–Schenck–Taylor [CST25]; the following product details also follow by adapting the bounded and finite-p companions [B27,L27]. We record the argument explicitly because μ can be singular everywhere.

Write H=L²(X), V=H¹(X). The Hilbert-valued Sobolev bound in the x variable yields a continuous representative u:T→L²(Y), and

    sup_x ||u(x,·)||_{L²(Y)}^2
            ≤ C (||u||_H² + ||u||_H ||∂_x u||_H).              (11)

Indeed the absolutely continuous squared norm of this Hilbert-valued function has derivative bounded by 2||u(x)|| ||∂_x u(x)||; compare with a spatial mean value and apply Cauchy-Schwarz. The expression also gives a compact embedding V→C(T;L²(Y)): any bounded H¹ sequence has an L²-convergent subsequence by Rellich, and (11) on its differences yields uniform L²(Y) convergence. Thus the map J:V→L²(μ;L²(Y)) is compact. Its positive form B=J*J is compact V→V′.

The product form pencil is Fredholm index zero V→V′ by compactness of B and the usual compact embedding into H. Expand in a selfadjoint transverse Laplace eigenbasis. For weak homogeneous data, each scalar coefficient in H¹(T) solves the homogeneous circle form equation (2) with E=λ²−ν_j; scalar uniqueness above yields product injectivity, so the product V′ inverse exists. For H data, each scalar output is in the L² operator domain and its source is the corresponding coefficient of the H datum. Parseval and (4) yield the product upper bound, uniformly when the profiles have prescribed A,m,s. This holds for every λ≠0 as an invertibility claim and asymptotically for |λ|≥1 as an estimate.

For clarity the natural energy space on a connected closed product is ℋ=(V/constants)×H with norm squared ||∇u||²+||v||²; the operator is

    D(A)={([u],v): u,v∈V,  Δ_X u−B v∈H},
    A([u],v)=([v], Δ_X u−Bv).

Dissipativity follows from the weak gradient pairing, since its real energy pairing is −||Jv||². To solve (I−A)([u],v)=([f],g), select a mean-zero f representative, let u=v+f, solve (−Δ+1+B)v=g+Δ f weakly by Lax-Milgram. The resulting second component equation implies membership in the domain. The domain is dense: if y is orthogonal to it, solve (I−A)x=y, then Re⟨y,x⟩≥||x||² proves x=y=0. Hence Lumer-Phillips gives a contraction semigroup. This is the usual construction for compact measure forms; we fully credit [CST25, Thm 1].

At λ=0, solve −A([u],v)=([f],g). Take v=−f+c, with c chosen uniquely so ∫ Bv=∫g (the equation is meaningful as pairing with 1 and mass m Vol(Y)>0). Then solve −Δu=g−Bv weakly modulo constants. All linear maps are bounded in their energy spaces, so zero belongs to ρ(A). At λ≠0 the exact resolvent solution is

    w=P_X(λ)^{-1}(g+Δf/(iλ)),     u=f/(iλ)+w,    v=iλw,      (12)

using the V′ inverse. This follows by direct substitution; it lies in the domain because Δu−Bv=iλv−g∈H. Conversely homogeneous solutions can be represented with iλu=v by adjusting the constant of u, and stationary injectivity gives triviality. Thus iR⊂ρ(A).

In the Dirichlet transverse boundary case take the gradient-form domain with boundary zero instead, remove no constants, and at λ=0 take v=−f and solve −Δu=g−Bv by the coercive Poincaré form. The Neumann case is as above.

For |λ|≥1 choose R=Cλ^{γ(s)}≥1 bounding both P_X(±λ)^{-1}:H→H. The real stationary form identity gives ||P_X(±λ)^{-1}:H→V||≤C|λ|R, adjoint duality gives ||P_X(λ)^{-1}:V′→H||≤C|λ|R. Applying the real identity once more to weak V′ data yields the V′→V bound Cλ²R, by absorbing the factor ||h||_{V′}||w||_V into the left squared V norm. Split w in (12) into its H-datum contribution g and V′-datum contribution Δ f/(iλ). These three bounds yield

    ||(iλ−A)^{-1}||_{ℋ→ℋ}≤ C |λ| R.

Borichev–Tomilov [BT10] now gives (5). This is the same Sobolev comparison mechanism as [KW26, Lemma 2.13] for unbounded densities, with its form validity here explicitly shown. Conversely, for data ([0],g), the second component of (12) is iλ P_X(λ)^{-1}g, so

    ||(iλ−A)^{-1}|| ≥ |λ| ||P_X(λ)^{-1}||.                    (13)

We use this direction to transfer the new stationary lower to sharp energy exponents.

## 4. Sharpness of the gap-interface exponent

For s∈(0,1), use [KW26, Theorem 2] with β=s−1. Its exact periodized strip density is zero on |x|≤π/2 and (|x|−π/2)^β+1 outside. This density belongs to the Frostman class (1): an interval of length r adjacent to the singularity has singular contribution at most ∫_0^r t^{s−1} dt=r^s/s, and the same bound works at either singular endpoint, adding a harmless constant-density contribution. All intervals obey (1) after changing A. The cited theorem proves that no energy exponent greater than (β+2)/(β+3)=(1+s)/(2+s) is valid on the natural generator domain. By the stationary-to-generator implication in §3, no stationary upper exponent below 1/(1+s) is possible. For s=1 take the bounded characteristic strip with its older matching rate 2/3 in [AL14,S17]. These lower results are imported, not a new strip calculation.

## 5. A fixed Frostman measure with maximally concentrated arithmetic Fourier subsequences

For every fixed 0<s<1 we now construct a compactly supported nonatomic probability μ_0 on a short interval J_0⊂(0,π) of length ℓ_0<1, satisfying (1) and admitting integers k_j→∞ for which

    ∫ sin²(k_j x) dμ_0(x) ≤ k_j^{−2(1−s)/s+o(1)}.            (14)

The construction uses nested closed intervals and equal conditional probabilities. At level j all intervals have the same length ℓ_j and mass m_j=1/N_j, where N_j is their number. Initially N_0=1 and m_0=1. Given level j−1, choose integer k_j arbitrarily large, in particular so that

    log(1+N_{j−1})+|log ℓ_{j−1}|+j = o(log k_j)              (15)

along the sequence, e.g. force the left side ≤log(k_j)/j for j≥2. Ensure k_j ℓ_{j−1} is as large as needed below. The lattice πZ/k_j has at least k_j ℓ_{j−1}/(2π) points in the middle half (up to two endpoints) of every parent. Choose exactly

    B_j = floor(k_j ℓ_{j−1}/(4π))

distinct lattice points inside that middle half of each parent. By taking k_j large, B_j≥2 and asymptotically comparable with k_j ℓ_{j−1}. Define N_j=N_{j−1}B_j and

    ℓ_j=N_j^{−1/s}.

Since s<1, on taking k_j sufficiently large this length is less than both ℓ_{j−1}/10 and π/(10 k_j); (15) also implies

    ℓ_j=k_j^{−1/s+o(1)}.                                     (16)

Center a closed child interval of length ℓ_j at each selected lattice point. The children are disjoint, lie strictly inside their parents, and all level-j centers, including those in different parents, belong to the same lattice; the separation between distinct level-j intervals therefore exceeds π/(2k_j), which exceeds 5ℓ_j. Give equal conditional mass 1/B_j to each child. The chosen numbers may be increased at the selection step to ensure every desired bound, because 1/s>1.

The nested cylinder probabilities define a probability on the compact intersection: equivalently take the product space of independent uniform choices among the B_j labels, map to the unique point of the resulting nested intervals of lengths tending to zero, and push forward. Its mass on each level-j interval is m_j=N_j^{-1}=ℓ_j^s, for j≥1. It is nonatomic since N_j≥2^j and intervals disjoint. Its support is Lebesgue null because N_j ℓ_j=N_j^{1−1/s}→0.

We show a uniform Frostman bound with constants depending on s and J_0 but not on j. For a real interval I of length r≤ℓ_0 choose j≥1 with ℓ_j≤r≤ℓ_{j−1}. For j≥2 at most two level-(j−1) parents can meet I (in fact one except endpoint degeneracies), since their gaps exceed five times their common length and r≤that length. For j=1 there is only J_0. Within a parent, the number of its children intersected is at most C(1+k_j r), by the common lattice and ℓ_j≤r. If r≤1/k_j, this is at most an absolute constant, so total mass ≤C m_j=Cℓ_j^s≤C r^s. If r≥1/k_j, the mass intersected in each parent is at most

    C k_j r m_j ≤ C (r/ℓ_{j−1}) m_{j−1},

since B_j is comparable to k_jℓ_{j−1} uniformly. For j≥2 use m_{j−1}=ℓ_{j−1}^s and r≤ℓ_{j−1} to bound this by C r^s: the exponent 1−s of r/ℓ_{j−1} is nonnegative. For j=1 use m_0=1≤ℓ_0^{-s}ℓ_0^s, again a fixed factor. This proves (1) for small real intervals; large intervals are trivial since mass=1. Circle intervals wrapping the chosen coordinate cut can be split into at most two real intervals, changing the constant by ≤2. Thus (1) holds.

On every level-j interval, its center is an exact zero of sin(k_j x), so by (16),

    |sin(k_j x)| ≤ k_j ℓ_j/2 = k_j^{−(1−s)/s+o(1)}.

This proves (14) for the fixed μ_0, not a varying sequence of damping profiles. Conversely, for any measure with (1) the small-level set of a normalized real sinusoid has O(k) intervals of radius O(ε/k); hence the same observation mass argument gives ∫|sin(kx)|² dμ ≥ c k^{-2(1−s)/s}, uniformly also in the phase shift. Thus the near-concentration power in (14) is the maximal one allowed by the Frostman hypothesis, up to the indicated subpower factor. This latter observation is not needed for the upper bound (3), but explains why the construction matches it.

## 6. Exact measure-domain two-mode quasimode at λ=k

A free sinusoid does not itself belong to the correct L² stationary domain for singular μ: its product with μ is a measure, not generally an L² function. We solve its complementary equation exactly rather than ignore this issue. The following lemma applies to any sufficiently small-mass μ, including the singular fixed μ from §5, with no non-atomic assumption for the algebraic construction.

For k a positive integer, let P_k be the orthogonal L²(dx) projection onto the two free modes e^{±ikx}/√(2π), Q_k=I−P_k, and let G_k be the reduced free inverse on Q_k of −∂²−k², extended as an integral operator on finite measures.

Lemma 4. G_k has a real symmetric periodic convolution kernel with uniformly

    ||G_k(x,y)||∞ ≤ C/k.                                    (17)

For every finite complex measure ν, its output belongs to H¹(T), lies in Q_k L², and satisfies

    (−∂²−k²)G_k ν = Q_k ν

in distributions, where P_kν is the smooth Fourier projection.

Proof. On [0,L] the continuous periodic function H_k(x)=x sin(kx)/(Lk) solves (−∂²−k²)H_k=−(2/L) cos(kx) in the interior. At the identified endpoint its derivative has jump H_k'(0+)−H_k'(L−)=−1, giving a +δ_0 in the distribution −H''; hence

    (−∂²−k²)H_k = δ_0 − (2/L) cos(kx)=Q_k δ_0.

Apply the bounded projection Q_k to H_k to remove its two resonant modes. The resulting periodic kernel g_k=Q_k H_k still solves the equation, has sup norm ≤C/k, and is in H¹. It is real and even: reflection preserves both its distribution equation (the source is even) and Q_k; their difference is a periodic homogeneous Q_k solution and is zero. Its derivative is also uniformly bounded before and after the finite Fourier projection. Thus convolution against any finite complex measure is H¹ by integrating translates and using the uniform H¹ bound. The distribution equation and projection property then follow by linear integration, proving (17). ∎

The restriction map C_k:P_k H→L²(μ) is bounded, C_k φ=φ|_μ, and its adjoint sends h to P_k(hμ) (using the fixed L²(dx) pivot). Its Gram C_k* C_k has two eigenvalues h_−≤h_+ with trace 2m/L, because the two free plane waves have constant absolute squares 1/L. Choose an orthonormal eigenbasis φ_−,φ_+ of this Gram. In the construction of §5, a normalized sine is one available free trial, so

    h_− ≤ (2/L)∫ sin²(kx) dμ(x).

For any fixed μ with m sufficiently small, the integral operator B_k:L²(μ)→L²(μ) with kernel g_k(x−y) has norm ≤C m/k by (17) and the elementary Schur bound (or Cauchy–Schwarz and total mass). It is selfadjoint by real symmetric kernel. Choose the fixed mass so that C m≤1/10. At λ=k the operator

    T_k=(I+i k B_k)^{-1}

is bounded with ||T_k||≤2 and ||T_k−I||≤1/4 by the Neumann series. For any φ in P_k H define the exact corrected function

    U(φ) = φ − i k G_k((T_k C_k φ) μ).                        (18)

This belongs to H¹(T) by Lemma 4, and its restriction to μ is exactly T_k C_kφ by the identity (I+i k B_k)T_k=I. Its free projection remains φ. Its distribution equation therefore gives

    (−∂²−k²+i k μ)U(φ)
                  = i k P_k((T_k C_k φ) μ)
                  = M_k φ,     M_k=i k C_k* T_k C_k.         (19)

The right side is in the two-dimensional smooth free-mode range. This proves U(φ) belongs exactly to the operator domain (2), and the displayed residual contains no omitted singular distribution.

In the basis φ_−,φ_+, the matrix M_k obeys

    |(M_k)_{ij}| ≤ 2 k √(h_i h_j),   
    |(M_k)_{++}| ≥ (3/4) k h_+ >0.                            (20)

The first is Cauchy-Schwarz on C_k φ_i and C_k φ_j using ||T_k||; the second follows from ||T_k−I||≤1/4 and positivity of h_+. Set

    φ = φ_− + z φ_+,         z=−(M_k)_{+−}/(M_k)_{++}.

The plus row of M_k φ is zero. The magnitude of z is at most C√(h_−/h_+) by (20), and the minus row has absolute value at most C k h_− after applying (20) again. The function U(φ) has L² norm at least ||φ||₂≥1 by its exact orthogonal free projection. Normalize it and conclude

    inf_{||u||₂=1, u∈D(P_{k,k²})} ||P_{k,k²}u||₂
                       ≤ C k h_−.                            (21)

This is the claimed exact quasimode, with a genuine L² residual of order the weak Gram eigenvalue, not its square root. The two-mode elimination is what improves the exponent.

For the μ_0 of §5, take μ=m μ_0 with a fixed positive m small enough for (20). The Frostman class is preserved with a fixed constant and the measure remains nonatomic. Since its pencil is invertible, (14), (21) show along k_j,

    ||P_{k_j,k_j²}^{−1}|| ≥ c/(k_j h_−(k_j))
                          ≥ k_j^{2/s−3−o(1)}.

The constant transverse mode lies in H¹ on any connected closed Y and has eigenvalue zero, hence its exact normalized product extension is in the product stationary L² domain and has the same ratio. This proves (6). By (13) and the reverse Borichev-Tomilov implication, no energy exponent above 1/(1+γ(s)) can hold on this class when the arithmetic power dominates. Together with §4, this proves Theorem 3 in all ranges of s, including the transition. No claim is made about a precise asymptotic coefficient or whether the worst powers are attained at equality without a subpower correction.

## 7. Prior scope

[CST25] H. Christianson, E. Schenck, M. Taylor, *Wave Decay with Singular Damping*, arXiv:2503.04917, 6 March 2025, subsequently DOI 10.1177/09217134261469835. Actual primary https://arxiv.org/html/2503.04917v1 : Theorem 1 gives the general compact H¹→H⁻¹ form contraction generator; Theorem 3 (Theorem 4 in the final publisher version) gives qualitative strong stability iff every Laplace eigenfunction has strictly positive observation norm. Section 2 treats actual fractal measures through upper mass dimensions and product examples. We credit this general framework and qualitative spectral criterion. Their actual theorem does not state the sharp Frostman decay exponent or the transverse arithmetic mechanism proved here.

[KW26] P. Kleinhenz and R. P. T. Wang, *Sharp Polynomial Decay for Polynomially Singular Damping on the Torus*, Ann. PDE 12(1), 6 (2026), DOI 10.1007/s40818-025-00230-2, https://link.springer.com/article/10.1007/s40818-025-00230-2 . Theorems 1 and 2 give the classical exact singular-strip rates, and Lemma 2.13 gives the Sobolev stationary/generator comparison mechanism. The actual lower family is imported in §4 and credited. Their general normally L^p estimate in Theorem 3 does not apply to arbitrary singular measures nor determine the sharp class here.

[B27] bounded damping companion, https://github.com/blakestone-x/math/blob/e7da7b0e79a61a80b12fe4f4a5653bb3fdb00d25/Analysis/Kleinhenz-Deng-ArbitraryBoundedTransverseDamping-UniformSquareRootResolvent-UndampedGapSaturationQuantization-20270102/proof.md . The small-modulus free-interaction lemma is reproduced and adapted to BV derivative and interval measures in §2.

[L27] finite-p damping companion, *Sharp class-dependent resolvent powers for arbitrary integrable transverse damping, with fixed-profile endpoint exclusion*, same date; immutable source: https://github.com/blakestone-x/math/blob/783f2bc2bb5376499efff8cdb0cb0aaf73d32d88/Analysis/KleinhenzWang-Deng-ArbitraryIntegrableTransverseDamping-SharpLpUniformResolvent-FixedProfileLittleO-20270102/proof.md . The new setting allows singular measures with no Lebesgue density, so its arithmetic obstruction does not occur for fixed finite-p densities.

[AL14] N. Anantharaman, M. Léautaud, with Appendix B by S. Nonnenmacher, *Sharp polynomial decay rates for the damped wave equation on the torus*, Anal. PDE 7(1), 159–214 (2014). Older bounded strip lower.

[S17] R. Stahn, *Optimal decay rate for the wave equation on a square with constant damping on a strip*, Z. Angew. Math. Phys. 68, 36 (2017).

[BT10] A. Borichev and Y. Tomilov, *Optimal polynomial decay of functions and operator semigroups*, Math. Ann. 347(2), 455–478 (2010). Polynomial stability equivalence used in §3.

Three independent cold mathematical reconstructions (director, prior-art, and discovery reviewers) accepted the full proof including the fixed Cantor construction and exact measure-domain Schur residual. Fresh WRS (14,045 records, title-only) and AIRR (5,391 records, title and abstract) normalized unordered topic searches, including Frostman, fractal, Hausdorff, measure damping, Radon measure, point damping, Fourier gap, energy decay, wave, torus, and resolvent, found no matching transverse sharp exponent or arithmetic phase. Direct current focused searches identified the actual CST qualitative measure theory and the KW singular-strip results, fully credited above, but no matching sharp all-profile phase. The actual publisher CST Theorem 4 (qualitative strong stability) and Theorem 12 (strip uniform resolvent criterion), in addition to the arXiv-version theorem numbers cited above, were independently verified. This is not a first measure-valued wave existence result, not an unrestricted multidimensional Frostman estimate, and not a new derivation of the earlier exact singular-strip asymptotics. The new contribution is the sharp transverse all-profile exponent with its distinct arithmetic phase and singular-domain quasimode construction.