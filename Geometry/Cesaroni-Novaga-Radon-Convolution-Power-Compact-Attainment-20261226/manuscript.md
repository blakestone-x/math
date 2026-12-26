# Compact attainment for nonlocal interactions smoothed by a convolution power

Internal mathematical review passed independently by two reviewers. December 26, 2026. The results have not been externally peer reviewed; research priority remains provisional.

## Abstract and source scope

A. Cesaroni and M. Novaga, *The isoperimetric problem for nonlocal perimeters*, Discrete and Continuous Dynamical Systems – S 11(3) (2018), 425–440, DOI 10.3934/dcdss.2018023 (arXiv:1707.06504v2), Introduction p. 2, expressly raise the problem of interaction kernels which are Radon measures, noting that compactness cannot be expected in general. Their Proposition 5.4 and Theorem 5.6 prove compact support and attainment for the relaxed problem with nonnegative integrable density, and Theorem 5.7 proves indicator structure under a strict near-origin condition. We establish a finite-measure subclass including genuinely singular measures: compact attainment for all masses whenever one convolution power is absolutely continuous, and attainment by a bounded measurable set whenever the measure avoids a neighborhood of the origin. No isotropy, bounded support, density of the original measure, or near-origin positivity is required. The proof applies to both compact and unbounded jump supports. It also gives strict superadditivity and concentration compactness of optimizing sequences. This is a partial answer to the Radon-measure question, not the general infinite-mass or arbitrary finite-measure problem. The absolutely continuous case of relaxed attainment is prior and is not presented as new.

## 1. Definitions and claims

Let m ≥ 1 be an integer, and let κ be a symmetric Borel probability measure on R^m. Assume some integer r ≥ 1 has κ^{*r} absolutely continuous with respect to Lebesgue measure, with density K_r ∈ L¹(R^m). This means the *entire* convolution power is absolutely continuous; a merely nonzero absolutely continuous component is not the assumption. Finite nonzero symmetric Radon measures normalize to this setting and all energies scale by their total mass.

Define T f(x)=∫ f(x+z) κ(dz) as an equivalence class of Lebesgue-measurable functions (Fubini shows representative independence a.e.). Write

    A_a = { f ∈ L¹(R^m): 0 ≤ f ≤ 1 a.e., ∫ f = a },
    E(f) = ∫ f(x) T f(x) dx,
    F(a) = sup_{f ∈ A_a} E(f),  F(0)=0.

For a measurable E of volume a, define

    Per_κ(E)= ∫_E ∫ 1_{E^c}(x+z) κ(dz) dx = a−E(1_E).

The relaxed perimeter corresponding to the integrable-kernel relaxation in Cesaroni–Novaga is a−E(f), not a total-variation relaxation of the indicator formula on fractional functions.

**Theorem.** Under the stated smoothing assumption, for every a>0:

(i) 0<F(a)<a. The relaxed maximum is attained, and every maximizer has essentially bounded support (vanishes a.e. outside a bounded set). For all a,b>0,

    F(a+b)>F(a)+F(b).

(ii) Every maximizing sequence has a subsequence and translations which converge weakly in L² to a maximizer, with tight mass. Precisely, for every ε>0 there is R<∞ with limsup of the translated sequence's mass outside B_R at most ε. This is weak compactness modulo translations, not a claim of strong convergence of arbitrary density sequences.

(iii) The supremum over indicators of volume a equals the relaxed F(a). If additionally κ(B(0,δ))=0 for some δ>0, the indicator supremum is attained by a bounded measurable set. Every relaxed optimizer can be replaced by a bounded indicator optimizer with the same mass. This includes purely singular and mixed kernels. No claim that every relaxed optimizer is an indicator is made.

(iv) Under the origin-gap assumption, every minimizing sequence of sets has the weak compactness property in (ii); if a weak limit is an indicator then the translated sets converge in symmetric-difference volume. No assertion that all limits are indicators is required.

