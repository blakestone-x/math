# Compact power-moment and logarithmic extension of uniform eventual random-hull volume monotonicity

Release note: audit/provenance status only updated from exact original SHA-256 4af66301e63fe5dddb130e7ae6984011422b45710ac25a0efec69b58b2af4f6d; mathematics unchanged. Audit receipts accompany this proof.

Reviewed mathematical addendum, December 25, 2026. Two independent internal mathematical audits passed. Based on the internally reviewed random-hull volume theorem [1] (immutable repository commit 7d5bfbf3590cbfa4507236c0be76ad73507e1dbb), which independently rediscovered the earlier solution of Rademacher 2012 Discussion Question (1) for ordinary expected volume established by Zixuan He [3] on December 7, 2026. He receives priority for the original dimension-only threshold and quantitative mean comparison. The present corollary strengthens the common mean conclusion to a compact continuum of real powers, including the log endpoint and negative-volume moments. It uses the same cap construction, two-block bound and moving-halfspace method, together with a uniform inverse-moment estimate from independent simplex blocks. It does not claim a new answer to the already addressed original mean question, a threshold uniform over all unbounded powers, or monotonicity of other intrinsic volumes.

Let V_N(A) denote the random d-volume of the convex hull of N iid uniform points of an arbitrary full-dimensional compact convex body A⊂R^d. For v>0 and real p define

    ψ_p(v)=(v^p−1)/p if p≠0;    ψ_0(v)=log v.

**Corollary.** For every integer d≥1 and finite P>0, constants c_{d,P}>0 and N_{d,P}<∞ depend only on these parameters, such that simultaneously for all −P≤p≤P, N≥N_{d,P}, and full-dimensional convex bodies K⊂L,

    E ψ_p(V_N(L))−E ψ_p(V_N(K))
      ≥ c_{d,P}[ψ_p(|L|)−ψ_p(|K|)].                         (1)

All expectations are finite, including inverse powers. Thus for p>0 the p-th moment grows by at least c_{d,P}(|L|^p−|K|^p); for p<0 it decreases by at least c_{d,P}(|K|^p−|L|^p); and at p=0 the expected log-volume increases by at least c_{d,P}log(|L|/|K|). In particular every power mean (E V_N^p)^(1/p), including the geometric mean at zero, is strictly inclusion-increasing for K≠L within the common sample-size threshold.

## Proof

Put U_n=V_n(A)/|A|. It is invariant under nonsingular affine maps. The following two facts will control both typical and very small hulls uniformly in A.

