# Fisher-information contraction for every finite microcanonical angular-refresh process: exact radial criterion and hard-sphere specialization

Status: candidate structural theorem; independent audits required. The hard-sphere monotonicity part is a prior-aware specialization of a now-developed Fisher information theory; **no first resolution claim** for original Mishler–Mouhot Remark 7.2(3). The distinct result is the exact radial necessary-and-sufficient criterion for an arbitrary density on a finite momentum-energy sphere, with explicit variational constant bounds and arbitrary interaction graph, not its numerical sharp value.

## 1. Source and preceding results

Stéphane Mischler and Clément Mouhot, *Kac's Program in Kinetic Theory*, Inventiones Math. 193 (2013), 1–147, https://arxiv.org/abs/1107.3251, direct current PDF printed p.5 Eq.(1.4) defines HS as B(|v−v*|,cos θ)=C|v−v*|, C>0, independent of angle. Printed p.84 Remarks 7.2(3) asks uniform-in-time and particle-count Fisher-information bounds for this finite jump process; p.87 Lemma 7.4 proves monotonicity for Maxwell molecules. Their setup fixes energy and momentum, with uniform sphere as reference and tangential Fisher gradient. Their later entropy relaxation argument is conditional on a uniform Fisher bound, and is not independently reproved here.

Important recent prior: Cyril Imbert, Luis Silvestre and Cédric Villani, *On the monotonicity of the Fisher information for the Boltzmann equation*, https://arxiv.org/abs/2409.01183, current direct PDF Theorems 1.1–1.2, Prop.9.11. They prove the nonlinear Boltzmann Fisher decay for physical kernels by lifted two-particle dissipation; their angular condition uses even functions f(σ)=f(−σ) and for constant kernel gives Λ_b≥d, ensuring power exponents |γ|≤2√d in that symmetric framework. The 3D hard-sphere constant-angle case is explicitly credited. Physical hard spheres outside three dimensions may have different angular kernel (ISV p.2), so our all-d constant-angular result concerns the literal model (1.4), not every physical cross section. Nicolas Fournier and Stéphane Mischler, *Propagation of chaos for the homogeneous Boltzmann equation with moderately soft potentials*, https://arxiv.org/abs/2512.24065, §§2,4 Lemma 2.1 and Theorem 4.1, apply ISV to the finite exchangeable Euclidean Kac system and establish uniform Fisher monotonicity for moderately soft potentials, with iid initial law; their paper explicitly credits the lifted two-particle result. Transfer to fixed momentum-energy by radial conditioning is an established strategy (Mischler–Mouhot Lemma 7.4). Thus the hard-sphere specialization here should be understood as a direct self-contained elementary alternative in a prior-developed theory. Distinct result below is exact necessity and sufficiency for arbitrary scalar radial profiles on the finite sphere under **all densities, not just exchangeable**, using constrained score optimization; sufficiency for all pair coefficients and full arbitrary graph. No claim that ISV angular theorem is new.

Live math repository exact source ID 1107.3251 returned zero in preliminary check; repeat gate before release. Indexed searches for microcanonical hard-sphere Fisher and arbitrary-density radial refresh found the above primary prior, not matching exact projected-score criterion. Complete direct specialist indexes not exhausted; no first-priority guarantee.

## 2. Precise theorem

Fix spatial d≥2, number N≥2, total momentum p∈R^d and energy E>|p|²/N. Let M be the sphere {V=(v_1,…,v_N): Σv_i=p, Σ|v_i|²=E}; after centering it is the sphere of radius R=√(E−|p|²/N) in the d(N−1)-dimensional linear subspace of zero total momentum. Write μ for normalized surface measure. Define I(f)=∫_M |∇_M f|²/f dμ =4∫|∇_M √f|² dμ (infinite unless √f∈H¹), for probability densities, and use the natural infinite-value convention for singular laws.

