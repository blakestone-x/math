# Nonnegative unbiased mean factories on every finite closed rectangular product

Candidate companion theorem, December 25, 2026. Independent audits required. This extends the accompanying Jacob–Thiéry half-line/orthant and compact-box classification to genuinely mixed bounded, one-sided-unbounded and two-sided-unbounded coordinates. No additional count for the original conjecture disproof.

## Abstract

For iid integrable input vectors constrained only to a known finite product of closed intervals, possibly half-lines or whole real lines, we characterize every finite nonnegative target function of the vector mean admitting an almost surely terminating nonnegative unbiased factory. Unrestricted real-line coordinates must be ignored; one-sided coordinates impose monotonicity away from their endpoints; bounded coordinates impose no monotonicity. On the remaining mixed product, lower semicontinuity and polynomial lower bounds on the minimal positive support/face cells are necessary and sufficient. A single deterministic positive stopping word yields every required mixed boundary bound via a two-point mean representation. Sufficiency uses truncated means of the unbounded coordinates, exact bounded coordinate means, and a positive Bernstein residual expansion. The factory can choose its input-sample count independently of the input and with uniformly finite expectation. Neither uniformly bounded outputs, finite variance, nor uniform computational runtime are asserted.

## 1. Model and main theorem

Fix finitely many closed nonempty real intervals, allowing [a,b], [a,∞), (−∞,b], R and singleton endpoints. The input X is any random vector supported on their product, with every coordinate integrable in absolute value. Its law is unknown; iid independent copies are available, and auxiliary randomness independent of all of them. The factory must stop after an almost surely finite number of input vectors and return a nonnegative random variable with expectation f(E X) for every such law, using the same algorithm. As in Jacob and Thiery, *On nonnegative unbiased estimators*, Annals of Statistics 43(2) (2015), 769–784 DOI10.1214/15-AOS1311, arXiv:1309.6473v4 Definitions2.1–2.2, this is an existence claim about measurable stopping/output maps, with no computability hypothesis for arbitrary specified target functions and no upper output bound. The target f is always finite valued.

Translate and reflect one-sided coordinates to [0,∞), affinely rescale bounded nondegenerate intervals to [0,1], and omit singleton coordinates. Write the resulting domain
D=[0,∞)^d × [0,1]^b × R^r
with d,b,r nonnegative integers. Denote its coordinates by (x,p,z).

For S⊆{1,…,d} let O_S={x: x_i>0 iff i∈S}. For every closed face F of the b-cube, partition its coordinate indices into I_0(F),I_1(F),I_*(F) fixed zero, fixed one, and free, with `relint F` using strict 0<p_i<1 in free positions. Define a mixed cell O_S × relint F and
B_{S,F}(x,p) =
    ∏_{i∈S} min(x_i,1)
    ·∏_{i∈I_0(F)}(1−p_i)
    ·∏_{i∈I_1(F)}p_i
    ·∏_{i∈I_*(F)}p_i(1−p_i).
Empty products are one, and the zero-dimensional cube has its single face. The function B_{S,F} is continuous, nondecreasing in x, nonnegative and at most one. It is positive precisely on the cells O_{S′}×relint F′ satisfying S⊆S′ and F⊆F′. Say a cell is active for g if g(x,p)>0 somewhere in the cell; let M be the set of inclusion-minimal active cells in this finite support/face partial order.

**Theorem.** A finite nonnegative f on D admits a nonnegative unbiased mean factory if and only if:
1. It ignores every unrestricted real coordinate, i.e. f(x,p,z)=g(x,p) for some finite nonnegative g.
2. g is lower semicontinuous and nondecreasing in each x coordinate (there is no monotonicity restriction in p).
3. For each (S,F) in M there exist c_{S,F}>0 and integer m_{S,F}≥1 such that, globally for all (x,p),
g(x,p) ≥ c_{S,F} B_{S,F}(x,p)^{m_{S,F}}.
For g identically zero the set M is empty and the bound vacuous. 

