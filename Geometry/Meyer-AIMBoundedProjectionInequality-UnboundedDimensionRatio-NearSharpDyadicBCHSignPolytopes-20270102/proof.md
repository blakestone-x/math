# Meyer's bounded projection problem: near-sharp lower bounds in every ambient dimension

2 January 2027. All-dimensional strengthening of the asymptotic problem of Mathieu Meyer, combining explicit odd-dimensional sign polytopes with prior prime-dimensional brightness constructions and a product argument. The upper bound and subsequential lower order were already established via prior work described below; no first uniform counterexample is claimed.

## 1. Question and theorem

The actual August 2013 AIM list *Sections of convex bodies*, Problem 2, proposed by Mathieu Meyer, https://aimath.org/pastworkshops/sectionsconvexproblems.pdf printed pp.1–2, defines the quantity obtained by maximizing over origin-symmetric convex bodies in R^n the minimum, over directions u,v, of the (n−1)-volume of the oblique projection onto u⊥ along v divided by the volume of the central section K∩u⊥. It notes affine invariance and gives an exponential elementary upper bound. We interpret oblique projection only for v not parallel to the hyperplane, i.e. u·v≠0, since otherwise the linear projection onto u⊥ along v is not defined. Let

 A_u(K)=|K∩u⊥|_{n−1},   b_v(K)=|P_{v⊥}K|_{n−1},

 p(K)=inf_{u,v∈S^{n−1}, u·v≠0} |P_{v,u⊥} K|_{n−1}/A_u(K),

 M_n=sup_{K=-K, int K≠∅} p(K).

**Theorem.** There are absolute positive constants c,C such that
 M_n≤C√n    for every n≥2,
 M_n≥ c √(n/log n)    for every n≥2.
The lower bound for all sufficiently large n suffices for this form after reducing c to cover finitely many small dimensions, since p(K)≥1 for ellipsoids.
The resulting asymptotic comparison is c√(n/log n)≤M_n≤C√n in every dimension. The lower examples are explicit products of centrally symmetric tangential polytopes specified by finite-field formulas, every factor with at most polynomially many facets and scalar covariance. We use an established almost-equal three-primes theorem only to select a bounded number of prime dimensions. The upper bound needs no slicing conjecture, polar projection inequality, random geometry, or asymptotic isotropic-constant bound. The log gap remains open.

The source is an asymptotic bound question rather than an explicitly stated conjecture that M_n is bounded. The negative dimension-free consequence and subsequential order are already prior-derived from He [H], as explicitly credited in our December 30 paper [B]. This paper strengthens the lower bound to every dimension and supplies separate real odd-dimensional and block constructions. It is not a complete determination of Meyer's asymptotic order. The Cartesian products used for the oblique lower also have every orthogonal projection larger than every central section by the same growing factor after independently normalizing factor covariance to be the identity.

## 2. Elementary obliquity and affine reduction

For unit u,v with u·v≠0,
 |P_{v,u⊥}K|_{n−1}=b_v(K)/|u·v|.        (1)
Indeed the restriction of orthogonal projection onto v⊥ from u⊥ is invertible; its absolute determinant on these Euclidean tangent spaces is |u·v|. For example, it is the identity on u⊥∩v⊥ and in their remaining one-dimensional directions the two lengths project by the cosine of the angle between plane normals (with the formula also immediate when the planes agree). Composing with oblique projection along v gives the ordinary orthogonal projection onto v⊥, since the subtracted multiple of v is killed. Apply the determinant formula to the image set. In particular
 p(K)≥ min_v b_v(K)/max_u A_u(K).       (2)

Affine invariance can be proved without using (1): for any invertible linear T and any hyperplane H and complementary line Rv, the conjugation of the projection onto H along Rv by T is the projection onto TH along RTv. Thus both the projected set and the central section are mapped by the same restriction T|H and their (n−1)-volumes get the same determinant factor. Varying H and line gives a bijection between all admissible configurations. Every full-dimensional symmetric bounded convex K has a positive-definite covariance matrix under its uniform probability law, so an invertible linear change puts that matrix equal to σ² I for any chosen σ>0. We will use this for the upper bound, whereas the lower construction already has that covariance property.