For example a sphere's uniform probability surface measure in R^m, m≥2, satisfies the assumptions with r=2; any symmetric mixture of such spherical laws with radii bounded below by a positive constant is also covered (even with unbounded radii). The theorem also applies to symmetric absolutely continuous kernels with an origin gap; prior relaxed existence in that case is credited as above.

## 2. Operator facts, positive energy, and continuity

T is positive, preserves nonnegative integrals and the unit upper bound, and is a self-adjoint contraction on L². These follow by Tonelli, symmetry, and Jensen. It is also a contraction on L¹. Fourier-Plancherel diagonalizes it with real multiplier φ(ξ)=∫cos(ξ·z)κ(dz). The Riemann–Lebesgue lemma for K_r implies |φ(ξ)|^r→0 as |ξ|→∞, so φ vanishes at infinity. Also |φ(ξ)|<1 for every ξ≠0: equality in the triangle inequality for the characteristic function implies e^{iξ·z} is a constant κ-a.s., so the r-fold convolution is supported on a countable union of hyperplanes, contradicting absolute continuity. In particular, a nonzero nonnegative L¹ fixed point of T cannot exist: from Tf=f its continuous Fourier transform vanishes at all nonzero frequencies, hence at zero, where it is its strictly positive integral.

For a bounded measurable B, T restricted to input and output in B is compact on L²(B). Truncate φ to the ball |ξ|≤M; the truncated multiplier lies in L² and its inverse Fourier transform k_M∈L², giving a Hilbert–Schmidt kernel 1_B(x) k_M(x−y)1_B(y). The operator norm of the discarded multiplier tends to zero. Therefore, if f_j converge weakly in L², then E(f_j 1_B)→E(f1_B); multiplication by 1_B preserves weak convergence, and a compact operator sends a bounded weakly convergent sequence to a norm-convergent one.

For 0≤f,g≤1 with finite mass,

    |E(f)−E(g)| = |∫(f−g)T(f+g)| ≤ 2||f−g||_1.

Thus F is nondecreasing and 2-Lipschitz: add mass in unused Lebesgue capacity (positivity ensures no energy decrease) or remove mass without changing the bounds, in either case changing the L¹ norm by exactly the mass difference. Infinite capacity is available because f integrable and ambient measure infinite. The same variation proves continuity at zero. For any f of mass a, truncate at B_R then add missing mass in a bounded disjoint ball of that volume; this compactly supported approximant has the same mass, and its L¹ distance from f is twice the discarded mass. Hence compactly supported functions suffice for computing F. Translate two such approximants far enough to have disjoint supports. The energy of the sum is at least their separate energies, because the cross term is nonnegative. Taking suprema proves F(a+b)≥F(a)+F(b). This uses no finite interaction-range hypothesis.

Always E(f)≤a since Tf≤1. And F(a)>0: choose any nonzero z in supp κ (such z exists because otherwise κ=δ_0, incompatible with smoothing), and an open ball B of volume at most a/2 and radius smaller than |z|/3. The union B∪(B+z) has volume at most a; its cross-correlation at displacement z equals |B|>0, and cross-correlation is continuous in displacement by translation continuity in L². An open neighborhood of z has positive κ measure by the definition of support. Thus its energy is positive; add remaining mass if needed.

## 3. Confinement of any existing optimizer

Let f∈A_a be a maximizer; existence will be proved without assuming this lemma's conclusion. First there are a number τ>0 and a bounded set C of positive finite measure with f≤1−τ and Tf≥τ a.e. on C. Otherwise Tf=0 a.e. on {f<1}, because {f<1,Tf>0} is the increasing union of finite-radius sets on which the two quantities 1−f and Tf are at least 1/j. Then ∫Tf=a concentrated on {f=1}; since Tf≤1 and |{f=1}|≤a, all inequalities are equalities. Hence f=1_{f=1}=Tf a.e., contradicting the fixed-point fact.

