# Direct exact sampling of equilateral closed polygons in every fixed rooted spherical confinement radius in linear expected arithmetic operations

Two independent internal mathematical/source audits passed; priority provisional. The source CPOP algorithm and Marchal's original linear-order-polytope sampler are prior; new result is the exact fixed-R extension with no eigenfunction oracle and complexity rigorous in a specified model.

## 1. Source and mathematical scope

Clayton Shonkwiler and Kandin Theis, Direct Sampling of Confined Polygons in Linear Time, SIAM J. Discrete Math. 40 (2026), 505–535, DOI10.1137/25M1747610. Direct published full text https://epubs.siam.org/eprint/KDF2FGIFAMTEXDAGYRI7/full §8, lines829–830, asks as the most pressing next question whether their CPOP sampler can cover confinement radii other than R=1. Their Algorithm 2 and Thm5 (arXiv:2501.04885v3, physical p10, https://arxiv.org/pdf/2501.04885) already sample the tightest radius R=1 in expected Θ(n) time. Source §4 Eq(8) and Algorithm1 explicitly credit Philippe Marchal's sine-eigenfunction Markov/rejection sampling construction for alternating permutations, see primary https://www.math.univ-paris13.fr/~marchal/altperm1.pdf (Generating random alternating permutations in time n log n). They likewise credit Bodini–Durand–Marchal. Source §2 and earlier Cantarella–Shonkwiler establish fan action-angle reduction; Diao–Ernst–Montemayor–Ziegler existing method samples successive marginals at arbitrary R but is computationally more expensive. These are prior methods, not our claims. The Doob-transform and rejection ideas themselves are classical.

We give an exact independent sample for every fixed finite real R≥1 and every n≥3, expected O_R(n) real arithmetic operations and uniform real random draws. This is linear in n at fixed R, optimal in output length. Model: exact real additions/subtractions/multiplications/divisions, comparison, indexing and square roots, and independent ideal uniform draws on [0,1] at unit cost; R supplied as exact fixed real parameter. No evaluation oracle for a nonexplicit eigenfunction, no transcendental root oracle, no finite-bit or uniform-in-R complexity claim, no practical constants claim. Sampling measure is the normalized symplectic/action-angle measure on unconfined-in-other-respects equilateral shapes in R³ with v_1 root and all vertices |v_i−v_1|≤R, same as source. Generic embedding holds a.e.; no separate self-avoidance or knot conditioning. The algorithm is not literally the same combinatorial CPOP implementation and no speed comparison with the optimized R=1 implementation is claimed.

Prior check: direct published source retains §8 question. Current conventional searches for Shonkwiler–Theis arbitrary radius linear sampling and Perron eigenfunction rejection returned source/author copies, not an exact R>1 result. Author publication list https://www.math.colostate.edu/~clayton/research/ lists the paper. Live repository exact source search returned no additional chord or sampler packet beyond separately frozen own curvature/other source program; recheck before release. Priority provisional. The transfer operator is known from the model, is used in our related curvature companion, and is not itself novelty. The exact all-R oracle-free complexity argument below is distinct.

## 2. Uniform bridge representation

For n≥4 write m=n−2≥2, r_0=r_m=1 and r_i=|v_{i+2}−v_1| for 1≤i≤m−1. The radius constraints are
\[
0\le r_i\le R,\quad |r_i-r_{i+1}|\le1\le r_i+r_{i+1}.
\]
Source fan action-angle theorem says the radius vector is uniform Lebesgue on this polytope and n−3 dihedral angles independent uniform circles. Let
\[
K(x,y)=1_{\{|x-y|\le1\le x+y\}},\ \ x,y\in[0,R],
\quad (Tf)(x)=\int_{I_x}f(y)dy,\quad I_x=[|1-x|,\min(R,1+x)] .
\]
I_x is nonempty for x∈[0,R], and positive length ℓ(x) for x>0. The target radius density is proportional to the product of K along the m links. Its normalizer Z_m=T^m(1,1), using the iterated Lebesgue kernel. It is strictly positive: choose all m−1 radii in [.75,.85]. At n=3 all three sides are fixed, the shape is unique up to proper rotations (a triangle and its plane reflection are related by a three-dimensional rotation); no radii or dihedrals need sampling.

The operator T is bounded compact self-adjoint on L²[0,R] with symmetric nonnegative kernel, and extends bounded functions to continuous functions (moving interval endpoints). Let g(x)=min(x,1), g(1)=1, ℓ(x)≤2g(x) on [0,R].

