# Optimal bounded lawns exist: the Euclidean grasshopper problem in every dimension at least two

Research manuscript, 2026-12-26. The mathematical proof has passed two independent internal reviews; it has not been externally peer reviewed or Lean-formalized. Priority remains provisional. Addresses the attainment part of Goulko–Kent, *The grasshopper problem*, arXiv:1705.07621, §II (formal statement), and its higher-dimensional generalization in §VII. It does not identify the optimizing shape or exact optimal value. Proves that the density-relaxed maximum is always attained by a bounded indicator lawn, that every relaxed maximizer has bounded essential support, and gives strict superadditivity and a compactness principle. The separate source question whether a fractional density may also attain the maximum is not settled.

## 1. Statements

Fix m≥2, jump radius d>0, and lawn mass a>0. For a Lebesgue measurable density f:R^m→[0,1] with ∫f=a, let T be convolution by the uniform probability σ_d on the radius-d sphere, and define

    E(f)=∫ f(x) (Tf)(x) dx,     F(a)=sup{E(f): 0≤f≤1, ∫f=a}.

The success probability is E(f)/a. In dimension m=2,a=1 this is exactly the primary source Eq(2). Set F(0)=0.

**Theorem.** For all m≥2,d>0,a>0:
(i) There exists a bounded measurable lawn L with |L|=a such that E(1_L)=F(a); in particular density relaxation does not increase the maximum.
(ii) Every relaxed maximizer f has bounded essential support. If E_f={0<f<1}, then the fixed-distance pair measure of E_f×E_f is zero. Moreover Tf is constant almost everywhere on E_f when this set has positive measure. Consequently any measurable subset A⊂E_f of measure ∫_{E_f}f can replace the fractional portion by 1_A without changing optimal value; no assertion that every maximizer is binary.
(iii) F is nondecreasing and 2-Lipschitz, 0<F(a)<a, and strictly superadditive: F(a+b)>F(a)+F(b) for all a,b>0.
(iv) Every maximizing sequence has a subsequence, after translations, converging weakly in L² to a mass-a maximizing density. Along this subsequence the sequence is tight in mass. No strong L¹ convergence asserted for potentially fractional limits.

For m=1 nonattainment is known and the source already constructs a sequence approaching success one; our theorem needs m≥2 and does not change that case.

## 2. Jump operator facts

For real f,g∈L², the convolution T is self-adjoint and a contraction since σ_d is a symmetric probability measure. For nonnegative measurable f its definition is meaningful almost everywhere, and 0≤f≤1 implies 0≤Tf≤1 almost everywhere. For f∈L¹ nonnegative, Tonelli gives ∫Tf=∫f; likewise convolution by σ_d preserves almost-everywhere inequalities (Lebesgue measure is translation invariant, so integral of convolution of the indicator of any null set is zero). For f,g bounded by 1 and integrable we have

    |E(f)−E(g)|≤2 ||f−g||_1                                        (1)

by writing difference ⟨f−g,Tf⟩+⟨g,T(f−g)⟩ and self-adjointness/absolute integrability. If f≤g then E(f)≤E(g).

Two additional analytic facts are crucial:

1. The Fourier multiplier of T is φ(ξ)=∫exp(i ξ·z)σ_d(dz), real and radial, tending to 0 as ||ξ||→∞ when m≥2. Indeed rotate ξ to the first coordinate and use the absolutely continuous projection of uniform sphere measure, whose density on (−d,d) is proportional to (1−(t/d)^2)^((m−3)/2), integrable for m≥2; the one-dimensional Riemann–Lebesgue lemma applies. Also φ(ξ)<1 at every ξ≠0, because the cosine is strictly less than 1 on a positive-measure interval under that continuous coordinate density. Thus Tf=f for an integrable f with positive mass is impossible: Fourier transforms would give (1−φ(ξ))f_hat(ξ)=0, so f_hat vanishes off the origin and continuity then gives f_hat(0)=0, contrary to positive mass.

   For any fixed bounded measurable set B, the operator T restricted to inputs supported in B is compact from L²(B) to L²(R^m). To see this, replace multiplier φ by φ times the indicator of the frequency ball of radius K. This multiplier is L², so its inverse Fourier kernel is L² by Plancherel; the corresponding convolution restricted to inputs in B is Hilbert–Schmidt with squared kernel norm |B| times that L² norm. The operator norm error is bounded by sup_{||ξ||>K}|φ(ξ)|→0, proving compactness. Consequently if f_j converges weakly in L² globally to f, then for any fixed ball B,

       E(f_j 1_B)→E(f 1_B),                                      (2)

   by weak convergence of the truncated inputs and strong convergence of their T-images.

