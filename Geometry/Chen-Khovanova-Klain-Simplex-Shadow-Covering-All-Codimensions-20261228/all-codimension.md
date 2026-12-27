# Higher-codimensional shadow covering by a fixed simplex: exact finite optimization, unique optimizer and sharp sublinear-codimension asymptotic

**Two independent internal mathematical audits passed. No external acceptance, submission, or formal verification claimed.**

## Source and scope

C. Chen, T. Khovanova and D. A. Klain, *Volume bounds for shadow covering*, Trans. Amer. Math. Soc. 366 (2014), 1161–1177, arXiv:1109.1619, https://arxiv.org/pdf/1109.1619, DOI 10.1090/S0002-9947-2013-05855-2. Section 6, Theorem 6.1 gives the general covering dilation bound in intermediate codimension; §7, preprint pp16–17, Open Question 1 explicitly asks the best particular-dimensional and intermediate-codimension volume ratio constants. Our result is **fixed simplex container**, not the unrestricted constant in Open Question 1. The existing repository codimension-one exact fixed-simplex maximum and unique optimizer is credited: https://github.com/blakestone-x/math/blob/3dd172b833ca417334824b03beb478a8de49ae34/Geometry/Chen-Khovanova-Klain-All-Dimensional-Simplex-Shadow-Optimum-20261226/manuscript.md . That result also disproves the specific tetrahedral interpolation conjecture; no duplicate novelty is claimed.

Crucial prior: D. A. Klain, *Containment and inscribed simplices*, arXiv:0905.3514, https://arxiv.org/pdf/0905.3514, Theorem 1.3 (preprint p5, proof p6) gives equivalence between covering all k-dimensional shadows (up to direction-dependent translations) and containing a translate of every inscribed polytope on at most k+1 vertices. The partition criterion below is an explicit simplex specialization of this theorem, not a new general geometric equivalence. Direct conventional searches for the source, all-codimension partition and volume optimum did not reveal the finite optimization or asymptotic below; live repository exact source search identified the credited codimension-one packet only. This is provisional priority, not exhaustive.

## The theorem

Let n≥2, 0≤d≤n−1 be projection codimension, m=n+1, and k=m−d. For a full-dimensional n-simplex L, let C_{n,d} be the supremum of |K|/|L| over compact convex K such that every (n−d)-dimensional orthogonal projection of K fits by translation in the corresponding projection of L. The supremum is attained by a unique body up to translation.

Put H={x∈R^m:Σx_i=0} and normalize L=Δ={x∈H:x_i≥−1/m}. For a subset B⊂[m], write s_K(B)=max_{x∈K}(−Σ_{i∈B}x_i).

1. For every compact convex K⊂H (no symmetry), feasibility is equivalent to the following finite partition tests, credited as a consequence of Klain Theorem 1.3:
   Σ_{B∈Π}s_K(B)≤1 for every partition Π of [m] into exactly k nonempty blocks. Equivalently one may use partitions into at most k blocks.

2. The unique translated, centroid-zero optimizer is a permutation-symmetric polytope of the form

   P(a)={x∈H: Σ_{i∈B}x_i≥−a_{|B|} for every B with 1≤|B|≤d+1},

   for a=(a_1,...,a_{d+1}) in the explicit rational compact polytope
   A={a_j≥0 : Σ_{j=1}^{d+1}c_j a_j≤1 for every nonnegative integer c=(c_j) with Σc_j=k and Σj c_j=m}.

   The sharp ratio is the exact finite optimization
   C_{n,d}=max_{a∈A}|P(a)|/|Δ|.

   The objective raised to 1/n is concave in a, piecewise the 1/n power of a rational polynomial before taking a maximum; the sharp ratio and canonical optimal support parameters are real algebraic numbers, computable exactly by a finite algebraic algorithm for every n,d. No efficient bit-complexity or scalar closed-form formula is claimed in general.