## 3. Explicit computable positive-power comparison

For constants only depending on R we construct an integer L≥4 and numbers 0<a<b such that
\[
a g(x)g(y)\le T^L(x,y)\le b g(x)g(y),\qquad x,y\in[0,R]. \tag{1}
\]
We give direct explicit constants to avoid relying on unknown spectral gaps or solving eigenvalues. Choose η=1/100, I=[.79,.81], and M=max(3,ceil(2R)+2), L=2M. For every x and z∈I we claim T^M(x,z)≥η^{M-1}g(x).
If x∈[.25,.8], take every intermediate radius in I. The first sum is ≥1.04 and difference≤.56, and all remaining links strictly valid. Integral ≥(2η)^{M−1}. If x≥.8, interpolate linearly from x to .8 in M equal steps, with internal centers x+( .8−x)i/M for i=1,...,M−1; let each internal variable range within η of its center intersected with [0,R]. Those intervals have length≥η since centers in [.8,R]. Each consecutive interpolated center differs by ≤R/M<.5, all sums≥1.6, actual perturbations each ≤η including final z. Hence all links valid and integral≥η^{M−1}. If 0<x<.25, choose first internal y∈[1−x,1] of length x, every remaining internal radius in I; y≥.75 and adjacent radius≥.79 for its next step, all valid. Then integral≥x(2η)^{M−2}≥η^{M−1}g(x). At x=0 bound trivial. These cases verify claim.
By symmetry and integrate over I at step M, lower bound (1) holds with a=2η·η^{2M−2}=2η^{2M−1}. For upper, with L≥3, integrate first and final internal radii over the corresponding intervals (length ℓ(x),ℓ(y)), and all other L−3 variables over [0,R], bounding all remaining indicator factors by 1. Thus T^L(x,y)≤4R^{L−3}g(x)g(y). Take b=4R^{L−3}>a. These constants are quite crude, but computable using finitely many operations depending on R, and independent of n. No assumption of a uniform lower bound near x=0 without its necessary factor g(x).

## 4. Certified positive eigenfunction from polynomial iteration

Set B=T^L, f_0=g, f_k=B^k g, r_k(x)=f_{k+1}(x)/f_k(x) on (0,R]. Values of f_k are strictly positive there; all vanish at x=0. Put G=∫ g² dx=R−2/3. By (1), aG≤r_0≤bG. For q_k(y)dy the probability density proportional to g(y)f_k(y)dy, the probability weights
\[
W_k(x,dy)=B(x,y)f_k(y)dy/f_{k+1}(x)
\]
minorize ε q_k with ε=a/b, uniformly in x. Since
\[
r_{k+1}(x)=\int W_k(x,dy)\,r_k(y),
\]
the infima of r_k are nondecreasing, suprema nonincreasing, and
\[
\operatorname{osc} r_k\le (b-a)G \rho^k,\qquad \rho=1-a/b<1.
\]
Indeed the common ε q_k part cancels in comparing any two weighted averages. Consequently r_k are bounded below by aG, and converge uniformly to some constant μ∈[aG,bG] (value not required in actual sampler).

Normalize F_k=f_k/f_k(1). For k≥1 (1) gives
\[
\epsilon g(x)\le F_k(x)\le \epsilon^{-1}g(x).
\]
This also holds for k=0, F_0=g. Now F_{k+1}/F_k=r_k(x)/r_k(1); hence
\[
|F_{k+1}(x)-F_k(x)|/g(x)
\le \epsilon^{-1}(b-a)/a \,\rho^k=:D\rho^k .
\]
It follows directly by telescoping that there is a continuous limiting φ, normalized φ(1)=1, with
\[
\epsilon g\le\phi\le\epsilon^{-1}g,\quad
|F_k-\phi|\le (D/\epsilon)\rho^k g. \tag{2}
\]
The error bound is uniform and explicit in R and k, including the vanishing endpoint. Indeed uniform convergence on compact interval follows since g≤1; at zero all functions vanish.