2. The double-jump convolution σ_d*σ_d has a compactly supported nonnegative L¹ density K, supported in the ball of radius 2d. Indeed let U,V independent uniform on the unit sphere. Their inner product has the same continuous density described above with d=1, and the length of d(U+V) is d√(2+2 U·V). Thus the radius has an absolutely continuous law on (0,2d) with neither endpoint atom. The vector law is rotationally invariant, so at each positive radius its angular law is uniform, and polar integration gives a Lebesgue density (radial density divided by the sphere-area factor r^(m−1)). It integrates to 1. In particular T² f=K*f. For any integrable bounded f,

       K*f(x)→0 uniformly as ||x||→∞.                              (3)

   Proof: approximate K in L¹ by bounded kernels supported in B(0,2d), with error in sup norm ≤||f||∞||K−K_bounded||₁. For each bounded kernel the convolution is bounded by its sup norm times the mass of |f| in B(x,2d), tending uniformly to zero as ||x||→∞. This proves (3), with a pointwise representative; all later inequalities hold almost everywhere.

## 3. Preliminary properties of F

F(a)≤a since Tf≤1. For positive a one can take two small disjoint balls of total volume≤a, centered at separation d, with positive cross energy. To verify positivity choose their radii small and fixed positive. A jump in an open angular neighborhood of the center-to-center direction yields overlapping translated balls of positive volume, and that angular neighborhood has positive σ_d measure. Add any remaining mass in a bounded set outside the balls to get E>0.

F is nondecreasing: any admissible f of mass a can be increased to an admissible g of mass b≥a without exceeding 1, using the infinite capacity of the ambient space (choose a sufficiently large ball B with ∫_B(1−f)≥b−a and add a suitable constant multiple of (1−f)1_B). Then E(g)≥E(f). Conversely if g has mass b>a, f=(a/b)g is admissible at mass a, and (1) gives E(g)≤F(a)+2(b−a). Taking sup proves Lipschitz continuity including at zero.

For each mass a, the supremum is unchanged if one restricts to densities with bounded support. In fact truncate any admissible f to a large ball, then fill the omitted mass in a bounded set where capacity remains (e.g. outside the truncation ball); the L¹ distance to f is at most twice the omitted mass, so (1) gives energy arbitrarily close. Taking bounded near-maximizers of masses a,b and translating their supports to mutual separation greater than d yields

    F(a+b)≥F(a)+F(b).                                             (4)

This does not use existence of maximizers.

## 4. Any existing optimizer is bounded

Assume f is a maximizer of positive mass a. We prove essential boundedness of its support without assuming regular boundary, connectedness or binary values.

First Tf is positive on a positive-measure subset of the capacity set {f<1}. Otherwise Tf=0 almost everywhere there, so is concentrated on {f=1}. Since ∫Tf=a, Tf≤1 and |{f=1}|≤a, all inequalities are equalities: |{f=1}|=a, f=1_{f=1} almost everywhere, and Tf=1 there (because its integral over that set equals its measure). Hence Tf=f, contradicted by the Fourier argument in §2. Therefore there exist ε>0, λ>0 and a measurable set B of positive finite measure with f≤1−ε and Tf≥2λ on B, by countable unions and restricting to a finite ball.

We claim Tf≥λ almost everywhere on {f>0}. Otherwise there exists ε'>0 and a set A of positive finite measure where f≥ε' and Tf<λ. A and B are disjoint by their potential bounds. Let h=1_B/|B|−1_A/|A|. For sufficiently small t>0, 0≤f+t h≤1 and ∫h=0. Its energy changes by

    E(f+t h)−E(f)=2t∫h Tf+t²⟨h,Th⟩.

The linear coefficient is strictly positive, while the quadratic term finite (h∈L²). This contradicts maximality. Thus the claim holds.