We deduce Tf≥τ a.e. on {f>0}. If the set where f>0 and Tf<τ had positive measure, some positive finite measure A inside it would have f≥η and Tf≤τ−η for some η>0, by countable exhaustion in thresholds and radius. A and C are disjoint up to null sets. Put h=1_C/|C|−1_A/|A|. For sufficiently small t>0 the density f+th is feasible with the same mass. Its first derivative at zero is 2∫h Tf≥2η>0, contradiction. Thus the claim.

Writing λ=τ, we have for every integer j≥1,

    T^j f ≥ λ^j  on {f>0}, almost everywhere.

Inductively this follows from the first case and from T^j f≥λ^j f everywhere a.e. (because f≤1, and positivity outside its support). Applying T gives T^{j+1} f≥λ^j Tf; positivity of T on equivalence classes follows from Fubini. The conclusion at j=r implies K_r*f≥λ^r on the essential support.

But K_r*f has a representative vanishing uniformly at infinity. Indeed approximate K_r in L¹ by a bounded compactly supported kernel k, to uniform error ≤||K_r−k||₁ since f≤1. If k supported in B_R and bounded by M, |k*f(x)|≤M∫_{B_R(x)} f(y)dy→0 uniformly as |x|→∞ by integrability of f. Taking approximation errors arbitrarily small proves the assertion. Therefore f vanishes a.e. outside a bounded ball. This argument works even when κ has unbounded support and K_r is unbounded.

The same fixed-point fact proves any attained energy satisfies E(f)<a: since ||f||²_2≤a and T self-adjoint contraction, equality E(f)=a forces ||f||²_2=a and Tf=f (e.g. ||Tf−f||²≤2||f||²−2E(f)=0). This is impossible for a>0.

## 4. Profile extraction and energy splitting

Let f_j∈A_a maximize asymptotically. Discard a finite prefix so E(f_j)≥c>0. We show there are R and η>0 and points x_j so ∫_{B_R(x_j)}f_j≥η.

In Fourier space Hölder's inequality for the finite measure |f̂_j|²dξ (unitary Fourier convention) gives

    E(f_j) ≤ ∫ |φ| |f̂_j|²
       ≤ (∫|φ|^{2r}|f̂_j|²)^{1/(2r)} ||f_j||_2^{2−1/r}.

Consequently

    c^{2r} ≤ a^{2r−1} ⟨f_j,T^{2r}f_j⟩
             ≤ a^{2r} ess sup (K_{2r}*f_j).

Here K_{2r}=K_r*K_r∈L¹ is nonnegative. Choose a bounded compactly supported approximation k≥0 such that ||K_{2r}−k||₁<c^{2r}/(2a^{2r}). Its convolution with each f_j differs uniformly by at most this error. Therefore some x_j has k*f_j(x_j)≥c^{2r}/(4a^{2r}), which is bounded above by ||k||∞ times the mass in a fixed ball around x_j. This proves nonvanishing.

Translate by x_j and pass to a subsequence weakly converging in L² to f (all L² norms at most √a). Positivity and upper bound pass to the limit by testing on finite-volume sets; integrating on balls and taking increasing radii gives ∫f=a_1≤a. Nonvanishing implies a_1≥η>0. Thus f∈A_{a_1}.

For R,L>0 decompose each translated f_j into i_j=f_j 1_{B_R}, o_j=f_j 1_{B_{R+L}^c}, and intermediate mass w_j supported in the annulus. Since discarding w_j changes energy by at most 2∫w_j,

    E(f_j)≤E(i_j)+E(o_j)+2⟨i_j,To_j⟩+2∫w_j.

Whenever x∈B_R and x+z∈B_{R+L}^c, |z|≥L, and so the cross term is at most a κ({|z|≥L}). Also E(o_j)≤F(a−∫_{B_{R+L}}f_j). Weak convergence on bounded sets gives convergence of all displayed ball and annulus integrals; local compactness gives E(i_j)→E(f1_{B_R}). Taking limsup yields

    F(a)≤E(f1_{B_R})+F(a−∫_{B_{R+L}}f)
             +2a κ({|z|≥L})+2∫_{B_{R+L}∖B_R} f.