In every affirmative case there is a factory whose number of input vectors is independent of the input and has finite expectation bounded uniformly over all supported integrable laws. The bound may depend on the fixed target and rectangle. By the elementary affine coordinate transformations this classifies every finite rectangular product of closed intervals, including arbitrary mixtures of compact intervals, upper/lower half-lines and unrestricted real lines; it does not address arbitrary nonrectangular supports or open domains.

The accompanying Jacob–Thiéry manuscript handles the all-one-sided and all-compact cases and gives the original scalar counterexample; the present result adds mixed-cell global polynomial bounds and unrestricted-coordinate reduction. The prior one-dimensional source already proves unrestricted real impossibility (Theorem2.1), one-sided monotonicity (Lemma3.1), and compact continuous lower power bounds (Theorem3.1), and explicitly leaves multidimensional targets unconsidered in §4.1. Moreover Paes Leme and Schneider, *Multiparameter Bernoulli Factories*, arXiv:2202.07216, Theorem3.2 and Lemma3.7, use the same compact-cube face monomial for both f and 1−f and an iterative residual decomposition for continuous bounded Bernoulli-output factories. We credit this exact face criterion and positive residual paradigm; the present target is merely finite nonnegative lsc, output need not be Bernoulli or bounded, and support may be unbounded and mixed. The original Jacob–Thiery §3.1 also explicitly records closure under countable nonnegative sums via random truncation, credited here.

## 2. Necessity

### 2.1. Unrestricted coordinates and monotonicity

Take any two deterministic input vectors u,v for which bounded coordinates agree and nonnegative half-line coordinates satisfy u_x≤v_x, while unrestricted coordinates are arbitrary. For ε∈(0,1) set w=u+(v−u)/ε. This lies in D: half-line coordinates remain nonnegative, bounded coordinates unchanged, unrestricted arbitrary. The mixture (1−ε)δ_u+εδ_w has mean v. On the all-u event through N independent samples, the factory follows exactly the deterministic-u path until then, with the same auxiliary randomness. Nonnegativity gives
f(v)≥(1−ε)^N E_u[Y 1_{τ≤N}].
Let ε↓0 first and then N→∞ by monotone convergence to obtain f(v)≥f(u). This is the original source rare-contamination argument generalized directly. In particular if u_x=v_x and u_p=v_p one can interchange u,v with unrestricted coordinates changed arbitrarily and obtain equality of f. Thus f ignores z. Comparing x≤x′ at fixed p gives the required componentwise monotonicity for g.

By fixing the discarded coordinates to constants we may now analyze g on the remaining product; any necessary condition for that special family of input laws is also necessary for the full model. Sufficiency later uses only remaining coordinates, regardless of dependence on discarded coordinates.

### 2.2. Lower semicontinuity

Choose any compact box inside the remaining product; on each coordinate its two endpoints can be used to construct an independent Bernoulli two-point coordinate with any desired mean in that box. Their joint law is supported on the finite corner alphabet. For every possible finite input word w on this fixed alphabet of length n, let a(w) be the expected output contribution when it is the given prefix and the algorithm stops exactly at n, averaging auxiliary randomness. A full-support distribution on this alphabet shows a(w) is nonnegative and finite: every word has positive probability and total target expectation is finite. Under an arbitrary distribution on these corners, the factory expectation is the sum over all finite words of a(w) times the word probability (Tonelli and almost sure stopping). The word probability for the independent-coordinate corner law is a continuous nonnegative polynomial in the mean coordinates. The sum is therefore lower semicontinuous as the supremum of finite partial sums. Every convergent sequence in the mixed product together with its limit lies in some fixed compact box, so g is lower semicontinuous everywhere. The argument allows endpoints, and no upper-semicontinuity claim follows.

### 2.3. Mixed global polynomial lower bound

Fix a minimal active cell (S,F) and a point a=(x^0,p^0) in that cell with g(a)>0. Under deterministic input a, there exists a finite stopping index n for which the expected output contribution on stopping at n is some C>0; otherwise their nonnegative sum would be zero. If a zero-sample convention is allowed, n=0 can be replaced by exponent 1 in the resulting bound because B≤1.