For pair i,j put w=(v_i−v_j)/√2, r=|w|∈[0,R]. Let P_{ij} average over all directions of w while keeping its length and the orthogonal coordinates fixed, with probability measure on S^{d−1}. Let a:[0,R]→[0,∞) be continuous, positive on (0,R), and C¹ on (0,R). Define the pair generator on densities and functions L_{ij}=a(r)(P_{ij}−Id). It is bounded on L¹, preserves μ and is selfadjoint in L² since a(r) commutes with P. Zero rate is trivially allowed as a separate case.

For a positive smooth angular density q on S^{d−1} of normalized mean 1 define

D(q)=∫ (q−1)²/(q+1), J(q)=∫ (q+1)|∇_ω log q|², H(q)=2D(q)/(2+D(q)).

Set C_d=inf_{q>0 smooth, E q=1, q nonconstant} J(q)/H(q). The constant obeys 2(d−1)≤C_d≤4(d−1).

For N≥3 the single-pair semigroup contracts Fisher information for every initial density (every t≥0) **if and only if**

(1−r²/R²) [r a'(r)/a(r)]² ≤ C_d   for every 0<r<R.                           (1)

For N=2 the radius is constant and contraction holds for every rate. In any finite weighted interaction graph, if each nonzero pair rate meets (1), their sum (including arbitrary nonnegative fixed coefficients) contracts I for all initial densities. In the class of all such graphs no weaker pointwise criterion can guarantee contraction, since already one active pair is admissible. We do not assert that (1) is necessary separately for each pair in a specified many-pair complete graph.

In particular a(r)=c r^γ, γ≥0, contracts for all densities for γ≤√(2(d−1)) and fails already for a single pair when γ>2√(d−1); the exact single-pair transition is γ²=C_d, including equality. This follows from taking r→0 in (1). For d=3 the hard-sphere γ=1 lies securely in the contracting range. The actual all-density threshold is defined variationally, not claimed numerically equal to either bound. Negative unbounded powers at zero are not in the stated bounded-rate class.

## 3. Sphere geometry and fiber score splitting

Center V by p/N. The pair relative subspace W={v_i=u/√2,v_j=−u/√2, all others zero} is d-dimensional, isometric to R^d. Decompose V=(w,z) orthogonally, z∈R^{d(N−2)}. For N≥3, on the full-surface-measure regular chart |z|<R, w=r(z)ω with r=√(R²−|z|²)>0, ω∈S^{d−1}. The exceptional locus r=0, and the point z=0 in the base, cause no integration problem. The induced metric in z coordinates is I+zzᵗ/r², inverse G(z)=I−zzᵗ/R²; angular metric is r² times unit metric, with orthogonal splitting since dω perpendicular to ω. Surface measure is a constant times Rr^{d−2} dz times normalized angular measure, by determinant √det(I+zzᵗ/r²)=R/r times angular factor r^{d−1}. Write |u|_G²=uᵗGu for covectors on the base. Then

|dr|_G²=1−r²/R².

For a positive density f(z,ω), let m(z)=E_ω f(z,ω), q=f/m, E q=1. Since every pair update preserves z, m is constant in time for this pair semigroup. Its conditional angular law solves

∂_t q=a(r)(1−q),  q_t=e^(−at)q_0+(1−e^(−at)).

For smooth f and rates away from degeneracies, let g=d_z log q, h=∇_ω log q. Then E qg=0 by differentiating E q=1. Splitting the tangential Fisher integral fiberwise, using E qg=0 to cancel the cross term with d_z log m, gives

I(f)=∫ m [|d log m|_G² + E q|g|_G² + r^(−2) E q|h|²] dμ_base.

The first term is time-independent. Differentiate the remaining terms: ∂_t g=(1/q−1) da−(a/q)g and ∂_t h=−(a/q)h. Thus exact derivative of the time-dependent fiber contribution divided by m is

−a E[(q+1)|g|_G²]+2 E[(1−q)⟨g,da⟩_G] −(a/r²) J(q).         (2)

This is local, uses no integration by parts, and includes variations of the collision rate.

## 4. Exact constrained optimization

At each fixed z optimize the first two terms of (2) over all angular covectors g satisfying E qg=0. Let weighted real inner product (u,v)_q=E[(q+1)uv], b=(1−q)/(1+q), c=q/(1+q). Then the scalar constraint is orthogonality to c. Orthogonally project b onto c^⊥, denoting b_*.

With u=E[q/(q+1)] and D=D(q)=2−4u,
||b||_q²=D, (b,c)_q=2u−1=−D/2, ||c||_q²=1−u=(2+D)/4.

Therefore

||b_*||_q² = D−D²/(2+D)=H(q).

In the vector inner product combine G and the angular weight. Completing the square on the constrained subspace yields exactly

max_g {−a||g||²+2⟨g,b da⟩}= |da|_G² H(q)/a,

attained at g=(da/a)b_*. Consequently (2) ≤ a/r² [r²|d log a|_G² H(q)−J(q)]. This is nonpositive at every regular fiber precisely when (1) holds for all r, with q arbitrary. The q=1 fiber contributes nonpositively directly (D=J=0; g may be nonzero at an isolated fiber but then its quadratic term is nonpositive). The constant C_d is positive, shown next.

## 5. Explicit universal bounds

Put A=E√q. Cauchy–Schwarz gives A²≤E[q/(q+1)] E[q+1]=2u. Thus D≤2(1−A²)=2 Var(√q). Standard Poincaré on the unit S^{d−1} has gap d−1, so J≥4E|∇√q|²≥4(d−1) Var(√q)≥2(d−1)D≥2(d−1)H. This proves lower bound.

For upper bound take q(ω)=1+εω_1, |ε|<1. It has mean 1. Expanding uniformly as ε→0 gives D∼(ε²/2)Eω_1², H∼D, and J∼2ε² E|∇ω_1|². Since the coordinate eigenvalue is d−1, J/H→4(d−1). Hence upper bound. There is no claim C_d equals this upper bound or is attained. For even q the same Poincaré argument gives ≥4d and near a degree-two harmonic gives ≤8d, consistent with prior ISV constant-kernel symmetric sufficient bound. We do not require the even class or give a sharp evaluation for it. In particular in d=3, if γ>√8 then nonexchangeable single-pair contraction must fail, although the prior even-function criterion allows up to √12; there is no contradiction because these are different state classes.

## 6. All-time sufficiency for rough finite-energy densities

First a bounded Lipschitz rate a(r), constant near the endpoints if needed, satisfying (1) almost everywhere, and smooth strictly positive f_0. Formula for the exact pair semigroup preserves strict positivity. P_{ij} is also Haar averaging of the rotation subgroup acting on W, so maps smooth functions to smooth functions globally. The pair solution is globally Lipschitz on the compact sphere; the explicit formula is differentiable in t into W^{1,∞} (bounded Lipschitz rate and P f_0), and all derivative formulas hold almost everywhere. Because f_t has uniformly positive lower and finite W^{1,∞} bounds on compact time intervals, differentiating I under the full sphere integral is justified; the regular coordinates give (2) almost everywhere. The discarded first term is independent of t, and no boundary integration is used. Thus I decreases.

For merely continuous endpoint rates a with stated interior regularity, clamp r to [ε,R−ε], and take a_ε(r)=a(clamped r). This rate is bounded Lipschitz and positive, constant outside interior interval; its derivative is unchanged inside and zero outside, so (1) holds almost everywhere. Uniform convergence a_ε→a follows from continuity. The pair solutions converge in L¹ (in fact operator norm via generators or explicit formula). Fisher lower semicontinuity holds in L¹: √f_n→√f in L² by (√x−√y)²≤|x−y|; bounded energies give weak H¹ compactness and lower semicontinuity of the Dirichlet norm. This proves contraction on smooth positive f for a. Finally any finite-I density f is approximated by smooth strictly positive densities f_n with √f_n→√f in H¹ (e.g. heat smoothing √f, add positive ε, square and normalize). L¹ contractivity of the Markov semigroup and lower semicontinuity give I(f_t)≤I(f_0). If I(f_0)=∞ nothing is required for the inequality at t=0; monotonicity thereafter follows by applying the result from each later finite-I time. The N=2 case is immediate from constant a and pure angular information contraction (the base is absent, or by convexity of I under angular averaging).

For finitely many pairs, each generator is bounded on L¹ with norm at most 2 sup a. Trotter product formula for finite sums of bounded operators yields convergence in L¹ operator norm of alternating pair semigroups over steps t/k, iterated k times. Each factor contracts I, and lower semicontinuity preserves the inequality in the limit. This is the exact process semigroup since the bounded generator sum defines the conservative pure jump process. Arbitrary weights and graph topology require no exchangeability.

## 7. Necessity, via a smooth local realizing density

Suppose (1) strictly fails at r_0∈(0,R). Choose z_0 with |z_0|²=R²−r_0², possible for N≥3. Since local factor L=r_0²|d log a(z_0)|_G² exceeds the infimum C_d, choose a nonconstant smooth q_0>0 with E q_0=1 and J(q_0)/H(q_0)<L. Let b_* be the projected optimizer for q_0 above and set v(ω)=q_0(ω)b_*(ω); E v=0. Choose a smooth scalar φ on a small base neighborhood with φ(z_0)=0 and dφ(z_0)=d log a(z_0). The family q(z,ω)=q_0(ω)+φ(z)v(ω) has E q=1, is strictly positive after shrinking the neighborhood, and realizes g(z_0)=(da/a)b_* exactly. Hence (2) is strictly positive there by the strict threshold violation. The integrand of (2) is continuous locally because a C¹, q smooth, and r>0, so the positivity persists in a small open base neighborhood.

Extend this q smoothly to the whole sphere by using a smooth cutoff supported in the original regular base chart, interpolating with the constant angular density 1; positivity and angular normalization are preserved by convex combinations. Near both singular radial endpoints q=1. Choose a nonnegative smooth base bump m supported within the positive neighborhood, add a sufficiently small positive constant everywhere, then normalize ∫m dμ_base=1. All is smooth on the full sphere since q=1 off compact regular base support and m is constant near excluded loci. For this f=mq, the integrated derivative at zero is strictly positive: derivative (2) multiplied by m has positive portion on the bump, and any negative portion of (2) is bounded and supported in the fixed regular compact patch, and is multiplied by the arbitrarily small positive baseline. The base marginal gradient, potentially large in the concentration construction, contributes only the time-independent first term and thus does not affect the derivative. Explicit pair evolution leaves q=1 outside that patch, so derivative under the integral requires rate smoothness only inside it, even if its endpoint derivative is singular. The constructed f is smooth positive and finite-I; I(f_t)>I(f_0) for sufficiently small t>0. This proves necessity for the single pair. Notice that testing only f approximately constant globally would not justify this localized optimal-score conclusion; the base bump is essential.

## 8. Hard-sphere application and scope

For literal MM hard-sphere kernel (1.4), normalizing angular probability and using relative coordinate w gives a(r)=constant·r. Then (1) follows from L≤1≤2(d−1). Thus for all N, all fixed momentum-energy spheres and every finite-I initial density,

I(f_t)≤I(f_0)  for all t≥0.

In particular sup_N I(f_0^N)/N<∞ implies sup_{N,t} I(f_t^N)/N<∞; this is exactly the propagation-type uniform estimate sought in Remark 7.2(3). We do not independently claim uniform initial conditioned-product Fisher bounds from a bare one-particle assumption, or prove the other assumptions of the source's subsequent entropy relaxation theorem; those remain the source's setting. Prior ISV two-particle theory plus the standard MM conditioning method and Fournier–Mischler tensorization already give related/implicational routes to this hard-sphere conclusion, so credit them and label this specialization prior-aware, not a new first solve. The broader theorem's distinct content is necessity, projected optimal angular denominator, exact variational threshold and nonexchangeable microcanonical arbitrary radial rates, with arbitrary pair graphs in the sufficient direction. No nonconstant angular generalization, numerical optimum C_d, or unbounded collision-rate result is asserted.