Since f≥0, f Tf≥λ f almost everywhere. Also f Tf≤Tf from f≤1 and Tf≥0. Apply the positive operator T:

    T²f ≥ T(f Tf) ≥ λ Tf ≥ λ²   almost everywhere on {f>0}.       (5)

By (3), T²f=K*f is uniformly below λ² outside some bounded ball. Hence f vanishes almost everywhere outside that ball. This proves bounded support. It also shows why the argument fails in dimension one, where σ_d*σ_d is atomic rather than smoothing.

## 5. Compact profile extraction

Take a maximizing sequence f_j of mass a>0. We show there is always a nonzero translated weak profile which is itself a maximizer for its own mass.

By positivity F(a)>0, for all sufficiently large j, E(f_j)≥c>0. Cauchy–Schwarz and f_j≤1 give

    E(f_j)^2 ≤ ||f_j||_2² ||Tf_j||_2²
             ≤ a ⟨f_j,T² f_j⟩
             ≤ a² ||K*f_j||_∞.

Thus ||K*f_j||∞≥c²/a². Approximate K by a bounded nonnegative kernel K_M supported in B(0,2d) with ||K−K_M||₁<c²/(4a²), uniformly for all j because 0≤f_j≤1. By the preceding lower bound, there exist translations x_j so that ∫_{B(x_j,2d)} f_j≥c²/(4a²||K_M||∞)>0 after enlarging constants. Shift f_j by x_j to center these balls at the origin; masses and energies unchanged. Uniform L² bound ||f_j||₂²≤a yields a weakly convergent subsequence in L² to some f. The weak limit satisfies 0≤f≤1 almost everywhere (closed convex constraint in L²), and ∫f≤a by testing indicators of balls and monotone convergence. The positive mass lower bound on B(0,2d) passes to the weak limit, so a_1:=∫f>0.

For each fixed R>0 decompose f_j=u_j+v_j+w_j by restrictions to B(0,R), annulus R<||x||≤R+2d, and outside B(0,R+2d), respectively. Spheres in these definitions have zero Lebesgue measure. Since supports of u_j and w_j are separated by at least 2d>d, their cross interaction is zero. Removing v_j changes the energy by at most 2||v_j||₁ by (1), since 0≤u_j+w_j≤1. Thus

    E(f_j)≤E(u_j)+F(∫w_j)+2∫v_j.

By (2), E(u_j)→E(f1_{B(0,R)}). The masses of u_j,v_j converge to those of the corresponding restrictions of f by weak convergence; ∫w_j=a−∫u_j−∫v_j thus has the corresponding limit. Lipschitz continuity of F gives

    F(a)≤E(f1_{B(0,R)})+F(a−∫_{B(0,R+2d)}f)+2∫_{R<||x||≤R+2d}f.

Now let R→∞. By (1) and integrability, E(f1_B)→E(f), annulus mass→0, and F continuous. Hence

    F(a)≤E(f)+F(a−a_1)≤F(a_1)+F(a−a_1)≤F(a),                    (6)

where last inequality is (4). All inequalities are equalities, and E(f)=F(a_1): the extracted nonzero profile is a genuine optimizer of its own mass. Section 4 gives bounded support for this profile. No assumption of tightness of the initial sequence and no use of a full concentration-compactness theorem were needed.

## 6. Rule out splitting and prove existence

We need a strict interaction lemma for two compact optimizers. Suppose f,g have strictly positive masses and bounded essential supports. Then there is a translation g_h(x)=g(x−h) for which the supports of f,g_h are disjoint (even separated by a positive gap) and ⟨f,Tg_h⟩>0.

Proof. Fix a unit vector e. Write M=ess sup{e·x:f(x)>0} and m_0=ess inf{e·y:g(y)>0}, both finite. Choose a small η∈(0,d/4). There exist positive-measure sets f≥ε_1 in the strip e·x>M−η, and g≥ε_2 in the strip e·y<m_0+η for some positive ε_1,ε_2, by definitions and countable unions. Choose Lebesgue density points x_0,y_0 of these sets within their strips. Set h=x_0+d e−y_0, so y_0+h=x_0+d e. Then the projected support gap is

    ess inf_{g_h>0} e·y − ess sup_{f>0} e·x
       =m_0+e·h−M>d−2η>0.