Continuity of B in sup norm and r_k(1)→μ gives Bφ=μφ. To deduce Tφ=λφ for λ>0 without needing an oracle, observe T commutes with B, so B(Tφ)=μ Tφ and Tφ positive on (0,R], with comparable bounds to g. For the comparison, ℓ(x)≤2g(x) yields upper; if x≤.25, I_x contains [1−x,1] where φ≥.75ε, giving lower .75ε x. If x≥.25, the interval integral is continuous strictly positive on compact [.25,R], giving positive minimum. Now ratio (Tφ)/φ is bounded and is fixed under the averaging kernel B(x,y)φ(y)/(μφ(x)), which has the same ε common minorization as W_k. Its oscillation therefore contracts by ρ under an iteration, but it is fixed, so the ratio is constant λ>0. Then λ^L=μ. This is a positive Perron eigenfunction construction; no spectral convergence theorem needed. For the algorithm only φ comparison is used, not evaluation of λ or μ. Constants used for comparisons in (2) are completely explicit.

We next make F_k evaluations exact in the arithmetic model. Let S be the finite set consisting of all points in [0,R] in the union Z∪(R+Z)∪(−R+Z), with 0,R included; cardinality O_R(1). It includes every relevant branch location 1,R−1 that lies in [0,R]. This set is closed under the interval-endpoint pullbacks by x→x±1 or x→1−x whenever the pulled-back point lies in [0,R]. For any piecewise polynomial f with breakpoints in S, Tf=∫ from |1−x| to min(R,1+x) f(y)dy is piecewise polynomial with breakpoints in S and degree ≤deg f+1: take antiderivative continuous across S, then compose with the two affine or constant endpoint branches. Since g is piecewise linear on S, f_k can be generated exactly with degree≤kL+1. The endpoints and coefficients are real arithmetic expressions in R. For example represent each piece in ordinary monomial coefficients; each antiderivative, continuity constant, and affine substitution uses at most O_R(d²) operations for degree d by elementary binomial expansion. From scratch f_k and f_k(1) cost O_R((k+1)^3) operations, Horner evaluation O_R(k+1). No exact eigenvalue, transcendental function or limiting computation in the algorithm; iterate a finite random number of times using (2). Even irrational R is handled in ideal real arithmetic with exact comparisons and finite set S, not in a Turing bit model.

## 5. Exact adaptive comparisons

For any point y>0 and independent U uniform [0,1], suppose acceptance threshold p(y)∈[0,1] has interval enclosures [L_k(y),U_k(y)]∩[0,1] of width ≤C_Rρ^k using F_k and (2). At k=0,1,... compute enclosure; if U is strictly below it, accept; if strictly above, reject; otherwise continue. Equality events have probability zero by independent uniform U (including thresholds endpoints), so almost surely this terminates and is exact. Conditional on any y (or any previous history independent of this U), probability of needing beyond stage k is ≤C_Rρ^k. This uniform geometric tail, even multiplied by the polynomial work per stage, gives O_R(1) expected real arithmetic operations for the comparison. We may recompute from scratch each stage, so no preprocessing oracle or cache assumption is used. At y=0 define threshold explicitly when needed; proposals hit 0 with probability zero.

For p_1(y)=φ(y)/H with H=ε^{-1}, use enclosure from (2) divided by H; absolute width uniformly geometric. For a second threshold p_2(x)=T²(x,1)/(Cφ(x)), choose C=2ε^{-1}. Since K(y,1)=1 exactly on [0,min(R,2)] (within [0,R]), T²(x,1)=length of I_x∩[0,min(R,2)] is elementary and ≤2g(x). Hence φ≥ε g gives p_2∈[0,1]. Intersect the enclosure of φ with [εg,ε^{-1}g] before reciprocation. For x>0 the reciprocal threshold width is bounded by
\[
\frac{T^2(x,1)}C\frac{2(D/\epsilon)\rho^k g(x)}{\epsilon^2 g(x)^2}
\le C'_R\rho^k.
\]
Thus comparison remains uniform even at arbitrarily small positive x; no numerical assumption hiding an inverse vanishing eigenfunction. If T²(x,1)=0, reject directly. The case x=1 (including m=2) has no singularity.

## 6. The independent exact bridge algorithm

Define conceptual probability transition
\[
Q(x,dy)=K(x,y)\frac{\phi(y)}{\lambda\phi(x)}dy,\quad x>0.
\]
It normalizes by Tφ=λφ. To sample Q(x,·), repeatedly choose y uniformly on I_x, and accept it using adaptive p_1(y) from §5. This is exact rejection sampling because accepted y density is proportional to K(x,y)φ(y). Success probability is λφ(x)/(Hℓ(x))≥λε/(2H)>0 uniformly x>0, by (2) and ℓ≤2g. Since each p_1 decision costs O_R(1) expected uniformly in its proposal y, total expected cost per Q move is uniformly O_R(1) (condition at each retry; expected cost bound times expected number of tries). No evaluation of λ in the simulation.