For context, there is also an exact geometric characterization. If I K is the classical intersection body with radial function A_u(K), and ΠK is the projection body with support b_v(K), then
 p(K)=[max_{x∈IK, y∈(ΠK)°}〈x,y〉]^{-1}
     =max{t≥0:t IK⊂ΠK}.                 (3)
Indeed for fixed radial directions x= A_u u and y=v/b_v the maximum absolute dot product equals max A_u |u·v|/b_v, by symmetry and radial homogeneity. Its reciprocal is exactly (1). The inclusion equivalence is the support/gauge duality for ΠK. We do not need this identity for the proofs below.

## 3. Two elementary central density bounds

Let X have a symmetric log-concave probability density f on R and variance σ²>0. There are absolute c_0,C_0 such that
 c_0/σ ≤ f(0) ≤ C_0/σ.                 (4)
A direct proof is useful to avoid external high-dimensional results. Such a density can be taken even and nonincreasing on the positive axis, with maximum f(0)=M. By Chebyshev P(|X|≤2σ)≥3/4, while this probability is at most 4σ M. Thus c_0=3/16 works.

For the other direction M is finite and positive for a nondegenerate log-concave density. Let a=1/M. Monotonicity and ∫₀∞ f=1/2 imply f(a)≤M/2 (at an endpoint choose the natural upper limiting value, and if the density is zero beyond a there is nothing to estimate). Concavity of log f then gives f(t)≤M 2^{-t/a} for t≥a inside its support: log f(a) lies at least as high as the interpolation of log f(0) and log f(t), so rearrange. If f(a)=0 the positive tail is empty, the same upper bound holds. Before a simply use f≤M. Consequently
 σ²=2∫₀∞ t² f(t)dt ≤2M a³ [1/3+∫₁∞ s²2^{-s}ds]
     = C_0²/M²
with absolute finite C_0. This proves (4).

For uniform probability measure on a full-dimensional symmetric convex K, the density of any one-dimensional marginal in unit direction u is the parallel section volume divided by |K|. Fubini gives this identity, and Brunn's concavity theorem (or Prékopa) gives log-concavity, symmetry and its maximum at zero. Thus when covariance is σ²I,
 c_0 |K|/σ ≤ A_u(K) ≤ C_0 |K|/σ      (all unit u).      (5)
No claim about uniform upper/lower L_K over dimension enters this display.

## 4. Universal C√n upper bound

By affine invariance put the uniform covariance of K equal to σ²I. Every unit direction has support h_K(u)≥σ, because the symmetric body has |〈x,u〉|≤h_K(u) everywhere and the marginal variance equals σ². Equivalently K contains σ B_2^n, by support domination. The standard divergence formula for convex bodies, n|K|=∫ h_K dS_K with S_K its surface area measure, then gives
 S(K)≤ n|K|/σ.
Cauchy's projection formula b_v(K)=(1/2)∫ |u·v|dS_K(u) yields, after averaging unit v uniformly,
 ∫ b_v(K)dω(v)= (c_n/2) S(K),
 c_n=E_{v unif S^{n−1}}|v_1|≤1/√n
by Cauchy–Schwarz. Choose v with b_v no bigger than its average (continuity and compactness). Take u=v, i.e. the ordinary orthogonal projection admissible in the oblique infimum. By (5),
 p(K)≤ b_v(K)/A_v(K)
      ≤ [(√n/2)|K|/σ]/[(3/16)|K|/σ]
      = (8/3)√n.
This exact dimensional estimate is unconditional for every full-dimensional centered symmetric convex body. It improves the exponential estimate in the AIM question, but no optimal numeric constant is asserted.

## 5. A dyadic sign group with 4-wise independence and transitive coordinates

Let n=2^k, k≥2, and index the coordinates of R^n by x∈F=F_{2^k}. Write Tr:F→F_2 for the field trace Tr(x)=x+x²+...+x^{2^{k−1}}. For a,b∈F and c∈F_2 let
 ε_{a,b,c}(x)=(-1)^{Tr(a x+b x³)+c}.
Their distinct sign vectors form a finite group E under coordinatewise multiplication (parameters add). It contains the all-plus and all-minus vectors, and has cardinal m≤2 n². Uniform independent parameters a,b,c yield uniform distribution over E, since a finite homomorphism maps a uniform law to the uniform law on its image.