For all sufficiently small r>0, the two sets of positive density around x_0 and y_0 can be translated to the same ball centered at x_0, with intersection of positive volume, since each occupies more than 3/4 of that ball. Therefore

    H(de):=∫ f(x) g_h(x+de)dx >0.

The function H(z)=∫ f(x)g_h(x+z) dx is continuous in z, because f bounded and translations continuous in L¹ for g_h. Thus H>0 on an open neighborhood of de, whose intersection with the jump sphere has positive σ_d measure. This proves ⟨f,Tg_h⟩=∫H(z)σ_d(dz)>0, by symmetry. Since supports are disjoint, f+g_h≤1. Therefore if f,g are optimizers of masses a_1,a_2,

    F(a_1+a_2) ≥ E(f+g_h) = F(a_1)+F(a_2)+2⟨f,Tg_h⟩
                > F(a_1)+F(a_2).                               (7)

We emphasize: this strict inequality so far requires optimizers for the two masses and does not presuppose global existence at every mass.

Return to the extracted profile f of §5. If a_1<a, put b=a−a_1>0. Independently take a maximizing sequence at mass b and apply §5; it yields a nonzero bounded maximizing profile g of mass b_1>0, with

    F(b)=F(b_1)+F(b−b_1).

By (6), F(a)=F(a_1)+F(b). However, apply (7) just to the already existing bounded optimizers f,g, and ordinary superadditivity (4) with the remaining mass b−b_1≥0:

    F(a)≥F(a_1+b_1)+F(b−b_1)
         > F(a_1)+F(b_1)+F(b−b_1)=F(a),

contradiction. Hence a_1=a, and f is a global maximizer of that mass. Because the initial sequence was arbitrary, this also establishes the subsequential translation/weak compactness statement. Tightness along this subsequence follows from ∫f_j=a and weak convergence tested against ball indicators: for any ε choose R with ∫_{B_R} f≥a−ε/2, then eventually ∫_{B_R}f_j≥a−ε. All earlier finite terms can be handled by increasing R if desired.

We can now invoke (7) for all positive pair masses, yielding strict superadditivity unconditionally. Finally F(a)<a: equality for the existing optimizer would force f(1−Tf)=0 almost everywhere, hence Tf=1 almost everywhere on {f>0}. Since ∫Tf=a and |{f>0}|≥∫f=a, equality would force |{f>0}|=a, f binary there, and Tf=f, again contradicted by Fourier. Thus 0<F(a)<a.

## 7. Exact binary rounding of every optimal density

A density maximizer exists by §6 and has bounded essential support by §4. Let E={x:0<f(x)<1}, E_j={x:1/j≤f(x)≤1−1/j}, j≥3, so E_j increase to E. These measurable sets have finite Lebesgue measure.

Let J be the symmetric locally finite Borel pair measure on R^m×R^m given by

    ∫Φ(x,y) J(dx,dy) = ∫ dx ∫ σ_d(dz) Φ(x,x+z).

It has both marginals Lebesgue measure, and is concentrated on the fixed-distance relation ||x−y||=d. In particular it is singular relative to product Lebesgue measure, because every x-fiber is a sphere of measure zero. The quadratic energy ⟨h,Th⟩ equals ∫h(x)h(y)J(dx,dy) for bounded compact-support real h, by definition and symmetry. We prove J(E×E)=0.

If this mass were positive, some E_j×E_j would have positive mass by monotone convergence. Partition R^m into countably many disjoint small cubes of diameter strictly less than d; each self-pair cube×cube has zero J mass. Therefore there exist distinct cubes whose E_j intersections U,V satisfy J(U×V)>0. U,V are disjoint measurable finite positive-volume sets (marginal domination), with J(U×U)=J(V×V)=0.

Claim that there are bounded functions b supported in U and c supported in V, each of integral zero, such that ∫b(x)c(y)J(dx,dy)≠0. Indeed, suppose all such centered products gave zero. For measurable A⊂U, B⊂V, apply this to b=1_A−(|A|/|U|)1_U and c=1_B−(|B|/|V|)1_V to deduce

    J(A×B)= (|A|/|U|) J(U×B) + (|B|/|V|) J(A×V)
            − (|A||B|/(|U||V|)) J(U×V).

