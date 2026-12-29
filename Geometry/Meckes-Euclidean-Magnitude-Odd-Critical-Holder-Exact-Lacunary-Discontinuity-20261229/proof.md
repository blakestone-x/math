# Critical odd-dimensional Hölder discontinuity of Euclidean magnitude: the exact regularity threshold

Frozen December 29, 2026. This is the remaining endpoint of the already published Euclidean hypersurface magnitude results, not a new general magnitude discontinuity claim. Negative companion immutable https://github.com/blakestone-x/math/tree/bb847b097a3b35fcf1b247685116738edb22b7e1/Geometry/Meckes-Euclidean-Magnitude-Convex-Flattening-and-Smooth-Near-Isometric-Spheres-20261229 . Positive and noncritical sharp regularity companion immutable https://github.com/blakestone-x/math/tree/82ea93adcc5567fb63a43b88603a2f08f86fa64b/Geometry/Meckes-Euclidean-Magnitude-Sharp-Regularity-Threshold-Smooth-Hypersurfaces-20261229 . The companion proofs were independently reviewed. The published fractional result explicitly left the odd C^{m,1/2} endpoint open. The new lacunary construction was suggested by independent background research on December 29 at 18:19 UTC; independently reconstructed and rigorously specified here.

Sources and priority: Meckes1904.08923v2 Conj10 bi-Lipschitz continuity; Pendyala2610.13958v1 Thms5.2/5.7 already disprove broad convex/Hausdorff and negative-type biLip claims in other settings; He WRS-P005035 proves positive fixed affine-dimensional convex body continuity, not hypersurface topology/regularity; sphere/shell discontinuity prior Gimperlein–Goffeng and Willerton, variational RKHS prior Meckes, Barceló–Carbery. The approved earlier manuscripts give detailed citations. This specific endpoint must have a fresh exact prior gate; no publication until two hard independent checks. No claim every hypersurface is discontinuity locus or even critical endpoint negative; even ambient integer endpoint is positive by the prior paper.

## 1. Exact theorem and consequences

Let n=2m+1≥3 be odd, with positive integer m, r=n/2=m+1/2, and s=(n+1)/2=m+1. On A=S^{n−1} in ordinary Euclidean R^n, there exist smooth normal (radial) graphs A_K={ (1+h_K(p))p:p∈A } such that h_K→0 in the ordinary Hölder norm C^{m,1/2}(A), but
 liminf_{K→∞} Mag(A_K) ≥ Mag(A)+c_n
for some c_n>0. Each A_K is a compact smooth embedded sphere for large K, all in one fixed compact Euclidean ball, and the radial map has bi-Lipschitz distortion tending to one. For n≥5 the hypersurfaces have positive principal curvatures and bound smooth strictly convex bodies, because convergence is also C²; the sets whose magnitudes jump are the boundaries, not whole convex bodies.

Together with the two preceding results this closes the exact Hölder regularity threshold for this class of convergence (uniform stability over all smooth two-sided closed hypersurfaces): for noninteger regularity k+β with 0<β<1, convergence is sufficient whenever k+β>n/2, and failure occurs on spheres whenever k+β<n/2, and now also at k+β=n/2 for odd n. Integer k≥ceil(n/2) is sufficient and integer k<n/2 may fail; the even integer endpoint is therefore positive. No general necessity on individual perturbations is claimed. At odd n the previous sufficient joint C^m and H^r convergence remains valid; our critical Hölder perturbations need not have H^r norm tending to zero. Thus there is no contradiction.

## 2. Fixed RKHS, localized trace, and the sphere negative normal derivative

Use real Hilbert RKHS H of kernel exp(−|x−y|), with unitary Fourier norm squared (n!ω_n)^−1∫(1+|ζ|²)^s|fhat(ζ)|² dζ. By the classical magnitude variational principle, Mag(E)=min ||f||_H² for f=1 on E, unique minimizer u_E, and any feasible f satisfies
 ||f||_H²=Mag(E)+||f−u_E||_H².
These facts and exact normalization verified in the earlier manuscripts. Minimum potentials for subsets of a single fixed compact ball are uniformly bounded by the H-norm of a fixed smooth cutoff equal to one on the ball. Evaluations satisfy ||K_x−K_y||_H²=2(1−exp(−|x−y|)).