We prove explicitly the 4-wise independence on distinct coordinates. For any nonempty subset T of distinct field elements of size≤4, the expectation of ∏_{x∈T} ε(x) over parameters is zero unless simultaneously
 |T|=0 mod2, Σ_{x∈T} x=0, Σ_{x∈T}x³=0.
This is orthogonality of the additive characters of F and F_2, with the trace pairing nondegenerate. For completeness trace is a nonzero linear map to F_2: its polynomial has degree 2^{k−1}<2^k and is not the zero polynomial. For nonzero y the map a↦ay permutes F, so Tr(ay) takes both values equally. This proves the character orthogonality directly.

If |T| is odd, the first condition fails. For two distinct elements their sum is nonzero in characteristic two. For four distinct, if their sum is zero write them x,y,z,x+y+z. The sum of their cubes is
  x³+y³+z³+(x+y+z)³=(x+y)(x+z)(y+z),
which is nonzero because the first three are distinct. Thus no nonempty such subset has nonzero product expectation. Expansion of the indicator of any prescribed sign choice on up to four coordinates as a product (1±ε(x))/2 now proves all joint assignments uniform. In particular E[ε(x)ε(y)]=0 for x≠y and 1 for x=y.

Field translations also preserve the set of sign vectors and act transitively on the coordinate indices. Indeed
 a(x+t)+b(x+t)³=b x³+b t x²+(a+b t²)x+(a t+b t³),
and Tr(B x²)=Tr(B^{2^{k−1}} x), since trace is invariant under Frobenius and x^{2^k}=x. Thus the translated exponent is again of the displayed form with possibly changed a,b,c. The translations x↦x+t are permutations, so preserve the entire sign family, not only its law. The coordinatewise sign group and these coordinate translations are the only symmetries needed below. This is a standard small finite-field sign construction in the spirit of extended binary BCH codes; we provide all finite algebra needed and do not claim first 4-wise independent signs.

## 6. The explicit tangential polytopes and isotropic covariance

Let
 U={ε/√n: ε∈E} ⊂ S^{n−1},    K_n={z∈R^n : 〈w,z〉≤1 for every w∈U}.
All w are distinct unit vectors and U is symmetric, so this is a symmetric intersection of finitely many closed halfspaces containing the unit ball. Pairwise sign independence gives E_{w∈U} wwᵀ=I/n. Thus for any z,
 max_{w∈U}|〈w,z〉|≥ |z|/√n;
in particular K_n⊂√n B_2^n. It is a full-dimensional compact convex polytope.

Every inequality indexed by w gives a genuine facet at distance one: the point w lies on its own bounding hyperplane and satisfies all other distinct constraints strictly, since their unit normals have dot product less than one with w. By finitely many strict inequalities an open relative neighborhood of w in that hyperplane belongs to the face. All facets arise this way.

The diagonal matrices of the sign group act orthogonally on K_n and on its normal set transitively (multiply by the coordinatewise ratio of any two signs). Hence all facets have equal (n−1)-volume; and their common supporting distance one gives
 S(K_n)=n|K_n|,
by the same divergence formula. The field translation permutations also preserve K_n. Under its uniform law, the covariance matrix is diagonal: for each off-diagonal coordinate pair x≠y, sign invariance gives E X_x X_y = ε(x)ε(y) E X_x X_y for every sign choice, and the average sign product is zero, forcing that entry zero. Field translation transitivity then makes all diagonal entries equal. Write the positive covariance as σ_n² I. This is exact isotropic covariance up to scaling, not a random or asymptotic near-isotropy assertion.

## 7. Uniformly large projection brightness and small sections

For any Euclidean unit vector v=(v_x), let Y=Σ_x ε(x) v_x. Four-wise independence gives
 E Y²=1,    E Y⁴=Σ_x v_x⁴+6 Σ_{x<y}v_x²v_y²=3−2Σ_x v_x⁴≤3.
The moment interpolation inequality ||Y||₂≤||Y||₁^{1/3}||Y||₄^{2/3} follows directly from Hölder (apply to |Y|^{2/3}|Y|^{4/3} with exponents 3/2 and3). It implies E|Y|≥1/√3. All facets have equal area and their unit normals are precisely U. Therefore Cauchy's formula and S=n|K_n| give, in every unit direction,
 b_v(K_n) = [S(K_n)/2] E_{w∈U}|〈w,v〉|
            ≥ [n|K_n|/2] 1/√(3n)
            = (√n/(2√3)) |K_n|.                   (6)