By uniqueness of finite signed measures from rectangular sets, J restricted to U×V would equal the sum of two product measures (normalized Lebesgue in U times the V marginal, and U marginal times normalized Lebesgue in V) minus a constant times normalized product Lebesgue. Both marginals are dominated by Lebesgue. Therefore the right-hand side is absolutely continuous relative to product Lebesgue, contradicting its positive mass on the null fixed-distance relation. The claim follows.

After possibly negating c, put h=b+c with positive cross ∫b(x)c(y)J>0. The self terms on U×U and V×V vanish, so ⟨h,Th⟩>0. Also ∫h=0, and h bounded supported in E_j ensures f±t h both feasible for sufficiently small t>0. For a maximizer both energy changes must be nonpositive; their sum is 2t²⟨h,Th⟩>0, contradiction. This proves J(E×E)=0.

Moreover, for every bounded integral-zero h supported in E_j, feasibility of ±t implies ∫h Tf=0 by the first derivative at zero. On each positive-measure E_j this implies Tf is almost everywhere constant there (test differences of normalized indicators of finite measurable subsets, or centered Tf itself); the constants coincide on nested positive sets, thus Tf=λ_E almost everywhere on E if E has positive measure.

Lebesgue measure is nonatomic, so choose A⊂E with |A|=∫_E f (finite between 0 and |E|). Define g=f on E^c and g=1_A on E. Then g is binary almost everywhere, has mass a, is boundedly supported, and h=g−f is supported in E with integral zero. By the constant-potential identity ∫h Tf=0, and by zero pair measure ⟨h,Th⟩=0. Hence E(g)=E(f). If E has measure zero no rounding needed. This completes the Euclidean theorem.

## 8. Source and prior scope

- O. Goulko and A. Kent, *The grasshopper problem*, Proc. R. Soc. A 473 (2017), 20170494, arXiv:1705.07621, https://arxiv.org/pdf/1705.07621. The formal variational problem (printed p3, PDF index2, Eq1–3) explicitly asks for supremum and whether any density attains it. The source's higher-dimensional discussion on printed p13 treats m=1 by sequence of periodic intervals approaching retention one and calls higher dimensions harder. The theorem above proves attainment in the entire Euclidean m≥2 range, with compact support and binary optimum, but not the optimum value/shape. The source additionally asks whether a genuinely nonbinary density can attain optimum; our rounding does not answer possible coexistence. We distinguish this from the proven existence of a binary optimizer.
- D. Llamas, J. Kent-Dobias, K. Chen, A. Kent, O. Goulko, *Origin of symmetry breaking in the grasshopper model*, arXiv:2311.05023, and D. Chistikov et al., *Globe-hopping*, arXiv:2001.06442, address shape/symmetry and sphere variants; their results are not claimed here. Classical concentration/compactness philosophy, Fourier decay and Hilbert–Schmidt operator approximation are standard ingredients. The key mechanism is the two-step smoothing confinement for existing profiles, enabling strict no-splitting without assuming existence at all masses, and singular-pair centered perturbation for exact binary rounding.
- A. Cesaroni and M. Novaga, *The isoperimetric problem for nonlocal perimeters*, Discrete Contin. Dyn. Syst. Ser. S 11 (2018), 425–440, DOI 10.3934/dcdss.2018023, arXiv:1707.06504, https://arxiv.org/pdf/1707.06504. Their Proposition 5.4 and Theorem 5.6 establish compact support and existence for relaxed minimizers with nonnegative integrable interaction kernels; Theorem 5.7 establishes a compact indicator minimizer under additional strict near-origin condition (38). Their Introduction explicitly leaves the problem of Radon-measure kernels beyond function kernels for consideration and cautions that compactness is not expected in general. The current jump kernel σ_d is a singular finite Radon measure, not an L¹ function, and puts no mass near the origin. The lattice/cluster and variational methods in their integrable-kernel setting are prior. The present theorem settles the fixed-radius spherical-measure subclass of that broader question, using double-jump regularization and a singular-pair rounding argument; no claim about arbitrary Radon measures.
- Conventional indexed searches of source/title and phrases 'grasshopper problem existence optimizer', 'supremum attained', 'compact support maximizer', and 'bang-bang lawn density' on 2026-12-26 identified original source and subsequent related works, not an exact existence theorem. A comprehensive proof-archive priority check has not been completed; no claim of first proof or external verification is made. This internally reviewed proof is offered for independent expert scrutiny.