For fixed L let R→∞, using integrability of f, continuity of F and the L¹ energy bound. Then let L→∞ using finiteness of κ. Result:

    F(a)≤E(f)+F(a−a_1)≤F(a_1)+F(a−a_1)≤F(a).

Every inequality is equality. In particular f optimizes its own positive mass and is boundedly supported by Section 3. The argument just given proves extraction of a positive-mass bounded profile for every positive mass, without first proving attainment at all masses.

## 5. Strict merging and no splitting

**Merging lemma.** Let f,g be boundedly supported nonnegative functions bounded by one and with positive integrals. There exists a translation g_h(y)=g(y−h) such that f and g_h have essentially disjoint supports and ⟨f,Tg_h⟩>0.

Choose any z∈supp κ with |z|>0 and let e=z/|z|. Write s=ess sup_{f>0} x·e and t=ess inf_{g>0} y·e, finite by boundedness. Choose ε>0 with 2ε<|z|. There exist points x and y in the strips x·e>s−ε and y·e<t+ε which are Lebesgue density points respectively of {f>c_f} and {g>c_g} for some c_f,c_g>0. This follows because the strips intersect positive support in positive measure by essential extrema, and each positive support is the countable union of strictly positive level sets. Take h=x+z−y. The essential leftmost projection of the translated g is t+h·e=t+x·e+|z|−y·e>s+|z|−2ε>s. Thus supports are separated by a positive slab and the sum remains bounded by one. At displacement z, the two positive level sets of f(u) and g_h(u+z)=g(u+z−h) both have density one at x; their intersection has positive measure in any sufficiently small ball. Hence H(z)=∫f(u)g_h(u+z)du>0. H is continuous by translation continuity in L² and Cauchy–Schwarz. Since z is in the support of κ, its neighborhood where H>H(z)/2 has strictly positive κ mass. Therefore ∫H dκ>0, proving the lemma. Symmetry makes the cross term in the energy of the sum twice this positive integral.

Suppose the extraction from Section 4 yields a_1<a, and write b=a−a_1>0. Apply exactly the same profile extraction to a maximizing sequence at mass b (no assumption of full attainment), yielding some b_1>0 and a bounded optimizer g of that mass with F(b)=F(b_1)+F(b−b_1). By the merging lemma,

    F(a_1+b_1)>F(a_1)+F(b_1).

With superadditivity, including F(0)=0, this gives

    F(a)≥F(a_1+b_1)+F(b−b_1)
          >F(a_1)+F(b_1)+F(b−b_1)=F(a_1)+F(b)=F(a),

a contradiction. Every extracted profile consequently has full mass a, proving attainment and the weak compactness assertion. Tightness follows because for any ε>0 some R satisfies ∫_{B_R} f≥a−ε and ball mass converges; ∫_{B_R^c} f_j≤ε+o(1). Compact support of every optimizer and strict F(a)<a follow from Section 3. With actual bounded optimizers at any pair of positive masses, the merging lemma proves strict superadditivity for every pair.

## 6. Indicator approximation and exact rounding for an origin gap

For any boundedly supported f∈A_a, choose a bounded cube B containing its essential support and partition B by successively finer dyadic subcubes. In each subcube Q choose a Lebesgue-measurable subset A_Q of measure ∫_Q f, possible by nonatomicity. Indicators g_j of the union have mass a and converge weakly in L²(B) to f. Indeed their integrals against dyadic-step functions agree at all sufficiently fine partitions, such functions are dense in L²(B), and norms are uniformly bounded. Extending by zero outside gives weak convergence in L²(R^m). Local compactness from Section 2 yields E(g_j)→E(f). Applying to the attained bounded optimizer proves equality of indicator and relaxed suprema. If weak convergence of a sequence of indicators of mass a is to an indicator 1_E of mass a, then ||1_{E_j}−1_E||²_2=2a−2∫1_{E_j}1_E→0, exactly symmetric-difference volume. Without such a limit, strong set convergence is not claimed.