One outer attempt:
1. Begin at r_0=1. Simulate m−2 successive Q moves, giving r_1,...,r_{m−2}=x. If m=2 no moves and x=r_0=1.
2. Accept attempt with exact p_2(x)=T²(x,1)/(Cφ(x)), using new independent uniform U and adaptive comparison. On rejection discard the path and restart from 1.
3. On acceptance choose r_{m−1} uniformly on the interval I_x∩[0,min(R,2)] of positive length T²(x,1); append deterministic r_m=1. When m=2 this directly gives uniform r_1∈[0,min(R,2)], correctly treating a four-edge polygon.
4. Draw n−3 independent uniform circle angles and reconstruct the fan triangulation as in the source (constant work per triangle).

Exactness: the joint prefix law has density λ^{-(m−2)} φ(x)/φ(1) times product of its K links, by telescoping Q. Multiply prefix by p_2(x) and final uniform-density step by K(x,r_{m−1})K(r_{m−1},1)/T²(x,1). Factors φ(x), T²(x,1) cancel exactly. The resulting subprobability density on complete r vector is
\[
\frac{\prod_{i=0}^{m-1}K(r_i,r_{i+1})}{C\,\lambda^{m-2}\phi(1)}
=\frac{\prod K}{C\,\lambda^{m-2}} .
\]
This equality also holds m=2, interpreted as empty prefix product. Zero terminal length has success probability zero. On acceptance this is exactly normalized uniform Lebesgue on confinement fan polytope. Repeated independent attempts therefore produce independent exact samples, not an approximate MCMC bridge or burn-in method.

## 7. Uniform outer acceptance in n

Attempt success is Z_m/(Cλ^{m−2}), with Z_m=T^m(1,1)>0. Need uniform lower bound over m, not just positivity. For m≥L, by (1) and semigroup kernel composition, with m−L=0 interpreted as point mass at1,
\[
Z_m=\int T^{m-L}(1,dx)B(x,1)
\ge a (T^{m-L}g)(1)
\ge a\epsilon (T^{m-L}\phi)(1)=a\epsilon\lambda^{m-L}.
\]
Here g≥ε φ by (2). Thus success probability ≥aελ^{2−L}/C>0 depending only on fixed R. For finitely many m=2,...,L−1 it is positive by the feasible box already given; hence their minimum and the preceding bound give uniform c_R>0. If a fully numerical lower bound desired, λ^L=μ∈[aG,bG] gives explicit positive bounds, and box [.75,.85] yields Z_m≥(.1)^{m−1}; no exact λ needed. This avoids an asymptotic spectral limit or a denominator normalization omission. Independence of retries means expected number of attempts ≤1/c_R.

The unconditional expected work per outer attempt is O_R(m): m−2 moves each uniform expected O_R(1), terminal decision O_R(1), final interval sample O(1) if successful. To justify total expected work when success correlates with cost, condition on reaching each attempt (fresh independent randomness), then sum the geometric probabilities of reaching that attempt times its unconditional expected cost. Hence expected O_R(n) work. Circle draw can be accomplished via independent uniform square proposals, accept in unit disk and normalize by Euclidean norm; probability π/4 bounded, direction uniform. Degenerate triangles and zero radii have zero measure under target, so ordinary fan reconstruction with square roots and vector arithmetic is valid a.s. and O(n) as source states. Output takes Ω(n) operations to list coordinates. Independent repetition gives any sample size without correlation.

## 8. Interpretation and limitations

This resolves the algorithmic content of the explicit §8 general-radius question, in expected arithmetic-operation model at every fixed finite R≥1. It is a spectral-bridge extension of the Marchal/CPOP construction rather than a combinatorial orthoscheme decomposition. The prior R=1 algorithm is fully credited. Bounds in R here may be astronomically pessimistic, and no practical runtime superiority, bit complexity, exact rational-output finite-string model, all R growing with n, unconfined R=∞, alternative root/confinement definitions or topological conditioning are claimed. The mathematical novelty candidate is the exact all-R bridge rejection with computable oracle-free power iteration and uniformly finite expected comparison cost, not Doob transforms themselves. Two independent reviews reconstructed comparison, normalized iteration, polynomial breakpoint closure, adaptive exact comparison, small m and all-n acceptance. No external acceptance claimed.
