# Exact prescribed cluster intervals for all fixed attractive Robin eigenvalues

**Theorem.** For every integer d≥2 and real 1≤B≤A<∞ there exists a bounded, connected Lipschitz domain Ω⊂R^d such that, for every fixed j≥1, writing λ_j(α) for the jth eigenvalue of the Laplacian with ∂νu+αu=0, the set of subsequential limits of λ_j(α)/α² as α→−∞ equals [−A,−B]. Conversely, for every bounded Lipschitz domain and fixed j its normalized cluster set is a nonempty compact interval contained in (−∞,−1]. Moreover every diagonal constant vector in [−A,−B]^N occurs along a single subsequence simultaneously for all fixed j. In dimension two one may take a simply connected domain; when B=1 the domain may have boundary smooth except one point. If A=B=1 a smooth domain suffices.

This strengthens the existence of two separated windows proved in C. Dietze and K. Pankrashkin, *Peculiar behavior of the principal Laplacian eigenvalue for large negative Robin parameters*, arXiv:2412.04061, JLMS (2025), DOI 10.1112/jlms.70242, Theorem 1. Their exact rounded wedge block, Corollary 7 and scaling (4), are the antecedents; no claim of a first nonconvergence counterexample is made.

## 1. A library of rounded blocks (credited source)

Fix t>1 and choose θ∈(0,π/2) with t=csc²θ. The source Lemma 4, equation (2), Lemmas 5–6 and Corollary 7 yield a smooth nonnegative compactly supported graph h on (−M,M), identically zero near ±M, |h'|≤cot θ=√(t−1), and its downward infinite strip W={(x,y): |x|<M,y<h(x)}. The Robin coefficient on y=h(x) is −b, b>0, and the two vertical sides have respectively Neumann or Dirichlet conditions, with form infima E_N(b), E_D(b). For any desired δ>0, choose source block and 0<l<1<u such that

* E_D(1)≤−t+δ;
* E_N(b)/b²≥−1−δ whenever b<l or b>u;
* E_N(b)/b²≥−t for every b>0 by the following direct argument.