3. For every sequence d=d_n≥1 with d=o(n), the sharp asymptotic is

   C_{n,d}=1+(1+o(1)) d²/(n+1)².

   In particular this is sharp for every fixed positive codimension and every growing sublinear codimension. This is stronger than an order estimate. For d=0 the ratio is exactly 1. For projection dimension one (d=n−1), the classical difference-body argument yields C_{n,n−1}=2^{−n} binom(2n,n), uniquely attained up to translation by (Δ−Δ)/2; that endpoint is credited, not claimed new.

## Proof of partition reduction

The shadow condition is affine invariant: for a direction subspace V of dimension d it is equivalent to K+t⊂L+V for some t, and invertible affine maps act bijectively on such direction subspaces and preserve ratios. Thus normalize L=Δ.

Given at most k points x^(1),...,x^(k) in K (repetitions permitted), a common translate fits in Δ if and only if

   Σ_{i=1}^m max_{1≤j≤k}(−x_i^(j))≤1.

Indeed the translation t∈H must satisfy t_i≥−1/m+max_j(−x_i^(j)). Such t exists exactly when the lower bounds sum to at most zero. By Klain's direct Theorem 1.3 with its projection dimension n−d=k−1, the shadow condition is equivalent to the previous inequality for every k-tuple of points in K.

Expand the sum of maxima by assigning each coordinate to one of the k indices. A given assignment corresponds to ordered blocks B_j, some empty. Maximizing the resulting linear objective over the independent x^(j)∈K yields Σ_j s_K(B_j), attained by compactness; empty blocks have support zero. Hence the condition is exactly the finite partition criterion at most k blocks. If there are fewer than k blocks, split some blocks until exactly k; s_K(B)≤s_K(B')+s_K(B\B') by subadditivity. Thus testing exactly k is equivalent. Maximum block size is m−k+1=d+1. No regularity, symmetry, or full dimension of K is needed for this reduction.

## Exact finite optimization and uniqueness

Translate any feasible K freely and Minkowski-average all its images under coordinate permutations. Since each permutation preserves Δ and the projection condition is invariant under it, each image is feasible. The partition inequalities are linear in support functions and certify feasibility of their average. Brunn–Minkowski implies that its volume is at least the original. If the original is full-dimensional, equality holds only when every permutation image is a translate of the original (all volumes equal); centroid normalization removes the translations. A lower-dimensional candidate cannot maximize because Δ itself is feasible, with positive volume.

It therefore suffices to consider permutation-symmetric K in H, necessarily containing 0 (average any point over all permutations). Its subset supports depend only on cardinality: denote these a_j(K)≥0 for 1≤j≤d+1. The partition tests become exactly the integer-count inequalities defining A. Conversely for any a∈A, P(a) is a compact convex polytope containing 0, with s_{P(a)}(B)≤a_|B| and hence feasible. Compactness follows already from coordinate lower bounds plus sum zero. Every feasible symmetric K is contained in its P(a(K)), so replacing it by this polytope cannot decrease volume.

Each a_j≤1 because a partition of k blocks with one block of size j exists (remaining m−j elements can fill k−1 nonempty blocks as j≤d+1 and k≥2), and all terms are nonnegative. Thus A is compact. Volume of P(a) is continuous on A: all P(a) lie in one bounded set, and if a^ell→a then membership indicators converge at every point except the finite union of hyperplanes defining P(a). These hyperplanes have zero n-dimensional measure because all tested subsets are nonempty proper subsets. Dominated convergence proves continuity including zero volume. The maximum exists, with positive volume.

If two symmetric bodies are optimal, their Minkowski midpoint is feasible. BM forces equality and hence they are translates; symmetry in H forces both centroids zero, so the bodies coincide. Likewise the original nonsymmetric optimal body must be a translate of its symmetric average. Every maximizing body equals its enclosing P(a(K)): strict containment of full-dimensional compact convex sets gives strictly smaller volume (take a point outside the smaller one and its convex hull with a small interior ball). This proves uniqueness and polytope assertion.