Use the fixed chart from the sphere companion. Let D⊂R^{n−1} be a small cube with closure in {|x|<1/2}, θ(x)=(x,√(1−|x|²)), Φ(x,y)=(1+y)θ(x), |y|<t0<1/4. Choose smooth χ∈C_c∞(D), equal one on a smaller cube; ψ≥0 smooth nonzero compactly supported in that smaller cube. Choose a fixed coordinate cutoff ρ∈C_c∞(D×(−t0,t0)) equal one on a neighborhood of supp ψ × [−t0/2,t0/2]. For f∈H, let G_f=ρ(f∘Φ), extended by zero to R^n. Smooth chart localization is bounded H→H^s(R^n); here s=m+1 integer, by ordinary chain rule, product rule and bounded inverse Jacobian on the compact support, followed by smooth approximation. Flat trace maps T0:G↦G(·,0) and T1:G↦∂_y G(·,0) act boundedly H^s→H^r(R^{n−1}) and H^{r−1}(R^{n−1}) respectively. Direct Fourier Cauchy–Schwarz in normal frequency η uses ∫η^{2j}(A²+η²)^−s dη=C_j A^{2j+1−2s} for j=0,1, A=(1+|ξ|²)^1/2, with convergence since s>3/2. In particular
 L(f)=∫ ψ(x) T1 G_f(x) dx
is a fixed bounded real linear functional on H.

Let σ be surface probability measure on A and d0=∫exp(−|p−θ|)dσ(p)>0 for θ∈A, independent of θ. The minimum potential u=u_A is the normalized surface average u(q)=d0^−1∫exp(−|q−p|)dσ(p), by rotation and membership in the evaluation-kernel span (Bochner integral of norm-continuous kernels). Its radial derivative at radius one is
 U'(1)=−(2d0)^−1∫exp(−|θ−p|)|θ−p|dσ(p)=−b_n<0.
Indeed for p≠θ differentiate the distance at r=1; the difference quotients are bounded by 1 before dividing by d0, and σ has no atom at θ. In the chart ρ=1 near supp ψ at y=0, this radial derivative equals the normal Sobolev trace. Justification in §3 below. Hence L(u)=−b_n∫ψ<0. Write D_L=||L||_{H*}²>0. For every feasible f on A with L(f)=0,
 ||f||_H²≥Mag(A)+c_n,   c_n=|L(u)|²/D_L>0,
by affine minimum orthogonality and Cauchy–Schwarz. This is the same fixed obstruction as in earlier single-ripple proof.

## 3. Uniform Taylor estimate along any bounded graph

For G∈H^s(R^{n−1}×R), Fubini and partial Fourier Plancherel give
 ∫ ||G(x,·)||_{H^s(R)}² dx ≤ ||G||_{H^s(R^n)}².
Choose 0<γ<min(1,r−1) (r≥1.5, so positive). The one-dimensional embedding H^s(R)→C^{1,γ}(R) follows directly from Fourier inversion, Cauchy–Schwarz and integrability of |η|^{2+2γ}(1+η²)^−s, since γ<s−3/2=r−1. For any measurable bounded displacement h(x),
 G(x,h(x))=T0G(x)+h(x)T1G(x)+R(x),
 ||R||_2≤C||h||_∞^{1+γ}||G||_{H^s}.
The identity holds for a.e. x: ambient G has continuous representative since s>n/2, Fubini identifies that with continuous fiber rep for a.e. x and all y, and evaluating values and derivative at 0 agrees with traces by smooth approximation and boundedness of fiber evaluations in L²_x. For example from H^s convergence, take a subsequence converging in fiber H^s a.e.; both evaluation and derivative converge by embedding and trace convergence. This also justifies the radial derivative identity for u in §2. The bound is uniform over all f with bounded H-norm; it requires no derivative of h and no variable-graph trace theorem.

## 4. Critical Hölder-small smooth lacunary displacements

For K≥1, a_K=K^−1/4. Choose a positive integer B_K≥1, to be specified separately for each K, with B_K→∞. Frequencies λ_i=B_K 2^i (i=1,...,K). On chart define
 h_K(θ(x))=a_K χ(x)Σ_{i=1}^K λ_i^−r cos(λ_i x_1);