For each x, complete the square in the vertical half-line, using ∫_{−∞}^{h} |f'|²−c|f(h)|²≥−c²∫|f|² for c≥0. The boundary Jacobian √(1+|h'|²)≤√t. Dropping the nonnegative horizontal gradient yields the claimed bound for c=b√(1+|h'|²). This applies also to nonsmooth piecewise Lipschitz blocks.

Here choose M larger than Ltanθ+ε, which is permitted by the proof of Corollary 7 (after choosing L,ε, Lemma 5 permits sufficiently large M). Choose one test vector in the Dirichlet-strip form domain with Rayleigh quotient ≤−t+2δ. It can be chosen compactly supported in the vertical direction by standard cutoffs converging in H¹; no truncation on its true Robin top is required. Its support is bounded in R², and its horizontal boundary trace vanishes on the two vertical sides. The explicit source Lemma4 proof already supplies such a test.

For t=1 a flat graph is sufficient for the quiet estimates and for upper bound via smooth boundary patches. We therefore only use rounded blocks with t_n>1.

Scaling a strip by c>0 multiplies the form infimum at −b by c^{−2} times the original infimum at −bc. Translation does not change forms. In particular the normalized ratio at b=c^{−1} is E_N(1), E_D(1), respectively.

## 2. Constructing the graph with selective scales

Assume A>1; choose a sequence t_n∈(1,A] whose set of accumulation values contains the whole [B,A] (if B=1 use t_n>1 tending to 1 as needed; if A=B>1 choose constant t_n=A), with t_n≥B. Set δ_n>0 decreasing to 0. For each n choose a rounded source block at energy t_n, with parameters (h_n,M_n,l_n,u_n) as above and a Dirichlet trial v_n, with bounded vertical support.

Choose scales c_n>0 inductively, put b_n=1/c_n. At scale n use **n disjoint horizontal copies** of the scaled same block, each of width 2c_nM_n. Choose c_n so small that the n copies have total width ≤2^{−n−4}, total height and the support depth of each scaled v_n ≤2^{−n−4}. Ensure b_n strictly increases to ∞. Further require, for every i<n,

(i) b_n c_i > U_{i,n}, where U_{i,n} is a sufficiently large threshold with E_{N,i}(s)/s²≥−1−δ_n for all s>U_{i,n}, existing by source Lemma6 for the already fixed block i;

(ii) b_i c_n < l_n.

These are finitely many upper constraints on c_n, so possible. Future blocks satisfy (ii) for every past peak, while past blocks satisfy (i) at current peak.

Lay all copies side by side on disjoint intervals of the horizontal real line, with groups ordered toward zero and accumulating there. Add flat gaps if desired. Set h=0 outside the corresponding bounded intervals and on the complement. All scaled block slopes are bounded by √(A−1), so h is globally Lipschitz, smooth outside the sole accumulation point of this family; continuity at the accumulation point follows from the imposed height bound. The scaled trials in group n have mutually disjoint supports, all lying within a fixed small bounded neighborhood of the perturbed external graph. Let U be the unbounded domain under the graph.

To create uniform baseline B>1, in a separate disjoint horizontal region add countably many ordinary triangular graphs with left/right slopes ±√(B−1), heights/widths summable and decreasing to zero, each having a genuine convex wedge tip (the region under the graph near the tip is a sector of opening 2arcsin(B^{−1/2})). The vertical slicing lower bound on every such strip is ≥−B b², uniformly in scales. Their tips are isolated from other triangles, and lie in a fixed bounded neighborhood. When B=1 add no such triangles. All graph slopes remain ≤√(A−1). This additional family need not be smooth at tips or endpoints but remains Lipschitz. It gives arbitrarily many independent fixed wedge-tip quasimodes as b→∞. For B=1 use disjoint fixed smooth flat top intervals instead.

## 3. Uniform and peak lower estimates on the unbounded graph

Vertical slicing globally gives E_U(b)≥−A b² for every b>0. Neumann bracketing along the vertical boundaries of the rounded and triangular strips and at flat gaps gives a second lower bound at a peak b_n. The quadratic form and L² norm are sums of their restrictions to the pieces; although the pieces are countable, each term satisfies its own common lower bound and summation is legitimate (the full H¹ and trace integrals are finite). For groups i<n, (i) gives normalized lower bound −1−δ_n. For groups i>n, (ii) gives −1−δ_i≥−1−δ_n. For group n, the vertical bound gives −t_n; for triangles, −B; for flat pieces −1. Hence

E_U(b_n)/b_n²≥−max(t_n,B,1+δ_n)≥−t_n−δ_n.

This holds without spectral discreteness in U; E_U denotes infimum of the form. At each peak there are n disjoint test functions from group n, with zero trace on artificial vertical sides and scaled compact vertical support, extending by zero in U and having quotient ≤(−t_n+2δ_n)b_n². Thus their span gives the same upper bound by the min-max principle after passing to the bounded domain below.

## 4. Bounded planar domain

Take a fixed smooth bounded simply connected comparison domain Ω_0 with a flat open boundary segment, interior locally beneath its horizontal line, enclosing a neighborhood of all graph perturbations and all scaled trials (apart from their genuine top boundaries). Such a smooth rounded rectangle exists. The domain Ω obtained by replacing a compact subsegment of that flat top by the Lipschitz graph is bounded, connected, simply connected, and agrees with U near the complete perturbation region. It agrees with Ω_0 everywhere outside a fixed wider neighborhood of that region. Choose a smooth partition χ²+ψ²=1, χ=1 around the perturbations and all trial supports, supported in a neighborhood where Ω and U coincide, ψ supported where Ω and Ω_0 coincide. It can be chosen with bounded derivatives independent of b.

The IMS form identity (valid using the product rule in H¹; Robin boundary term splits exactly) yields for all u∈H¹(Ω):

q_Ω^{−b}(u) ≥ min{E_U(b),E_{Ω_0}(b)} ||u||² − C||u||²,

by extending χu and ψu by zero into U and Ω_0 respectively. These extensions have no boundary jump because each cutoff is supported strictly inside the region of domain agreement relative to its ambient boundary. For smooth bounded Ω_0, E_{Ω_0}(b)=−b²+o(b²), a standard theorem quoted in source introduction; can also follow by normal-coordinate collar bracketing and half-line trial. Thus

liminf_{b→∞} λ_j(−b)/b²≥−A for all j;

λ_j(−b_n)/b_n²≥−t_n−δ_n−o(1) uniformly in j (since λ_j≥λ_1).

Group n's n localized scaled trials live in Ω, so for every j≤n:

λ_j(−b_n)/b_n²≤−t_n+2δ_n.

It remains to show a global upper limsup ≤−B for every fixed j. If B>1, choose j distinct fixed true triangular tips. In the exact sector near each, the known sector trial u=e^{−b s/ sin θ_B} (s axial depth from the tip), with θ_B=arcsin(B^{−1/2}), solves the sector Robin problem and has quotient −B b². Multiply it by a radial cutoff identically one close to the tip and supported in the fixed wedge neighborhood. By exponential decay, the normalized quotient tends to −B (alternatively scale variables by b and use convergence of cutoffs to one in the fixed sector H¹ norm). Distinct tips give disjoint supports and hence j-dimensional trial span uniformly for b→∞. For B=1 choose j flat disjoint smooth boundary patches and standard product trials with exponential inward profile and fixed tangential cutoff, giving normalized quotient −1. This proves limsup ≤−B. Together with the dense peak sequence, the exact cluster interval is [−A,−B] for each fixed j, and for any t∈[B,A] a single subsequence indexed by n→∞, t_n→t, yields λ_j(−b_n)/b_n²→−t for all fixed j simultaneously.

## 5. Higher dimensions without corner-product baseline shift

Translate the constructed planar Ω in its horizontal coordinate, now called r, so its closure lies in r∈[r_0,r_1] with r_0>0. For d≥3 rotate it around the vertical axis:

Ω_d={(z,y)∈R^{d−1}×R:(|z|,y)∈Ω}.

It is bounded, connected and Lipschitz, since polar-coordinate charts on the sphere S^{d−2} are smooth bi-Lipschitz on compact local patches and r is bounded away from zero. With k=d−2, its form in polar variables has weight r^k dr dy dω and boundary weight r^k dσ dω. Set v=r^{k/2}u; this is a unitary transformation onto unweighted product L². For smooth test functions, integration by parts in the kinetic term gives the exact transformed form

∫_{S^k} [ ∫_Ω (|∇_{r,y}v|² + (k(k−2)/(4r²))|v|² + r^{−2}|∇_ω v|²) drdy + ∫_{∂Ω} (α−(k/(2r))ν_r)|v|² dσ ] dω.

Indeed ∂_ru=r^{−k/2}(∂_rv−k v/(2r)); integration of its cross term −k/(2r)∂_r|v|² produces boundary −(k/(2r))ν_r and interior −k/(2r²)|v|², added to k²/(4r²). The formula extends by density/trace theorem on Lipschitz domains and sphere charts. The potential and boundary shifts are bounded in absolute value by a fixed K. Therefore the ground form is bounded below by planar q_Ω^{α−K}−K||v||² integrated over ω (dropping angular energy), giving

λ_{1,d}(α)≥λ_{1,2}(α−K)−K.

For an upper bound take radial angular-constant test functions from the first j planar eigenfunctions at α+K; their transformed sphere-angular term vanishes and their form quotient gives

λ_{j,d}(α)≤λ_{j,2}(α+K)+K.

The global bounds liminf≥−A, limsup≤−B pass immediately since shifting α by fixed constants changes α² by a ratio tending to 1. To get joint peak bounds with both shifts, it suffices to show shifting α by fixed K does not alter normalized planar low eigenvalues asymptotically. Here is a direct proof: on any bounded Lipschitz domain there is a uniform trace inequality ||Tr u||²≤ε ||∇u||²+C(1+ε^{−1})||u||² for 0<ε≤1 (local Lipschitz graph charts, one-dimensional trace and partition). For b≥1 choose ε=1/(2b), then q^{−b}(u)≥(1/2)||∇u||²−C' b²||u||². On the span of first j eigenvectors of q^{−b}, its largest Rayleigh quotient is λ_j(−b)≤C_j b² for large b (in fact a negative upper bound from earlier); hence gradient norm squared ≤C_j' b²||u||², and the trace inequality gives ||Tr u||²≤C_j'' b||u||². On this span changing b by any fixed constant K changes the form by ≤O_j,K(b)||u||². Applying min-max in both directions, with b and b±K, gives |λ_j(−b±K)−λ_j(−b)|≤O_j,K(b). Thus simultaneous normalized peak limits pass to Ω_d at the same b_n. This proves the asserted d-dimensional result.

## 6. Exact classification and necessity

For every bounded Lipschitz domain the normalized Robin ground eigenvalue is bounded below uniformly as b→∞ by the trace inequality in §5. All higher eigenvalues share that lower bound. The min-max and trace argument of §5 works on compact parameter intervals too (choose a fixed small ε); it yields local continuity, indeed local Lipschitz dependence, on α. Hence each normalized eigenvalue is continuous, and its bounded cluster set at infinity is a nonempty compact interval, because closures of tails are nested compact intervals.

We also show the universal upper limit ≤−1 for every fixed j, even without a smooth boundary patch. The ground-case bound is classical (Bucur–Freitas–Kennedy Proposition 4.12, quoted in Dietze–Pankrashkin introduction; Giorgi–Smits is credited in the literature). Daners–Kennedy arXiv:0912.0318 Theorem 1.1 proves the full first-order limit for each fixed eigenvalue on bounded C¹ domains. For the one-sided estimate on arbitrary Lipschitz domains, a direct local trial argument is as follows.

Choose j distinct differentiability points of Lipschitz graph charts on the boundary (exist by Rademacher's theorem, and can choose disjoint fixed neighborhoods). Use coordinates near one point so the domain lies under a graph g, centered at (0,0) with g(0)=0 and derivative m. Under dilation by b, g_b(x)=b g(x/b) converges locally uniformly to the linear function ℓ(x)=m·x; g_b remain uniformly Lipschitz. For any compactly supported smooth ambient test function V, its restriction to the rescaled domain has norm and bulk-gradient integrals converging to those on the half-space below ℓ by dominated convergence (graph convergence, boundary Lebesgue measure zero). For the boundary integral,

∫ |V(x,g_b(x))|² sqrt(1+|∇g_b(x)|²) dx,

the weight can be replaced up to o(1) by |V(x,ℓ(x))|² using local uniform convergence and uniform slope bound. The convex function F(p)=sqrt(1+|p|²) satisfies F(p)≥F(m)+∇F(m)·(p−m); after multiplication by that nonnegative fixed weight, the last linear term integrates to o(1). Indeed ∇g_b converges weak-* locally to m by distributional convergence and uniform L∞ bound. The liminf boundary integral is therefore ≥ the corresponding half-space boundary integral. Since the Robin boundary coefficient is negative, the limsup of the quotient at unit attractive coefficient is bounded above by the half-space Rayleigh quotient of V.

For any η>0 choose such V with half-space quotient ≤−1+η, using the exponential inward profile, a large compact tangential cutoff, and a far-inward cutoff (extended smoothly across the plane); the half-space form bottom is exactly −1 by the elementary 1D inequality. Scale this V back into the original domain at size 1/b. Its quotient divided by b² tends from above to at most −1+η. Do this at each of the j points; their supports are disjoint for all sufficiently large b, so min-max proves limsup λ_j(−b)/b²≤−1+η. Send η→0. Thus every normalized cluster set is necessarily a compact nonempty interval inside (−∞,−1], and §§1–5 realize every one simultaneously for all fixed j. For A=B=1 use any smooth bounded connected domain (Daners–Kennedy theorem directly).

Source Theorem 1 already proved nonexistence for two intervals and dimensional products; the exact prescribed endpoints, every fixed index, diagonal simultaneous subsequences, and no dimension-shift construction are the new statements in this manuscript. No claim concerns arbitrary joint profiles, rates of approach, or modes with j growing as |α|→∞.


**Companion:** [Everywhere differentiable boundary refinement](Differentiability/companion.pdf).