Assume now κ(B(0,δ))=0 for some δ>0. We can round an arbitrary bounded optimizer exactly. In any maximizer f, Tf is constant a.e. on its fractional set A={0<f<1}, if A has positive measure. Proof: on nested sets A_j={1/j≤f≤1−1/j} of finite measure, for any bounded h supported in A_j with integral zero, both f±th are feasible for sufficiently small t. Therefore ∫h Tf=0. Testing differences of normalized indicators of positive-measure subsets proves Tf constant a.e. on A_j. Nestedness makes constants agree whenever sets have positive measure, and union over j≥2 covers A. If A has measure zero no rounding is needed.

Partition a bounded cube containing the optimizer support into finitely many measurable cells Q with diameter strictly less than δ. In one cell, let S=Q∩{0<f<1}; choose S'⊂S with |S'|=∫_S f. Replace f only on S by 1_{S'}, writing new g=f+h with ∫h=0 and supp h⊂Q. Then ∫h Tf=0 by the fractional-set constancy above. Moreover ⟨h,Th⟩=0: for any z outside B(0,δ), Q∩(Q−z)=∅, so the pointwise product vanishes; displacements inside the ball have zero κ mass. Thus E(g)=E(f) exactly, by symmetry. The new density is an optimizer, still supported in the original bounded cube and integer-valued on Q. Proceed through all cells, applying fractional-set constancy to the current optimizer each time. Previously rounded cells are untouched; finitely many iterations give a bounded indicator with the original mass and optimal energy. This proof applies irrespective of whether κ is singular or absolutely continuous. In particular it does not require positivity of the kernel near zero; its hypothesis is exactly the opposite, a genuine gap.

## 7. Examples, limitations, and relation to earlier work

For U,V independent uniform on the radius R sphere of R^m with m≥2, the dot product U·V/R² has a continuous density proportional to (1−t²)^{(m−3)/2} on (−1,1), from the distribution of the first coordinate on the sphere. The length |U+V|=R√(2+2t) consequently has a continuous density on (0,2R), and the sum is rotationally invariant. A rotationally invariant vector distribution with absolutely continuous radius and no atom at zero is absolutely continuous in R^m by polar integration. The same proof with deterministic radii R,S>0 uses |U+V|²=R²+S²+2RS t, giving an absolutely continuous sum (including R=S). Hence any mixture of uniform spherical laws with radii in [δ,∞) satisfies κ^{*2} absolutely continuous by conditioning on radii and integrating null-set probabilities, and has an origin gap. This includes the fixed-radius grasshopper problem and arbitrary mixtures, not necessarily bounded support.

For purely atomic measures, no convolution power is absolutely continuous, so the theorem does not address them. Nor does it address probability measures for which each convolution power has a singular component, arbitrary nonsymmetric kernels without first symmetrization, infinite-mass measures with integrable truncated first moment, arbitrary finite Radon measures, or shape and exact value of extremizers. In particular the classical one-dimensional fixed-jump obstruction does not contradict the assumptions.

The near-origin strict hypothesis used by Cesaroni–Novaga in their indicator theorem is separate from the origin-gap argument. Their concentration compactness for integrable kernels motivates this proof; our use of smoothed convolution powers yields local spectral compactness and confinement for singular kernels, while exact finite-cell rounding is available under the gap hypothesis. No new claim is made for their already covered absolutely continuous relaxed attainment. The direct prior of an exact equivalence or stronger theorem for smoothed Radon kernels is not established. Conventional search on December 26, 2026 used the exact source and combinations of “nonlocal isoperimetric”, “Radon measure”, “convolution power”, “absolute continuity”, “singular kernel”, and “existence minimizer”. Results included the primary paper and its integrable-kernel citations, not this exact smoothing-power condition. Novelty remains provisional and external peer review remains outstanding. No broad claim of solving the full open question is warranted.

End of manuscript.