For any target mean (x,p) with B=B_{S,F}(x,p)>0 choose mixing weight θ to be the minimum of:
- 1/2;
- x_i/(2x_i^0) for i∈S (else no lower constraint);
- p_j/(2p_j^0) for each j with p_j^0>0;
- (1−p_j)/(2(1−p_j^0)) for each j with p_j^0<1.
Each listed ratio is positive when B>0. The residual point
w=((x,p)−θ(x^0,p^0))/(1−θ)
lies in the mixed product: half-line coordinates nonnegative by the first ratios, bounded lower/upper inequalities follow from the latter ratios. (The constraints with zero denominator are unnecessary.) Therefore θδ_a+(1−θ)δ_w is an admissible finite-support input law with mean (x,p). Choose independently the component in each input sample. Event that the first n inputs are all from the a component has probability θ^n, independent of auxiliary randomness; on it the fixed length-n stopping contribution is C. Thus
g(x,p)≥ C θ^n.

There is η>0 depending only on a such that θ≥η B. Indeed each ratio is at least a fixed positive constant times its corresponding factor min(x_i,1), p_j or 1−p_j appearing in B, or the constant factor 1 for the entry 1/2. For free bounded coordinates both factors occur; for fixed zero only 1−p occurs, for fixed one only p occurs. Take η the minimum of all those positive constants and 1/2. Each factor lies in [0,1], so their product B is at most each factor and at most one. If no ratios occur the same conclusion holds with θ=1/2. Hence g≥Cη^n B^n when B>0, and at B=0 the desired inequality is trivial by nonnegativity. This proves the mixed lower bound globally. In contrast to a separate-coordinate argument, no assumption that f factorizes has been made; a single deterministic word controls the whole mixed cell.

Since the partially ordered cell family is finite, every active cell contains a minimal active cell in the order (its S and F contain those of some minimal). The bound just proved means that each minimal active cell and all containing cells are positive at every point. Thus the support/face positivity structure is exactly the upward closure of M, which will be needed in the construction.

## 3. Positive approximation and nonadaptive sample allocation

We give the reusable approximation argument so the companion is self-contained. For a nonzero target suppose that at stage j a finite collection of observable expectation coordinates t^(j) lies in a nonempty compact convex K_j⊆[0,1]^{D_j}; each coordinate is the mean of a known [0,1]-valued function of one input vector. The coordinate lists may grow, with projection K_j→K_{j−1} consistent, or stay fixed. A coordinate coin is realized by comparing an independent auxiliary uniform to that function of a fresh input vector. Suppose a fixed baseline R≥0, depending only on first-stage coordinate list, is the expectation of a nonnegative estimator using a fixed finite input count. Let G_j≥0 be continuous on K_j, nondecreasing along feasible extensions, with G_j≥cR for some c>0, and G_j=0 whenever R=0. Along every actual input law suppose G_j→g(E X), finite.

Set ε_0=1, ε_j=2^(−j), S_0=0. Inductively construct positive-coefficient tensor Bernstein polynomials P_j on the stage cube with
S_j=S_{j−1}+R P_j, 0≤S_j≤(1−ε_j)G_j.
At points R>0, define residual
H_j=((1−ε_j)G_j−S_{j−1})/R.
The prior upper bound, monotonicity of G_j and lower bound cR yield H_j≥δ_j:=c(ε_{j−1}−ε_j)>0, also for j=1 since S_0=0. This is continuous off R=0 but may diverge there. Let θ_j(r) be continuous [0,1]-valued cutoff, zero for r≤1/(2j), one for r≥1/j, linear between. Define
L_j=δ_j/2+θ_j(R)(H_j−δ_j/2)
on R>0 and L_j=δ_j/2 on R=0. This is continuous on compact K_j, at least δ_j/2 everywhere, no larger than H_j at R>0, and equal to H_j where R≥1/j. The cutoff vanishes on a neighborhood of zeros, so no boundedness of H_j at the zero set is needed.