No dimension-dependent choice of best direction can defeat this bound.

We next give a quantitative lower bound on σ_n, needed because the central section volume in (5) depends on this covariance scale. Let G be a standard n-dimensional Gaussian. Each 〈w,G〉 is a standard one-dimensional Gaussian. With T=√(2 log(4m)), the Gaussian tail bound and union bound give P(G∉T K_n)≤2 m exp(−T²/2)=1/2 (we may include both signs redundantly). Since the ambient Gaussian density is at most (2π)^{-n/2}, this implies
 |K_n|≥(1/2)(2π)^{n/2} / T^n,
so |K_n|^{1/n}≥ c_1/√log n because m≤2n² and n≥4. No probabilistic existence argument is involved; this is a volume bound on the single explicit body. The Gaussian law is only a proof device.

For any symmetric convex K with scalar covariance σ²I, Markov's inequality under its uniform law gives P(|X|≤√(2n)σ)≥1/2. Hence |K|≤2 κ_n(√(2n)σ)^n. The elementary bound κ_n^{1/n}≤C/√n follows from the standard unit-ball volume formula and Stirling (or compare its Gaussian integral). Consequently σ≥c_2 |K|^{1/n}. Applied to K_n this yields
 σ_n≥ c_3 /√log n.
This lower bound is the usual elementary lower bound on isotropic constant after volume normalization; no slicing upper bound is needed.

The upper half of (5) now gives every central section
 A_u(K_n) ≤ C_0 |K_n|/σ_n.
Combine with (6) and oblique relation (2):
 p(K_n)≥ [√n |K_n|/(2√3)]/[C_0 |K_n|/σ_n]
         ≥ c √(n/log n).
This proves the dyadic component of the lower statement; the bodies have at most 2n² facets and are determined by explicit field formulas, not chosen through a probabilistic search. The extension to every dimension follows below. Note that this magnitude along a different subsequence (dimensions twice odd primes) and the uniform upper bound are already prior consequences of He [H].

## 8. Odd dimensional blocks from punctured binary fields

There is an immediate but important odd-dimensional variant. For q=2^k, k≥2, restrict the sign coordinates of §5 to the nonzero field elements F^*. The dimension is d=q−1, odd. Restriction preserves all 4-wise independence statements and the sign-image group is uniform under uniform parameters, again by the homomorphism argument. The coordinatewise sign group still acts transitively on the distinct restricted normal vectors ε/√d. Instead of field translations, use the coordinate permutations x↦t x with t∈F^*: they are transitive on F^* and preserve the sign family by replacing a,b by a t,b t³. Thus the analogue of §6 has distinct genuine tangential facets, all of equal area, and covariance σ²I exactly. The proof of §§6–7 is otherwise unchanged with n replaced by d and m≤2q²≤C d². Hence for every such odd dimension there is an explicit polytope with
 min_v b_v(K)/|K| ≥ c √d,       max_u A_u(K)/|K| ≤ C √log d,
and consequently minimum brightness / maximum central section ratio ≥c√(d/log d). The absolute coefficients here and in the even dyadic family use tangency at distance one. In particular this covers a genuinely odd sequence not included in the twice-prime sequence of [H].

## 9. Prime blocks: self-contained quadratic phase proof of the prior magnitude

He [H], December 3, 2026, constructs a symmetric convex body with identity covariance and all projection-to-volume ratios ≥c√(d/log d) in every dimension d=2p with p an odd prime. Our previous paper [B, final section] explicitly records and credits his theorem and the resulting subsequential counterexamples, including the O(√n) upper comparison. The following direct finite-field proof supplies the prime blocks self-contained within the present manuscript, without invoking that prior as a black box; we do not claim a first twice-prime construction or first subsequential magnitude.

Regard C^p as a real Euclidean space of dimension d=2p, with dot product Re Σ z_x overline(w_x), coordinates x∈F_p, and p odd. Write ζ=e^{2π i/p}. Let U be the distinct unit vectors
 w_{a,b,c,j}(x)=p^{-1/2} i^j ζ^{a x²+b x+c},
 a,b,c∈F_p, j∈{0,1,2,3}.
The phase vectors before division by √p form a finite group under componentwise multiplication (add parameters), so the uniform parameter law pushes forward to uniform on U. It contains the overall phase −1. The group acts by real orthogonal diagonal maps on C^p and transitively on U; coordinate translations x↦x+t preserve quadratic phases and are transitive on p coordinates.