For concavity, (1−t)P(a)+tP(b)⊆P((1−t)a+tb); apply BM. To compute volume exactly, identify H with R^n by eliminating x_m; the fixed metric Jacobian sqrt(m) cancels in ratios. P(a) is defined by finitely many fixed rational normals and affine rational right-hand sides. Enumerate candidate vertices by all nonsingular systems of n active inequalities; each is an affine rational function of a. Feasibility is a finite linear sign test. The actual vertices of every full-dimensional P(a) occur among these candidates. Partition parameter space further by signs of determinants of vertex tuples, including coincidence and lower-dimensional cases; all are polynomials with rational coefficients. On each region, triangulate the vertex hull by a fixed lexicographic pulling triangulation (face incidence and degeneracies determined by those signs), and sum signed absolute simplex determinants divided by n!. For lower-dimensional hull volume set zero. Thus volume ratio is a piecewise rational polynomial on finitely many effectively specified semialgebraic regions. Quantifier elimination over real closed fields computes its global maximum on compact rational A, exactly as a real algebraic number (e.g. by polynomial and isolating interval). A maximizing algebraic parameter vector can also be selected by semialgebraic decomposition. Actual canonical supports of its vertices are finite maxima of algebraic numbers, unique by uniqueness of translated optimum. This is an exact finite algorithm, not an efficiency assertion.

## Sharp sublinear-codimension asymptotic

Assume m→∞ and 1≤d=o(m). In particular eventually m>2d and m≥3. Work with an arbitrary feasible symmetric full-dimensional K normalized as above. Set a=a_1(K), b=a_2(K), q=2a−b≥0, and S=ma. The change of variables y_i=x_i+a puts K in the positive simplex {Σy_i=S, y_i≥0}, with pair constraints y_i+y_j≥q. A partition consisting of d disjoint pairs and m−2d singletons has exactly m−d blocks. Hence

   S−d q = (m−2d)a+d b ≤1.

Also some point attains x_i=−a and thus y_i=0. At that point all other y_j≥q; so S≥(m−1)q. In particular q≤1/(m−1−d).

For S≥(m−1)q, q≥0, denote by W(S,q) the volume ratio to Δ of the positive simplex sliced by all pair constraints. Its exact value is

   W(S,q)= [2(m−1)/(m−2)] (S−m q/2)^{m−1}
            − [m/(m−2)] (S−(m−1)q)^{m−1}.

Here the translated hyperplane has the same Euclidean volume normalization and the standard positive simplex sum1 has volume |Δ|. To prove the formula, decompose into the core y_i≥q/2 for all i, of ratio (S−m q/2)^{m−1}, and m disjoint caps (up to null boundaries) with exactly one y_i=s<q/2. Pair constraints force every other coordinate ≥q−s, and are then sufficient. The remaining simplex has sum S−s−(m−1)(q−s)=S−(m−1)q+(m−2)s. The slice disintegration ratio is (m−1)[S−(m−1)q+(m−2)s]^{m−2} ds, either by the constant simplex slice Jacobian or the beta density of one coordinate. Integrating s from 0 to q/2 and multiplying by m gives the stated formula. It is also valid at q=0 and S=(m−1)q by continuity. The function is increasing in S (translate all y coordinates by the nonnegative added sum divided by m). Hence K ratio is bounded by W(1+dq,q).

Write M=m−2, A0=2(m−1)/M, B0=m/M, u=m/2−d>0, v=m−1−d>u. Then on 0≤q≤1/v the sharp upper envelope is

   F(q)=A0(1−u q)^{m−1}−B0(1−v q)^{m−1}.

Its derivative sign is that of
   [(1−v q)/(1−u q)]^M − R,
where R=A0 u/(B0 v)=1−Md/(m v) lies in (0,1). The ratio strictly decreases from 1 to 0. There is a unique maximum at q*= (1−r)/(v−r u), r=R^{1/M}.

Uniformly for integer 1≤d=o(m), x=Md/(m v)=O(d/m)=o(1), so
   1−r = 1−exp(log(1−x)/M)
       =(d/(m v))(1+O(d/m))
       =(d/m²)(1+O(d/m+1/m)).