Extend L_j to the stage cube by nearest-point projection to the nonempty compact convex K_j. This projection is single-valued and continuous (uniqueness by strict convexity of squared distance; any sequence of minimizers over compact K_j has subsequential limits which must minimize the limiting distance). Tensor Bernstein approximation of degree n in each coordinate converges uniformly to this continuous extension: it is the mean of the extension evaluated at vector of independent Bin(n,t_i)/n, and uniform continuity plus uniform mean squared error ≤D_j/(4n) proves convergence. Choose finite degree n_j making uniform error≤e_j=δ_j/8. Subtract e_j from each Bernstein coefficient, leaving each≥δ_j/2−e_j>0. The resulting polynomial P_j obeys on K_j
L_j−2e_j ≤ P_j ≤ L_j.
At R>0 this gives the inductive upper bound for S_j; at zero both S_j,G_j vanish automatically. Every increment is nonnegative. For a fixed actual input law with R>0, eventually R≥1/j, so
(1−ε_j)G_j−2Re_j ≤ S_j ≤(1−ε_j)G_j.
Pointwise convergence of G_j and ε_j,e_j→0 imply S_j→g(E X); at R=0 the conclusion is automatic. Thus g(E X)=Σ_j R P_j.

To realize the j-th term generate independent Bernoulli coins for each coordinate, n_j coins per coordinate. The expected Bernstein coefficient indexed by their success counts equals P_j by product binomial probabilities. Multiply by an independent baseline estimator of mean R, using fresh samples. The resulting nonnegative stage output Y_j has desired expectation and deterministic finite count N_j. All coefficients finite by compact continuity; no dependence on unknown law in N_j. Select a random independent stage J with q_j proportional to 2^(−j)/(1+N_j), every q_j positive, then execute only that stage and return Y_J/q_J. Its expectation is Σ E Y_j=g(E X) by Tonelli, almost surely finite because J finite and stage outputs finite, and expected number of input vectors is at most 1/Z where Z=Σ_j 2^(−j)/(1+N_j)>0. Choosing the stage before inputs makes count independent of them. The fixed countable coefficients and probabilities define measurable maps even for noncomputable g; no computation-time claim. A single uniform splits into independent uniforms by disjoint binary-digit subsequences, as in source Def2.1–2.2; if positive sample count required add an unused sample. This proves the construction lemma.

## 4. Sufficiency on the mixed product

Assume the theorem's conditions. For zero g output zero. Otherwise M is nonempty and finite. Choose the exponents and coefficients supplied by its mixed lower bounds, and let
R_0(x,p)=Σ_{(S,F)∈M} B_{S,F}(x,p)^{m_{S,F}},
c=min_{(S,F)∈M} c_{S,F}/|M|>0.
Then g≥cR_0 globally. The cell structure proved/defined above plus the assumed bounds shows that R_0=0 iff g=0. R_0 is continuous and nondecreasing in half-line coordinates only (no assertion in bounded coordinates).

Define on D_0=[0,∞)^d×[0,1]^b:
h_j(x,p)=inf_{(y,q)∈D_0} [g(y,q)+j(||x−y||_1+||p−q||_1)],
f_j=max(h_j,cR_0).
These functions are nonnegative, continuous and f_j≤g. Indeed h_j finite by selecting the point itself, j-Lipschitz by triangle inequality, and nondecreasing in j. Given near minimizers (y_j,q_j) within 1/j of the infimum at (x,p), the penalty bound forces (y_j,q_j)→(x,p); lsc then gives liminf h_j≥g(x,p), so h_j↑g, and f_j does too. For x≤x′ with the same p, replace y by min(x,y) leaving q fixed. Monotonicity of g in half-line coordinates and ||x−min(x,y)||_1≤||x′−y||_1 show h_j(x,p)≤h_j(x′,p). R_0 has that same monotonicity, so f_j does as well.

Write actual input as (X,P,Z), where Z may be discarded. Let p=E P∈[0,1]^b, and for each half-line coordinate i and k≥1 define t_{i,k}=E min(X_i,k)/k. At stage j use coordinates t_{i,k} for all k≤j and exact bounded coordinates p repeatedly in the fixed part of the list. For each i the possible (t_{i,1},…,t_{i,j}) form exactly the convex hull of the j+1 vectors obtained at deterministic integer inputs 0,1,…,j: the function of a deterministic x is affine between consecutive integers, and constant after j; any mixture lies in the hull, and any point in the hull is realized by a finite-support marginal law. The full feasible parameter set K_j is the product over i of these compact convex polytopes and the bounded cube, because independently chosen coordinates realize all combined marginal means (arbitrary dependence is allowed, so product-law realizations suffice). This makes the nearest-point extension in §3 well-defined and projection consistency immediate. For p coordinates use known input function P_l; for t use min(X_i,k)/k. Every expectation coordinate thus has a fresh-input Bernoulli implementation.