For a real Euclidean unit vector v∈C^p, put Y=Σ_x overline(v_x) ζ^{a x²+b x}, with a,b independent uniform. Character orthogonality immediately gives E|Y|²=Σ|v_x|²=1. For its fourth moment, nonzero surviving terms have
 x₁+x₂=x₃+x₄,    x₁²+x₂²=x₃²+x₄² in F_p.
Because 2 is invertible, equal sum and equal sum of squares imply equal products. The two unordered pairs are therefore equal as roots of the same monic quadratic over a field. For each ordered pair on the left there are two right-hand choices unless the coordinates coincide, yielding
 E|Y|⁴=2(Σ|v_x|²)²−Σ|v_x|⁴≤2.
With the additional uniform overall phase i^j ζ^c, put Z=Re(i^j ζ^c Y). The four rotations i^j give E(Z²|Y,c)=|Y|²/2; and |Z|⁴≤|Y|⁴. Thus E Z²=1/2, E Z⁴≤2, and the same L2/L4 Hölder interpolation gives E|Z|≥(1/√2)^3/√2=1/4. The real scalar products 〈w,v〉 have absolute mean at least 1/(4√p). The second moment in all v is 1/(2p), so U spans the real Euclidean space.

Let K be the real tangent-slab polytope with normals U and distance one. It is compact full-dimensional symmetric (spanning and containing the unit ball). Every constraint is a genuine facet, since at its own distinct unit normal all other constraints are strict; all facets have equal area by phase group transitivity. The divergence formula gives total surface area d|K|. Its uniform real covariance is scalar: global multiplication by i annihilates every complex pseudocovariance E X_x X_y (it changes sign), whereas diagonal linear modulation X_x↦ζ^{b x} X_x forces E X_x overline(X_y)=0 for x≠y (choose b with ζ^{b(x−y)}≠1). Translation transitivity forces E|X_x|² constant over x. Expanding real and imaginary parts in these two complex covariance tensors gives the real covariance σ²I_d. Thus all symmetry and variance hypotheses used for the binary family apply exactly.

Cauchy's formula now gives b_v(K)/|K|≥ d/(8√p)=c√d. There are m≤4p³ facets. The Gaussian union-bound volume lower and Markov covariance lower of §7 depend only on unit normals, m polynomial in d and scalar covariance; therefore σ≥c/√log d. By (5) maximum section-to-volume ratio ≤C√log d. We have reconstructed the prior projection/section magnitude in every d=2p, explicitly with tangential polytopes. Nothing here uses any assertion about finite-dimensional complex zonoid polarity or a stronger unresolved prime result.

## 10. Product transfer for the *oblique* infimum, and all ambient dimensions

For a full-dimensional centered symmetric body L write
 β(L)=inf_{|v|=1} b_v(L)/|L|,
 α(L)=sup_{|u|=1} A_u(L)/|L|.
Both are positive and finite. Suppose L_1,...,L_a are such bodies on mutually orthogonal Euclidean factors of dimensions d_i≥2. For the Cartesian product K=∏ L_i, writing u=(u_i), v=(v_i) with unit ambient lengths,
 b_v(K)/|K| = Σ_i b_{v_i}(L_i)/|L_i| ≥ Σ_i β(L_i)|v_i|.      (7)
Here b_{v_i} means homogeneous degree-one extension from unit vectors (and zero at v_i=0). Formula (7) is Cauchy's projection formula on products: almost every boundary point belongs to a facet in one factor times interior in all others, with unit normal having only that factor component and area measure multiplied by the remaining factor volumes. For the explicit polytopes this follows by their exact product facet decomposition.

The uniform law on K is product of independent uniforms on L_i. The ambient marginal along u is the sum of independent one-dimensional marginals in directions u_i, excluding zero components. Its density f_u is their convolution. The maximum norm of a convolution of probability densities is at most the maximum norm of any one factor density, since the other probability density integrates to one. A nonzero component u_i has density scaled by |u_i|^{-1} from the corresponding unit marginal, whose maximum at zero is at most α(L_i) by symmetry and log-concavity. It follows that for every nonzero u_i,
 f_u(0)≤α(L_i)/|u_i|.