Since v−u=m/2−1 and (1−r)u=O(d/m), it follows that q*=(2d/m³)(1+o(1)).

For rigorous relative expansion, F(0)=1, F'(0)=(m−1)d identically, and

   F''(0)=(m−1)M(A0 u²−B0 v²)=−(m⁴/2)(1+O(d/m+1/m)).

On [0,q*] for sufficiently large m, |F'''(q)|≤C m^6, because both affine arguments lie in [0,1], A0,B0 bounded, and differentiating each power gives O(m³) times u³ or v³. Thus Taylor at q* has cubic remainder O(m^6 q*³)=O(d³/m³)=o(d²/m²), and

   F(q*)=1+2d²/m²−d²/m²+o(d²/m²)
         =1+(1+o(1))d²/m².

This supplies the uniform upper bound on C_{n,d}.

For the matching lower bound use the same q=q*, S=1+dq and set a_j=j S/m−(j−1)q for j=1,...,d+1. All a_j≥0 for sufficiently large m since S/m≥1/m and q=O(d/m³)=o(1/m). Every partition of exactly k=m−d blocks has sum of these support budgets

   Σ_B a_|B|=S−(m−k)q=1.

Thus a∈A, P(a) feasible. In y_i=x_i+S/m coordinates, its inequalities are exactly y_i≥0, pair sums≥q, and all j-element subset sums≥(j−1)q for 3≤j≤d+1. Without j≥3 conditions the ratio is exactly F(q*). It remains to show the discarded volume is little-o of d²/m², including if d→∞.

Under uniform y on positive simplex sum S, for a fixed j-subset, (Σ_{i∈B} y_i)/S has Beta(j,m−j) density. In the range 3≤j≤d+1<m eventually,

   P(Σ_{i∈B}y_i < (j−1)q)
      ≤ (m^j/j!) [(j−1)q/S]^j,

using beta normalizing factor (m−1)!/[(j−1)!(m−j−1)!]≤m^j/(j−1)!, dropping factor (1−t)^{m−j−1}≤1 and integrating t^{j−1}. All thresholds eventually <1; bound still holds if threshold >1 by trivial extension. Union bound over the ≤m^j/j! subsets and j gives

   Σ_{j=3}^{d+1} (m^{2j}/(j!)²)[(j−1)q/S]^j
      ≤ Σ_{j=3}^{d+1} [C d/(m j)]^j
      =O((d/m)^3)=o(d²/m²),

where elementary j!≥(j/e)^j and q=O(d/m³) were used, with absolute constants. Empty sum for d=1. This bounds loss even without conditioning on pair constraints, hence also bounds loss from their feasible subset by the same unconditional measure. The entire simplex has ratio S^{m−1}=(1+dq)^{m−1}=exp(O(d²/m²))=1+o(1). Therefore discarded volume ratio is o(d²/m²). Combined with the upper bound this establishes the asserted sharp uniform asymptotic.

## Endpoint credits and scope

For d=0, the partition consists of singletons and is precisely translative containment; ratio 1. Projection dimension one, d=n−1, is simply width domination, equivalently K−K⊆Δ−Δ by support functions. BM gives |K|≤2^{-n}|Δ−Δ| with equality only for centrally symmetric K and exactly saturated difference body. The half-difference is feasible and unique; the classical Rogers–Shephard equality for simplex gives |Δ−Δ|/|Δ|=binom(2n,n). This endpoint is standard, not claimed as novel. For d=1 the finite budget is the earlier exact repository scalar problem, whose closed form is stronger than our asymptotic and is explicitly credited. The new contribution is the exact finite volume program, global uniqueness of the optimizer in every intermediate codimension and sharp leading asymptotic for all sublinear codimensions within fixed simplex containers. See [proportional-codimension companion](proportional-bessel.md) for the corresponding fixed-ratio limit; no arbitrary-container optimum, no external review, no Lean coverage.