Let u^(j)_i=j t_{i,j}=E min(X_i,j), and define fixed baseline
R=R_0(u^(1),p),
G_j=f_j(u^(j),p).
Along any feasible stage extension, the truncated means u^(j) increase coordinatewise and their supports are unchanged (positive iff X_i>0 has positive probability). This remains true for every point in K_j because every point is a realizable marginal configuration. The bounded mean p stays fixed. Hence G_j nondecreasing along extensions (both index and half-line-coordinate monotonicity), continuous on K_j, and G_j≥cR_0(u^(j),p)≥cR. If R=0, the inactive mixed cell of (u^(1),p) is exactly the same cell as (u^(j),p), so g=0 there and G_j≤g=0. The baseline R is a finite sum of nonnegative products of coordinate Bernoulli probabilities and their complements, since u^(1)∈[0,1]^d and B terms are monomials in these and p,1−p; generate a fixed finite independent sample collection for these products and sum their nonnegative indicators. Thus the baseline hypothesis of §3 holds.

For each actual integrable law u^(j)↑μ=E X. Since f_j≤g and g monotone in x, G_j≤g(μ,p). For any fixed k, for j≥k one has G_j≥f_k(u^(j),p). Continuity of f_k and convergence of u^(j) give liminf G_j≥f_k(μ,p), then k→∞ gives ≥g(μ,p). Consequently G_j↑g(μ,p) pointwise for every law, even if discontinuous at its mean. All hypotheses of §3 are now satisfied, and its construction establishes the claimed finite-expected-count factory. Ignoring unrestricted coordinates is valid for every dependency structure because only marginal coordinate expectation coins from fresh iid vectors are used. Affine coordinate reductions preserve finite first moments.

This completes the theorem, including edge cases d=0, b=0, r=0, all constant coordinates, empty support and zero target. ∎

## 5. Scope, attribution, and priority

The mixed support/face bound genuinely involves all coordinates in its positive cell at once (not a separate bound in each coordinate or a product decomposition of g). It recovers the scalar closed half-line disproof and compact-box lsc extension from the companion, but no additional resolution count for those cases is asserted. The independent unrestricted-coordinate reduction generalizes Jacob–Thiery Theorem2.1 and Lemma3.1, which must be credited as the rare-contamination barrier. Positive countable-sum closure and random index sampling are classical and already discussed in their §3.1. Paes Leme–Schneider arXiv:2202.07216 Theorem3.2/Lemma3.7 is explicit prior for compact-face polynomial lower bounds and residual decomposition when output is a bounded coin (both target f and 1−f constrained). It does not supply the mixed unrestricted/one-sided coordinate theorem with all finite lsc targets and nonnegative but unbounded output. Akahira et al., *Unbiased estimation in sequential binomial sampling*, Rep. Stat. Appl. Res. JUSE 39 (1992), 1–13, is adjacent prior for signed Bernoulli polynomial telescoping estimators; that does not imply nonnegative output or the mixed-mean classification.

Targeted indexed priority checks on 25 December, 2026 for mixed rectangular nonnegative unbiased mean factories, vector mean factory orthant, multivariate f-factory Jacob Thiery, and multiparameter Bernoulli factories found the original Jacob–Thiery and bounded multivariate Bernoulli factory literature above, but no matching complete mixed-rectangle nonnegative factory characterization. Direct WRS source/half-line gate already performed for the companion; a mixed-domain-specific supplementary query is requested. Peter O.'s current sampling compilation and randmisc algorithms continue to describe the original scalar conjecture. No proof of absence or claim of external peer review or Lean verification is made.


Independent rational regression performed 2,000 randomized mixed-cell two-point constructions, checking global θ≥ηB, every residual coordinate stays in its allowed domain, and exact restoration of target means; all passed. This supports boundary algebra but is not the proof.