extend by zero off the chart (smooth as χ compactly supported). Fixed chart cutoff multiplication and transfer to a finite atlas of A preserve C^{m,1/2} up to fixed constants, so estimate it in flat chart. The lower derivatives of the sum with order j≤m are bounded by Σ λ_i^{j−r}≤C B_K^{j−r}, and all mixed derivatives involving x_j≠x_1 vanish before cutoff. For the mth derivative main sum, coefficients have size λ_i^−1/2 and cos/sin differences are ≤min(2, λ_i |x−x'|). Uniformly in K,B_K and d=|x−x'|>0,
 Σ λ_i^−1/2 min(2,λ_i d) ≤ C d^1/2.
Proof: split frequencies at λ_i≤1/d and λ_i>1/d. Low part ≤ d Σ_{low} λ_i^1/2, a geometric sum dominated by C d (1/d)^1/2. High part ≤2Σ_{high} λ_i^−1/2 ≤C (1/d)^−1/2, also geometric. The same inequality holds when either part is empty. Thus mth derivative 1/2-Hölder seminorm bounded independently of K,B_K. Lower derivatives have uniformly bounded sup and Lipschitz constants by the derivative estimates, hence uniformly bounded 1/2-Hölder seminorms (use min(2sup,Ld)). Product rule for fixed χ and Hölder product inequalities proves
 ||h_K||_{C^{m,1/2}(A)}≤C a_K→0.
Also ||h_K||∞≤C a_K B_K^−r. Taking K large gives positive radial factors; radial projection is smooth inverse of the radial map, whose tangential differential has nonsingular positive-scaled tangent component. Hence smooth embedded spheres. C¹ closeness gives biLip distortion tending to one: |(1+h(p))p−(1+h(q))q−(p−q)|≤(||h||∞+(π/2)||∇_A h||∞)|p−q| by sphere arc/chord comparison. n≥5 implies m≥2, hence C² convergence and principal curvatures positive by local fundamental forms continuity. They bound strictly convex bodies, rigorously as in previous sphere proof: global smooth defining F(q)=|q|²/(1+h(q/|q|))² near sphere, interpolate by fixed radial cutoff to |q|² outside annulus. F→|q|² in C², Hessian≥I eventually, and unit level is exactly the radial graph. All bounds independent of growth of B_K.

## 5. Lacunary test: exact negative Sobolev norm for fixed K then large B

For clarity fix an integer K and vary B→∞, writing λ_i=B2^i, a=a_K. Define smooth compactly supported test
 T_{K,B}(x)=ψ(x)Σ_{i=1}^K λ_i^r cos(λ_i x_1).
With unitary tangential Fourier transform and standard H^{-r} norm, for fixed K we prove
 lim_{B→∞} ||T_{K,B}||_{H^{-r}}²=(K/2)||ψ||_2².       (5)
No uniform simultaneous K,B limit is asserted. Fourier expansion has 2K shifted Schwartz functions, each (λ_i^r/2) ψhat(ξ−v), v=±λ_i e1. The distinct centers are separated by at least 2B (so balls of radius B/4 are disjoint). For each term its weighted L² norm outside its own ball tends to zero: weight (1+|ξ|²)^−r≤1, and λ_i^{2r}∫_{|ξ−v|>B/4}|ψhat(ξ−v)|²dξ→0 by Schwartz decay, since λ_i=2^i B and i fixed. Thus the sum of off-ball parts tends to zero in weighted L² for fixed K. The retained term supports are disjoint, so retained squared norms add. For a term centered at v, put ζ=ξ−v. Its own ball contribution is
 (1/4)∫_{|ζ|≤B/4} [λ_i²/(1+|v+ζ|²)]^r |ψhat(ζ)|²dζ.
The multiplier in brackets to power r is uniformly bounded on this ball because |v+ζ|≥λ_i−B/4≥(7/8)λ_i; for each fixed ζ it tends to one as B→∞. Dominated convergence and Plancherel yield (1/4)||ψ||_2². Adding 2K terms proves (5). This controls the zeroth-trace pairing by O(√K) for a sufficiently large B chosen after K.

We also use the standard oscillatory bound
 ||ψ cos(λ x_1)||_{H^{-t}}≤C_t (1+|λ|)^−t for t≥0,
proved by the same shift: on |ζ|≤|λ|/2 weight ≤C|λ|^−2t, outside use Schwartz tail. Likewise ∫ψ cos(λ x_1)=O_N(|λ|^−N) for each N by integration by parts.

## 6. Uniform bounded minimum potentials acquire the extra trace constraint

For any K and sufficiently large B all graphs defined as in §4 lie in a fixed ball, so their minimum potentials f_{K,B} have uniform H norm bound C0 independent of K,B. Write g=T0 G_f, v=T1 G_f, so ||g||_{H^r}+||v||_{H^{r−1}}≤C. On supp ψ, χ=1 and ρ=1 at graph points for B large. Formula §3 gives
 1=g(x)+h(x)v(x)+R(x),   ||R||₂≤C||h||∞^{1+γ}≤C(a_K B^−r)^{1+γ}.
Pair with T=T_{K,B}. The zeroth-trace term has absolute bound C||T||_{H^-r}. The integral ∫T tends to zero as B→∞ for fixed K, since λ_i^r times ∫ψ cos λ_i→0. The remainder is bounded by ||T||₂||R||₂=O_K(B^r B^−r(1+γ))=O_K(B^−rγ)→0, using finite sum ||T||₂≤C_K B^r. Both estimates uniform in potentials of energy bound C0.

The main product pairing is
 ∫ T h v = a_K Σ_{i,j=1}^K (λ_i/λ_j)^r ∫ ψ v cos(λ_i x_1)cos(λ_j x_1)
 = (a_K K/2) L(f)+ E_{K,B}.
Indeed ψχ=ψ, and each diagonal i=j contributes half the constant through cos². For i=j the other term has frequency 2λ_i; for i≠j product-to-sum gives frequencies |λ_i±λ_j|≥B (all nonzero). Their coefficients are bounded for fixed K independently of B because λ_i/λ_j=2^{i−j}. Since ||v||_{H^{r−1}}≤C and r−1>0, oscillatory bound in §5 gives |E_{K,B}|≤C_K B^{−(r−1)}→0. Again uniform in the potential. This includes all diagonal oscillations and all cross terms, even close dyadic frequencies whose difference equals some other frequency: no zero frequency except i=j matters.

Now choose integer B_K≥K sufficiently large, separately for each fixed K, so (i) ||T_{K,B_K}||_{H^-r}≤C(ψ)√K by (5), and (ii) the absolute sum of bounds for ∫T, remainder pairing and E_{K,B_K} is ≤1. Existence follows by the limits just proved; no rate in K is required. This is deterministic choice depending only on fixed constants and K, not on unknown potential (all bounds uniform). Denote these actual graphs A_K and their potentials f_K=f_{K,B_K}. The paired identity implies
 (a_K K/2)|L(f_K)|≤ C√K+1,
 so |L(f_K)|=O(K^{−1/4})→0 because a_K K=K^{3/4}. This is the precise advantage over a single ripple at the critical endpoint: constant contributions grow linearly in K, negative Sobolev test norm only like √K.

Take a subsequence attaining liminf Mag(A_K), then a weak H subsequence f_K⇀f by uniform bound. Since graph radial maps converge uniformly to identity and H-evaluation kernels vary continuously in norm, f(p)=1 for every p∈A: |f_K(p)−1|≤||f_K||_H||K_p−K_{(1+h_K(p))p}||_H→0, and weak eval converges. Weak continuity of L gives L(f)=0. Thus §2 gap and weak lower semicontinuity yield
 liminf Mag(A_K)≥||f||_H²≥Mag(A)+c_n.
Uniform upper bound on magnitudes follows from same cutoff competitor; jump finite. All claims in §1 follow.

## 7. Scope and exact closure of previous endpoint

This theorem is a critical Hölder counterexample for smooth radial perturbations of the ordinary Euclidean sphere in odd ambient dimension n≥3. For the class of smooth hypersurface convergences, together with prior reviewed positive results it shows the threshold at n/2: if n is even the critical integer regularity is sufficient, if n is odd the critical half-Hölder regularity does not guarantee continuity. This is compatible with stronger Sobolev convergence in the positive theorem because lacunary ripples are small in C^{m,1/2} but accumulation of their H^r contributions is precisely what enables the obstruction. The two earlier immutable papers are dependencies for the positive side; the negative endpoint proof reconstructs all ingredients it uses here. No claim of first general discontinuity, no statement about full-dimensional convex bodies, no pathologies for n=2, no uniform rate or optimal gap constant. Fresh direct priority and two independent HARD mathematical audits before publication.