First, by [1, Lemma 3's net-cap proof] with fixed ε=1/(4d), the event of meeting all net caps implies U_n≥(1−ε)^d≥3/4. In particular for suitable explicitly computable constants C_d,c_d'>0,

    sup_A Pr(U_n<1/4)≤C_d e^(−c_d' n).                     (2)

Indeed each cap there has probability at least (ε/(8d))^d, and the number of caps is bounded only by d. The expected missing fraction uniformly tends to zero by [1, Lemma 3], and [1, Lemma 2] gives

    sup_A E(U_{n+1}−U_n)=o(1/n)                             (3)

using the coupling by adding an independent (n+1)-st point. No estimates of high moments from (2) alone are assumed.

Second, all sufficiently large sample sizes have a uniform bound on any prescribed inverse moment of U_n. Put A in John's position B^d⊂A⊂dB^d. Consider d+1 iid points and their simplex, and let Δ_i be the distance of the (i+1)-st point to the affine span of the first i, 1≤i≤d. The sample is a.s. affinely independent; conditional on earlier points, the event Δ_i≤r is contained in a slab of thickness 2r around any hyperplane extending that affine span. In dB^d this slab has volume at most 2r κ_{d−1} d^(d−1), where κ_0=1 in d=1. Since |A|≥κ_d, there is a uniform probability bound

    Pr(Δ_i≤r | earlier points)≤min(1,C r),                 (4)

with C depending only on d, valid also for degeneracies of earlier points on their null exceptional sets. The normalized simplex volume is S=∏Δ_i/(d!|A|), and |A|≤κ_d d^d. If S≤u then some Δ_i≤(d!κ_d d^d u)^(1/d); hence

    Pr(S≤u)≤min(1,C'_d u^(1/d)),       0<u≤1.              (5)

This step uses only the union bound, not independence of the distances. It directly implies for n≥d+1 a shape-uniform second log moment: −log U_n≤log(d!|A|)+Σ_i (−log Δ_i)_+ (replace the constant by its bounded positive part if necessary), and each term has square expectation bounded by integrating the exponential tail from (4). Alternatively, the stronger inverse estimate below covers the log bound.

Take m independent disjoint groups of d+1 sample points among the first n, with n≥m(d+1). U_n is at least each of their normalized simplex volumes, and the groups are independent. Therefore

    Pr(U_n≤u)≤min(1,C'_d u^(1/d))^m.

For any q>0 choose integer m>dq. The tail integral identity for U_n∈(0,1] yields

    E U_n^(−q)=1+q∫_0^1 u^(−q−1)Pr(U_n<u)du
       ≤1+q(C'_d)^m/(m/d−q) <∞,                           (6)

uniformly over all A and n≥m(d+1). Thus all needed inverse moments exist with a dimension-and-order threshold.

Now fix P>0, and consider p∈[−P,P]. For normalized u∈(0,1], ψ_p is increasing with derivative u^(p−1), including p=0. On [1/4,1] every such derivative is bounded below by a_P=min(1,4^(1−P))>0 and above by A_P=4^(P+1). For all normalized u, its absolute negative value satisfies

    0≤−ψ_p(u)=∫_u^1 t^(p−1)dt≤(u^(−P)−1)/P.             (7)

For a cutoff 0<s≤1/4, write ψ_{p,s}(u)=ψ_p(max(u,s)) (or simply ψ_p(u) if p>0 and no cutoff needed, using continuous extension at zero). These functions remain nondecreasing, identical to ψ_p on [1/4,1], and their absolute values on (0,1] are bounded by (7).

Ordinary iid addition: on U_n≥1/4, the normalized gain of ψ_{p,s} is at most A_P(U_{n+1}−U_n). On U_n<1/4 it is nonnegative and at most −ψ_p(U_n). By (2),(6) with q=2P and (7), Cauchy–Schwarz bounds the latter expectation by a constant times e^(−c_d' n/2) uniformly in body, p, s. Together with (3) this proves

    sup_{A,p,s} E[ψ_{p,s}(U_{n+1})−ψ_{p,s}(U_n)] = o(1/n).  (8)

Boundary addition: for any x∈∂A let U_n^x be the normalized hull after adjoining x to the n iid points. In the cap event of [1, Lemma 1] the gain U_n^x−U_n is at least b_d'/n where b_d'=2^(−d)t_d>0 in that lemma's notation, with event probability at least p_d>0 uniformly over A and x. Intersect with U_n≥1/4; by (2) the intersection has probability at least p_d/2 when n is large, no independence assumption needed. Both volumes are then in [1/4,1] so ψ_{p,s} increment is at least a_P b_d'/n. Everywhere else it is nonnegative. Hence uniformly

    E[ψ_{p,s}(U_n^x)−ψ_{p,s}(U_n)]≥a_P b_d' p_d/(2n).

Subtract (8). For n=N−1 and all N beyond a single threshold depending only on d,P, there is c=c_{d,P}>0 such that

    E ψ_{p,s}(U_{N−1}^x)−E ψ_{p,s}(U_N)≥c/N             (9)

for every such A,x,p and cutoff 0<s≤1/4. All constants computable from [1, Lemmas 1–3], (2), (6), and the displayed derivative bounds; e.g. take n large enough that low-hull probability ≤p_d/2 and the uniform upper bound in (8) is ≤a_P b_d'p_d/(4n).

To transfer (9) safely to raw values even at nonpositive p, fix arbitrary nested bodies K⊂L and cutoff η>0 with η≤|K|/4. For any intermediate A between K and L, V=|A|≥|K| and s=η/V≤1/4. Set g_{p,η}(v)=ψ_p(max(v,η)) for raw v≥0. This is continuous and bounded on the compact raw volume range [0,|L|], even for p≤0. The exact scaling identity for every p, including zero, is

    g_{p,η}(Vu)=V^p ψ_{p,s}(u)+ψ_p(V),                    (10)

where V^0=1. Hence the comparison of replacing an ordinary point by prescribed boundary point, for expectation of g_{p,η} on raw hull volumes, is at least c V^p/N.

The moving-halfspace first variation [1, Eq.(15)] applies verbatim to any bounded continuous symmetric integrand, here g_{p,η} of the hull volume. For A_t=L'∩{<u,x>≤t} containing K on the range of t considered, its derivative is N/V times the boundary slice integral of the boundary-point expectation minus ordinary N-point expectation. By (9)–(10), it is at least c V^(p−1)V'(t) = c dψ_p(V)/dt almost everywhere, because all slice points lie on the current boundary. Integrating and exhausting K by nested supporting halfspaces inside L as in [1] gives

    E g_{p,η}(V_N(L))−E g_{p,η}(V_N(K))
       ≥ c[ψ_p(|L|)−ψ_p(|K|)].

This uses dominated convergence only for bounded truncated integrands at this stage. Finally η↓0. For each fixed A=K,L, (6) ensures integrability of U_N^(−P) and hence by (7),(10) integrability of ψ_p(V_N(A)), including log; on raw truncation ψ_p(max(V_N,η)) lies between ψ_p(V_N) and a bounded constant for η≤|K|/4. Thus dominated convergence removes the cutoff without differentiating an unbounded integrand. This proves (1), simultaneously in p since every comparison constant was uniform for the compact exponent interval.

For p>0 multiplying (1) by p gives the stated raw moment bound. For p<0 the inequality reverses when multiplied by p, as claimed, and taking power 1/p reverses it back for the power mean. At p=0 exponentiating the strict log inequality gives geometric-mean monotonicity. Strictness follows from positive volume difference for strict nested full-dimensional convex bodies. No stochastic dominance follows.

## Prior and scope

[1] Internally reviewed manuscript *Eventual inclusion monotonicity of random convex-hull volumes, uniformly over all convex bodies*, pinned https://github.com/blakestone-x/math/blob/7d5bfbf3590cbfa4507236c0be76ad73507e1dbb/Geometry/Rademacher-Question1-Uniform-Eventual-Inclusion-Monotonicity-Random-Hull-Volume-20261225/manuscript.md (Git blob c74db52ad18a69906bc8ee27b30dcd6de4398cb8; its exact reviewed source and audits cited therein). We use Lemmas 1–3 and halfspace variation §§2–4 explicitly. This addendum depends on that reviewed mathematics, not a second independent original proof of the old mean theorem.

[2] L. Rademacher, *On the monotonicity of the expected volume of a random simplex*, Mathematika 58 (2012), 77–91, arXiv:1008.3944, §4 Question(1); original sample-size threshold asks ordinary mean, not this full power family. The source's moving-halfspace variation for general integrands and boundary criterion are credited in [1]. B. Reichenwallner and M. Reitzner, *On the monotonicity of the moments of volumes of random simplices*, Mathematika 62 (2016), 949–958, arXiv:1601.07295, and related fixed-sample counterexamples are prior, not contradicted. Beermann–Reitzner's *Monotonicity of functionals of random polytopes* (2017), §2 p24, re-asks the mean threshold. [3] Zixuan He, *A dimension-only inclusion threshold for volume and counterexamples for proper intrinsic volumes*, WRS-P004124-v1, December 7, 2026, historical DOI 10.5281/zenodo.24913741, https://worldresearchstate.com/research/papers/WRS-P004124/v/1/. Exact Theorem 1 p2 and §§2–4 pp3–6 are prior on the dimension-only mean threshold, quantitative inclusion and boundary-versus-average insertion mechanism. Theorem 2 and Corollary 3 are prior on all finite sample proper intrinsic-volume reverse comparisons for p≥1 and individual intrinsic-volume mean classification. Its p3 and p8 expressly state the positive ambient-volume result addresses only the first moment. Thus our addendum claims only the compact power/log extension, not a first mean proof. Direct WRS actual 12,447 work metadata and 12,635 PDF-version full text screen found He via exact 1008 3944, inclusion monotonicity and moment terms; 1601 07295 and random convex hull volume negative moments yielded zero. Adjacent metadata hit WRS-P010745-v1 concerns missing probability mass and negative halfspace-depth moments of log-concave laws, not actual hull-volume powers under inclusion. No first claim for convex-body or elementary determinant/slab tools. Conventional search of inclusion monotonicity in higher/negative moments, random polytope eventual thresholds, and log-volume geometric mean returned related small-sample and approximation literature, not this simultaneous large-sample family. Priority remains provisional, no external peer review or machine formalization.

**End addendum.**