For u_i=0 the product |u_i| f_u(0) vanishes. Therefore
 |u·v| f_u(0) ≤ Σ_i |u_i||v_i| f_u(0) ≤ Σ_i α(L_i)|v_i|.   (8)
Combining (7), (8), the section density identity and oblique formula (1) proves the exact lower transfer
 p(∏ L_i) ≥ min_i β(L_i)/α(L_i).                             (9)
No assertion is made that p(product) equals the minimum p(factors). The proof needs precisely their uniform all-direction brightness and section bounds. Additionally, by independently scaling each factor to covariance I, one has α(L_i)≤C_0 and β(L_i)≥ c√(d_i/log d_i) (both ratios scale reciprocally, with β/α unchanged up to the actual lower estimates, or directly multiply β by σ_i). Then (7) gives β(product)≥min β(L_i) since Σ|v_i|≥1, and the whole product has covariance I, so α(product)≤C_0 by (5). This yields the stronger ordinary min-brightness/max-section separation for the same suitably scaled product without needing oblique directions.

We now choose the factor dimensions. We use the established almost-equal-prime theorem of K. Matomäki, J. Maynard and X. Shao, *Vinogradov's theorem with almost equal summands*, Proc. London Math. Soc., DOI https://doi.org/10.1112/plms.12040 , actual arXiv:1610.02017v2, Theorem 1.1, https://arxiv.org/html/1610.02017v2 [MMS]: for every fixed θ>11/20, every sufficiently large odd integer N is a sum of three primes p_1,p_2,p_3 with |p_i−N/3|≤N^θ. Choose θ=3/4, so every sufficiently large odd N is a sum of three odd primes each lying in [N/4,N/2]. Only this comparability to N is needed.

Every sufficiently large integer N, of either parity, is a sum of at most four odd primes all comparable to N with absolute constants. If N is odd, apply [MMS] directly. If N is even, use Bertrand's theorem to choose an odd prime p between N/8 and N/4 (integer rounding can change the constants harmlessly for large N). The residual N−p is odd and between 3N/4 and 7N/8; apply [MMS] to it. Thus in both cases the at most four summands lie between e.g. N/9 and N/2 for all sufficiently large N. This uses no binary Goldbach conjecture.

If the target dimension n is even, write n=2N. Select the at most four primes just proved and construct the prime blocks of §9 in dimensions d_i=2p_i. Their dimensions sum to n and each is at least c n. Hence each β_i/α_i≥c√(d_i/log d_i)≥c'√(n/log n). Product transfer (9) gives the lower bound of the theorem. If n is odd and large, choose a power of two q with n/4<q≤n/2. Such a q exists by successive doubling (for endpoints allow equality). Put d=q−1, odd, and use the punctured-field block of §8. Its dimension is comparable to n. The residual n−d is even, comparable to n and arbitrarily large, so apply the preceding prime decomposition to its half. Again at most five factors with dimensions all comparable to n, all satisfying the same brightness/section separation of order √(n/log n). Formula (9) proves the lower bound for odd n. Constants for finitely many small n can be reduced since every admissible projected set contains the target central section, so p(K)≥1 for every K.

This establishes the stated near-sharp bound in every ambient dimension. The novel all-dimensional step combines the explicit odd sign blocks, the prime-block magnitude already known from [H], the exact product transfer and standard additive-prime comparability. Neither prime distribution nor He's original upper/subsequential result is asserted as new.

## 11. Sources, prior distinctions, and exact limits

[AIM] Mathieu Meyer, Problem 2, actual August 2013 AIM workshop list, *Sections of convex bodies*, pp.1–2, https://aimath.org/pastworkshops/sectionsconvexproblems.pdf . The asymptotic upper and lower bounds concern the exact displayed affine-invariant minimum with u·v≠0.

[H] Zixuan He, *Convex bodies with identity covariance and large relative hyperplane projections*, WRS-P002552-v1, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002552/v/1/ (actual nine-page v1). Theorem 1 gives every twice-odd-prime dimensional isotropic lower construction with projection-to-volume ratio of order at least √(d/log d), using phased mutually unbiased bases including the ordinary coordinate basis and chirps; Theorem 2 gives the universal √n/2 upper projection-to-volume ratio in identity covariance position, also without symmetry. Its §4 uses Gaussian volume and exact scalar covariance. As already credited in [B], these are exact antecedents to the subsequence and universal order upper. The direct quadratic-phase prime block here omits the ordinary coordinate basis but reproduces the same magnitude; it is included for a self-contained finite construction, not as a new order or priority claim. The standard surface-area literature of Ball and Giannopoulos et al. cited in [H] is also acknowledged. The all-dimensional strengthening uses additional odd dyadic-minus-one blocks and product transfer, neither present in [H, actual v1].

[B] Our earlier December 30, 2026 paper, *Analytic, rational-polynomial convex bodies with every projection larger than every central section in all proper dimensions at least two*, immutable https://github.com/blakestone-x/math/blob/4f50fda60a0826336116cf3ca24656889032e68f/Geometry/Brayden-Fedja-SectionsProjections-RationalAnalyticNearSphere-AllSubspaceDimensionsSimultaneous-20261230/manuscript.tex (blob 067eecb716fc1219ef30075d5556bde1f2ba933d), final section already records as prior-derived the uniform failure, subsequence magnitude and universal order upper from [H]. Its main theorem concerns simultaneous fixed-dimensional strict separation near the ball, not all-dimensional asymptotic quantitative lower.

A nearby public question in MathOverflow no.479983 (October 2024), *Is it necessarily true that the maximal section of a centrally symmetric convex body is always bigger than its minimal projection?*, https://mathoverflow.net/questions/479983/is-it-necessarily-true-that-the-maximal-section-of-a-centrally-symmetric-convex records fedja's random-cap fixed-dimension counterexample, in particular dimension three, and explicitly asks about a dimension-independent constant in the comments/answer. The April 2026 additional answer asserts a dimension-independent bound using a pigeonhole inference from Loomis–Whitney, but the product lower bound does not bound any factor from above by its threshold; thus it does not establish such a constant. This observation is not used in our proof. Prior [H] already disproves that constant question; no first assertion about it is made here.

[MMS] K. Matomäki, J. Maynard, X. Shao, *Vinogradov's theorem with almost equal summands*, Proc. London Math. Soc., DOI https://doi.org/10.1112/plms.12040 , arXiv:1610.02017 . The almost-equal prime theorem with any fixed exponent θ<1 in its valid range implies the comparability statement used here; standard Bertrand prime interval is also credited.

The rigorous asymptotic outcome is c√(n/log n)≤M_n≤C√n in every dimension. Standard finite-field trace orthogonality, sign and phase moments, Cauchy and divergence formulas, Brunn concavity and Gaussian estimates are credited. The exact logarithmic gap and any optimal numerical constants are not claimed. The prime block proof reproduces a known magnitude; the new scope is every dimension via product transfer and odd sign blocks, and an explicit finite-family realization.

## Verification and current-prior receipt

Discovery, combinatorics and prior independently cold-reconstructed the complete earlier 15,947-byte baseline and the integrated 28,177-byte mathematical version, with the odd binary restriction, complex phase realification, exact product inequality and prime decomposition all HARD. The actual Matomäki–Maynard–Shao v2 Theorem 1.1 was read directly and the exponent θ>11/20 is cited accurately. Actual He WRS-P002552-v1 (nine pages, December 3, 2026) was also directly checked by the prior reviewer: Theorem 1 is limited to d=2p odd prime and Theorem 2 is the universal upper. Its proof uses phased mutually unbiased bases, Gaussian bound and scalar covariance, with no all-dimensional product/odd-block extension. The own attached exact repository tree at main 4f50fda was checked across Geometry (840 names), Convex-Geometry (30), Random-Geometry (6), Metric-Geometry (25), and Discrete-Geometry (53); the adverse own Brayden–Fedja companion [B] is credited precisely, rather than mischaracterized as new. The current independent direct and native AIRR/WRS prior searches through 15:57 UTC, together with the actual nearest document and updated all-dimensional scope audit, found no matching all-dimensional √(n/log n) lower bound for the oblique invariant (scoped GREEN). No first subsequence, uniform-failure, prime-block magnitude or O(√n) upper claim is made.
Root independently cold-reconstructed the final 29,942-byte version in full: HARD, including oblique determinant, scalar covariance and density estimates, punctured binary and prime phase fourth moments/transitivity, tangency, Gaussian volume, product projection/section/convolution and MMS prime assembly. No gap. All four mathematical audits and source gates complete. Only this verification receipt follows the audited mathematical version.
