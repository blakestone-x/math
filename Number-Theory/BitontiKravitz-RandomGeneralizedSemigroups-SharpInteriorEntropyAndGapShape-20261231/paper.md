# Sharp entropy thresholds and distinct gap shapes for random generalized numerical semigroups

## Abstract

For independent Bernoulli(p) generators on the nonnegative integer orthant of fixed dimension d, we prove the sharp first-order interior membership threshold at product of coordinates c_d p^{-1} log^{d+1}(1/p), where

    c_d = 1 / ((d+1)^{d+1} ζ(d+1)).

The gap set is asymptotic in normalized symmetric-difference cardinality to the corresponding shifted hyperboloid, and its genus divided by p^{-1} log^{2d}(1/p) converges in probability to c_d/(d−1)!. Near coordinate faces the pointwise threshold instead depends on the dimension of the face; consequently the single shifted-product statistic does not determine the limiting membership probability. Moreover the set of sums of distinct selected vectors has a strictly larger lower entropy barrier c_d/(1−2^{-d}), and its gap set is macroscopically different. This answers the gap-shape comparison of Bitonti–Kravitz and gives a sharp bulk version of their requested constant-factor improvement and pointwise transition. We do not prove an exact upper threshold for distinct subset sums, or uniformly sharpen the outer gap-set containment all the way to coordinate hyperplanes.

## 1. Setting, primary source, statements

Fix d≥1. Let A be the independent Bernoulli(p) subset of ℤ_{≥0}^d. Choosing zero is irrelevant and we omit it. Let S=⟨A⟩ be its additive monoid, allowing repeated summands, and S*=FS(A) the set of sums of finitely many distinct elements, including empty sum zero. We use natural logs, L=log(1/p), X_p=p^{-1}L^{d+1}, G_p=p^{-1}L^{2d}. For c>0 define

    R_p(c) = {x∈ℤ_{≥0}^d: ∏_{i=1}^d (x_i+L) ≤ c X_p}.

Write ζ_d=ζ(d+1)=∑_{k≥1}k^{−d−1}, c_d=1/[(d+1)^{d+1}ζ_d], and c_d^*=c_d/(1−2^{-d}). Both S and S* are almost surely cofinite: the source's high-probability containment as p'↓0 also implies a.s. cofiniteness for any fixed p>0 by the monotone coupling A_{p'}⊂A_p for p'≤p. Only high-probability finiteness is needed below. For S, a direct a.s. argument is to choose a selected axis generator q_i e_i for each i. For every deterministic residue tuple r mod (q_1,...,q_d) and axis i, the progression r+t q_i e_i has selected elements a.s.; there are countably many such deterministic progressions, so this remains true for the subsequently chosen q_i. Fix one selected vector in each such progression. Any x in that residue tuple with a sufficiently large i-th coordinate is componentwise above this vector, and their difference is a nonnegative integer combination of the selected axis generators. Finitely many tuples and axes suffice to cover the complement of a finite box.

Primary source: V. Bitonti and N. Kravitz, *Gap sets of random generalized numerical semigroups*, arXiv:2604.24891v1 (27 April 2026), https://arxiv.org/pdf/2604.24891v1 . The actual Theorems 1.2–1.3, printed pp.2–3, establish for some dimension-dependent constants that both S and FS(A) are sparse in R_p(c_small) and contain the whole complement of R_p(c_large), with high probability. In §5.3, p.18, they ask about narrowing the constant-factor gap, whether the two gap-set shapes are macroscopically distinguishable, and whether pointwise membership probabilities depend primarily on the normalized shifted product. Their Appendix A, Lemma A.2, proves

    |R_p(c)|=(1+o(1)) c G_p/(d−1)!                      (1)

for every fixed c>0. These are exact prior inputs, credited. We use their outer containment and volume count for global shape statements, and prove the new interior pointwise and simultaneous coverage bounds independently. Their cited [9] Kravitz–Morales–Schildkraut arXiv:2509.12862v2 gives the one-dimensional order scales. Our separate KMS companion sharp first-order theorem gives the d=1 semigroup constants and all fixed moments. Here all-dimensional pointwise lower bounds and the subset-sum separation are new scope even at d=1. Exact own repository search 2604.24891 returned no prior packet before this work. Direct current/historical queries found the April preprint and Oxford author page still stating its order-scale theorem, and adjacent different random-semigroup models; no exact thresholds or gap-shape separation matched. Scope is provisional priority pending independent audit.

**Theorem.** The following hold.

(A) For every fixed ε>0, and c restricted to any compact subinterval of (0,c_d), uniformly over integer x=x(p) with min_i x_i≥p^{-ε} and ∏x_i/X_p=c, we have Pr(x∈S)→0. The corresponding assertion for S* holds with c_d replaced by c_d^*. The statement is vacuous if the coordinate/product conditions cannot simultaneously hold. No assertion about sequences with normalized product tending to zero and no coordinate lower bound is needed.

(B) For every fixed ε>0 and c>c_d, with high probability every integer x with min_i x_i≥p^{-ε} and ∏x_i≥c X_p belongs to S.

(C) Writing Δ for symmetric difference, in probability,

    |(ℤ_{≥0}^d\S) Δ R_p(c_d)| / G_p → 0,
    |ℤ_{≥0}^d\S| / G_p → c_d/(d−1)!.

Also, for every fixed δ>0, with high probability

    |ℤ_{≥0}^d\S*| / G_p ≥ c_d^*/(d−1)! − δ,

and since S*⊂S,

    |S\S*| / G_p ≥ (c_d^*−c_d)/(d−1)! − δ.

Thus the two gap shapes are macroscopically distinguishable in the exact model of the source, in every dimension including one. No matching upper constant for S* is claimed.

(D) On a coordinate face of dimension k with the other d−k coordinates exactly zero, the same pointwise threshold c_k applies to the relative interior in the analogous polynomial-growth regime. For d≥2, one can choose any c strictly between c_d and c_1, and find a balanced interior sequence and an axis sequence with the same limiting normalized shifted product c but limiting membership probabilities 1 and 0 respectively. In particular the limiting membership probability cannot be a function of the limit of this one shifted-product statistic alone. This precise negative statement does not assume the source's suggested rapidly-decaying function is continuous; it distinguishes two sequences with the same scaling parameter limit.

We emphasize that (C) is a normalized-cardinality shape theorem, not uniform containment of every point outside R_p(c_d+o(1)) without coordinate restrictions. Indeed (D) prevents such a claim on axes.

## 2. Entropy integrals and Riemann sums

For t>0 let f(t)=−log(1−e^{-t}) and f_*(t)=log(1+e^{-t}). The first is the logarithm of the unrestricted coefficient partition product, the second of its 0/1 version. Both are positive decreasing, at worst logarithmically singular at zero, and exponentially decaying at infinity. By integrating their series,

    ∫_{ℝ_{≥0}^d} f(λ∑u_i) du = ζ_d/λ^d,
    ∫_{ℝ_{≥0}^d} f_*(λ∑u_i) du = (1−2^{-d})ζ_d/λ^d.       (2)

For f use the positive expansion ∑e^{-kt}/k and Tonelli. Integrating each product gives (kλ)^{-d}, so the series equals λ^{-d}ζ_d. For f_* the alternating expansion is absolutely integrable term by term on the orthant, because ∑ k^{-d-1}<∞. The alternating series of this exponent is (1−2^{-d})ζ_d. The same growth bounds imply integrability of f² and f_*² after composition with λ∑u_i.

We will use the following elementary Riemann-sum fact. If b_i∈[h,2h] with h↓0, then for g=f,f²,f_*,f_*²,

    (∏b_i) ∑_{j∈ℤ_{≥0}^d, j≠0} g(λ∑ b_i j_i)
        → ∫_{ℝ_{≥0}^d} g(λ∑u_i) du,                        (3)

uniformly over such b_i, for λ fixed in (0,∞). To verify possible origin and infinite-tail issues, partition by r=∑j_i≥1, with at most C_d r^{d−1} tuples at level r. For hr≤δ, the weighted sum is bounded by

    C h^d ∑_{1≤r≤δ/h} r^{d−1}(1+|log(hr)|²),

which tends to zero uniformly as δ↓0, after limsup h↓0. One proof compares dyadic ranges 2^{-k−1}δ<hr≤2^{-k}δ, bounds the number of points by C(2^{-k}δ/h)^d, and sums Cδ^d∑_{k≥0}2^{-kd}(1+|log δ|+k)^2, with intervals below h empty. For hr≥R, exponential decay gives a uniformly vanishing bound as R→∞ by summing shells of unit width in hr; each shell weighted count is at most C(rh+2)^d, and the exponential series converges. On the remaining compact region away from the origin the ordinary Riemann approximation converges uniformly by uniform continuity. This proves (3), including axes, and handles the singularity without assigning a value at j=0.

## 3. Pointwise lower barrier: coarse rectangular modular conditioning

Fix ε>0 and a compact interval [c_0,c_1]⊂(0,c_d), or ⊂(0,c_d^*) for the subset-sum version. All estimates below are uniform for any integer x with min_i x_i≥p^{-ε} and c=∏x_i/X_p∈[c_0,c_1]. Put t_i(a)=a_i L/x_i. Then p∏(x_i/L)=cL.

Choose σ>1/d fixed. For all small p the numbers x_i/L^{1+σ}→∞ uniformly. Choose primes h_i between x_i/L^{1+σ} and twice that quantity, allowing negligible integer rounding (Bertrand's postulate, or use ceil with asymptotically equivalent factor bounds; the factor two in (3) can be replaced by any fixed factor). Set b_i=h_i L/x_i, so b_i lie between L^{−σ} and (2+o(1))L^{−σ}. Let Q=∏h_i. Then

    Q ≍_d c p^{-1} L^{1−dσ},    pQ=O(L^{1−dσ})=o(1).

Partition the nonnegative integer orthant into full rectangular cells

    C_j = ∏_i {j_i h_i, j_i h_i+1,...,(j_i+1)h_i−1},
    j∈ℤ_{≥0}^d.

Each cell contains exactly one integer vector for each residue in the group H=∏_i ℤ/h_iℤ, of order Q. We only need the finite collection of cells meeting the coordinate box [0,x_1]×...×[0,x_d], but use each of these cells in full, even if it extends slightly beyond that box. Every generator usable in a representation of x is in that collection, as all summands are nonnegative. Let n_j be its selected count, with the zero vector omitted. The origin cell C_0 contains no selected nonzero vector with probability ≥1−pQ=1−o(1). Remove it in what follows, conditioning on this event; all other cells retain independent Bernoulli counts. Their total selected count is O(L^{d+1}) with probability 1−o(1) uniformly: the number of sites in the enlarged box is at most ∏(x_i+h_i+1)=O_d(∏x_i)=O(p^{-1}L^{d+1}), and its independent binomial count satisfies the ordinary Chernoff upper bound. On this count-good event, conditional on all cell counts, order the selected positions in each cell independently uniformly; their residues are uniform ordered distinct tuples in H. Couple to independent uniform residues for all labeled slots: the conditional failure probability is at most the sum of n_j(n_j−1)/(2Q), bounded by O(L^{2d+2}/Q)=o(1) uniformly. This uses exactly the elementary sampling-without-replacement vs iid coupling, not a count-dependent assumption about the actual values.

Now choose λ>0. Every usable generator a in cell j has weight λ∑t_i(a)≥λ∑ b_i j_i, the latter strictly positive because j≠0. To any representation of x assign its integer coefficient vector over labeled slots. For monoid S coefficients are arbitrary nonnegative integers; for S* only 0 or 1. Every such vector necessarily satisfies

    ∑_{slots v in cell j} k_v λ∑_i b_i j_i ≤ λ d L.

The collection of all profiles satisfying this rounded lower cost depends only on the cell counts, not on actual residues. It is finite and contains every possible representation of x. Its cardinality is at most

    exp[ λ d L + ∑_{j≠0} n_j g(λ∑ b_i j_i) ],                    (4)

where g=f for S and g=f_* for S*. Indeed multiplying the generating functions in each slot counts profiles and then the exponential tilt majorizes the number below the cost bound. The sum ranges over the finite collection of cells. Any coefficient in an unrestricted allowed profile is at most dL/(min b_i)=O(L^{1+σ}); hence for any nonzero coefficient vector a positive coefficient is strictly below every prime h_i for sufficiently small p, uniformly by the polynomial coordinate-growth assumption. This coefficient is invertible simultaneously in every factor of H, whether the primes are equal or distinct. Thus under the independent residue comparison law each nonzero allowed profile has exactly uniform residue in H, by conditioning on all other slots. Zero profile cannot represent x since all coordinates of x are positive. We may overcount other profiles hitting the residue of x but not actually summing to x; this gives an upper bound.

Under the count law and C_0 empty, independence and (3) give an upper bound on the mean of the logarithmic sum in (4),

    E ∑ n_j g(λ∑ b_i j_i)
       ≤ pQ ∑_{all j≠0} g(λ∑ b_i j_i)
       = [c B/λ^d+o(1)]L,

where B=ζ_d or (1−2^{-d})ζ_d for the two cases; the last equality uses pQ/(∏b_i)=p∏(x_i/L)=cL. The variance is at most pQ∑_{j≠0} g²(λ∑ b_i j_i)=O(L) by (3). Chebyshev implies with probability 1−o(1) uniformly in x that the sum is at most (c_1 B/λ^d+o(1))L, with a deterministic vanishing tolerance if desired (e.g. random deviation at most L^{3/4}, plus deterministic Riemann error). This good event is count-measurable and so can be included with the preceding count conditioning.

Choose λ=(c_1 B)^{1/(d+1)}. Then λd+c_1 B/λ^d=(d+1)(c_1 B)^{1/(d+1)}<1 by the hypothesis on c_1. For some δ>0, (4) is consequently at most exp[(1−δ)L] on a count-good event of probability 1−o(1). Under the iid comparison law a union bound over these profiles shows the probability of hitting the residue of the target at most exp[(1−δ)L]/Q=o(1), since Q≍p^{-1}L^{1−dσ} uniformly on the compact interval. Transfer through the o(1) coupling error, add the rare origin-cell and count exceptions, and remove all conditioning. This proves (A) for both S and S*. It includes d=1 and gives a genuine fixed-target probability bound, not merely an average sparsity count.

## 4. Uniform type construction on scaled boxes for the upper barrier

We prove a local box covering result uniformly over real vectors x with min_i x_i≥p^{-ε}, and c=∏x_i/X_p ranging in a fixed compact interval [c_0,c_1]⊂(c_d,∞). The upper bound will apply to nearby integer targets, not necessarily x itself if x is real.

Fix a small margin parameter b∈(0,1) so close to 1 that

    (d+1)(c_0 ζ_d)^{1/(d+1)} b^{d/(d+1)}>1.

For each c use λ(c)=(c ζ_d/b)^{1/(d+1)}, in a compact positive interval. For u∈(0,∞)^d let ν_u be the geometric law with ratio e^{-λ∑u_i}, mean m(u)=1/(e^{λ∑u_i}−1) and entropy H(u)=f(λ∑u_i)+λ(∑u_i)m(u). Positive series integration gives, for each coordinate i,

    ∫_{ℝ_+^d} u_i m(u) du = ζ_d/λ^{d+1},
    ∫_{ℝ_+^d} H(u) du = (d+1)ζ_d/λ^d.

Indeed each term e^{-kλ∑u_i} integrates against u_i to (kλ)^{-d−1}, and (2) gives the entropy. Multiplying by c, the coordinate costs are all b<1, while the entropy is (d+1)(c ζ_d)^{1/(d+1)}b^{d/(d+1)}>1 uniformly over c.

There are fixed 0<a<R<∞, finite coefficient cutoff M≥1, finitely many boxes B_j partitioning [a,R]^d with positive volumes v_j, upper coordinate endpoints u_{ji}, representatives u_j, and a fixed η>0 such that, taking ν_j to be ν_{u_j} truncated and renormalized on {0,...,M}, with mean m_j and entropy H_j, we have uniformly in c∈[c_0,c_1],

    c ∑_j v_j u_{ji} m_j ≤ 1−4η  for each i,
    c ∑_j v_j H_j ≥ 1+4η.                                     (5)

To justify all uniformity: the integrands for λ in the compact interval have a common integrable envelope, by exponential decay at infinity and at the origin entropy O(1+|log∑u_i|), and u_i m(u) bounded near zero. First truncate the domain retaining the entropy margin (costs only decrease). On the compact box λ∑u_i≥const>0, truncated geometric means and entropies converge uniformly by a uniform exponential tail bound. Then choose a fine common mesh; continuous families are uniformly continuous on the compact parameters and box, so Riemann sums converge uniformly, including replacing coordinate u_i by the upper endpoint of its cell. This proves (5). In particular all ν_j(0),ν_j(1) have a common positive lower bound, independent of c.

Recall the scaled coordinates t_i(a)=a_i L/x_i. We will choose actual selected integer vectors in these scaled boxes; each has a_i≤u_{ji} x_i/L. We first construct a random lattice of selected small vectors for subsequent residue repair.

## 5. A small positive lattice basis and independent residue sampling

Fix 0<σ<1/d, define h_i=x_i/L^{1+σ}; these are positive real scales, all tending uniformly to infinity. Pick a sufficiently small constant ρ>0 depending only on d and η. For each j=1,...,d, consider a box of integer vectors a with coordinates a_i/h_i in [1,1+ρ] when i=j and [ρ,2ρ] when i≠j. All coordinates are nonnegative. For small ρ the boxes are disjoint, and the number of integer vectors in each is Θ_{d,ρ}(∏h_i), uniformly because min h_i→∞. The expected selected count in each is Θ(p∏h_i)=Θ(L^{1−dσ}), since c is in a compact positive interval. The chance any box is empty is ≤d exp(−C L^{1−dσ}). On success choose one vector in each by a deterministic rule depending only on those boxes, and let B be the integer matrix with these columns. It has the form

    B = diag(h_i) D,

where all diagonal entries of D are within ρ of one and off-diagonal entries within 2ρ of zero. By choosing ρ small, D is invertible with positive determinant bounded above and below by constants depending only on d, and ||D^{-1}−I||_∞ as a matrix maximum row sum can be made arbitrarily small by the Neumann series for I+(D−I). In particular impose

    every w∈[η,2]^d has D^{-1}w≥0 coordinatewise.              (6)

For example choose ||D^{-1}−I||_∞<η/4, so each component differs from w by at most η/2. Set Λ=Bℤ^d and Q=det B. Then Q is a positive integer and

    Q ≍ ∏h_i ≍ p^{-1} L^{1−dσ}.

The scaled coordinates t_i(a) of each basis-box vector are O(L^{-σ}); hence for all small p the basis boxes are disjoint from the main scaled box [a,R]^d and from a fresh box (R+1,R+2]^d in the t-coordinates. Conditional on the basis-box selections (including their complete contents), Bernoulli choices in the main and fresh regions are independent with the original probability p.

The half-open fundamental parallelepiped P=B[0,1)^d and its translates P+Bz, z∈ℤ^d, tile ℝ^d without overlapping interiors or ambiguous boundary membership (the half-open convention partitions all of ℝ^d). Since B is integer, each translate contains exactly one integer vector in each coset of ℤ^d/Λ: subtract B times the coordinatewise floor of B^{-1}a to obtain its unique integer representative in P. There are Q such cosets by integer Smith normal form, so each tile contains Q integer sites. The diameter of each tile in scaled t_i coordinates is at most O_d(L^{-σ}) in each coordinate, by the coordinate bounds of the columns of B.

For each main scaled box B_j from (5) and the fresh box, use only complete fundamental tiles contained in that box (with a fixed disjoint half-open convention for the box partition). In scaled coordinates the union of complete tiles is sandwiched between the box and a box shrunk on every face by O(L^{-σ}), up to boundaries of zero continuous volume: a point away from its boundary by that much lies in a tile entirely inside the box. Consequently if a box has fixed volume v, the number of integer sites of these complete tiles is

    (v+O(L^{-σ})) ∏(x_i/L),

since every tile has Q integer sites and also Euclidean volume Q, and changing continuous to scaled coordinates multiplies volume by ∏(L/x_i). This estimate holds uniformly over all successful basis choices and c in its compact interval. In the fresh box v=1.

Conditional on the basis-box contents, main box j has selected count n_j with mean (c v_j+o(1))L, fresh box count n_f mean (c+o(1))L. Chernoff gives exponentially small in L probability of violating any fixed small relative count tolerances, uniformly. Choose tolerances sufficiently small below; on their good event total selected slots are O(L), and each n_j,n_f is bounded below by a positive constant times L. Condition further on the full individual tile counts within these boxes. Give each tile's chosen elements an auxiliary independent random ordering. Their residues in the finite abelian group G=ℤ^d/Λ are uniform ordered distinct tuples, independently across tiles, since each tile contains precisely one site per coset. As in Section 3, joint coupling to iid uniform residues in every slot has failure at most O(L²/Q). The group G has order Q and is generated by at most d elements (images of the standard basis). Actual integer generator values, not their iid comparison copies, satisfy the original box coordinate upper bounds regardless of residues.

All subsequent profile and residue bounds conditional on the whole list of good tile counts will be uniform; there is no extra conditioning on the random residues to determine coefficient assignments.

## 6. Composite finite-abelian type coverage and fresh shifts

In main bin j, prescribe n_{jk}=⌊n_j ν_j(k)⌋ slots of each coefficient k=1,...,M and set n_{j0}=n_j−∑_{k≥1}n_{jk}. Let V be the set of all coefficient assignments with these counts in every bin. The means and entropies of these finite rounded types converge to m_j,H_j uniformly; by Stirling,

    log |V| = ∑_j n_j H_j+o(L) ≥(1+2η)L

if the fixed count tolerances are sufficiently small, by (5). For every ω∈V, any actual selected generator vectors at the corresponding main slots satisfy simultaneously in each coordinate

    ∑_v ω_v a_{v,i}
       ≤ (x_i/L)∑_j u_{ji}∑_{k≥1} k n_{jk}
       ≤ (1−2η)x_i,                                       (7)

again by (5) and our count tolerances. All profiles have at least a fixed positive constant times L zero slots and unit slots in each fixed main bin, and have identical nonzero total coefficient sum.

Under the iid residue comparison law, each profile's residue T_ω is uniform in G because a coefficient is one. Two profiles whose coefficient-pair columns include both (1,0) and (0,1) have exactly independent uniform residues, conditioning on all other slot residues. The fraction of pairs failing this is ≤exp(−κL) for a fixed κ>0: in one fixed bin with n_0,n_1≥γL and n≤C L, conditional on the first profile the zero positions of the second form a uniformly chosen n_0-subset, whose probability to avoid all n_1 unit slots of the first is at most exp(−n_0n_1/n); the other exclusive-unit event is symmetric. Apply a union bound. All constants are uniform because (5) provided uniform positive type masses.

Any two distinct profiles have rank two over ℚ as rows of integers; otherwise proportionality and equality of their common positive total coefficient sum imply equality. Thus a 2×2 submatrix has nonzero determinant D_0 with |D_0|≤M². Conditional on all other residues, the pair of sums is the image of two independent uniform elements of G via that 2×2 integer matrix plus fixed translations. Its probability at any prescribed pair is at most |D_0|^d/Q². To show this even for composite G, take integer Smith normal form of the 2×2 matrix, with diagonal entries s_1,s_2 nonzero, product |D_0|, and unimodular row/column operations, which induce invertible group maps on G². For a finite abelian group generated by at most d elements, the kernel of multiplication by s has size at most |s|^d: in its cyclic factor decomposition there are at most d factors, each kernel size at most |s|. Thus each nonempty fiber in G² has size at most |s_1s_2|^d=|D_0|^d. This verifies the claimed conditional probability, using only a bounded determinant and no primality of the lattice index.

For each residue y let N_y count its main profiles, with E N_y=|V|/Q. Expand the second moment: identical profiles contribute 1/Q, good distinct pairs 1/Q², and bad distinct pairs at most M^{2d}/Q². We obtain uniformly

    Var(N_y)/(E N_y)² ≤ Q/|V| + M^{2d} e^{−κL}
                      ≤ e^{−κ_1 L}

for some κ_1>0, since Q≍e^L L^{1−dσ} and |V|≥e^{(1+2η)L}. Chebyshev and averaging give expected missing fraction ≤e^{−κ_1 L}. By Markov, the chance it exceeds e^{−κ_1 L/2} is at most e^{−κ_1 L/2}.

Pick fixed k with kκ_1/2>2. For small p the good fresh count is ≥k. Use the first k labeled slots from the fresh box, each uniform iid in G and independent of all main residues under the comparison law. If H denotes the realized set of main profile residues with missing fraction δ_m, then any given residue fails to lie in ∪_{r=1}^k(H+Z_r), where Z_r are these fresh residues, with conditional probability δ_m^k. On the missing-fraction good event a union bound over Q residues is at most Qe^{−kκ_1 L/2}=O(L^{1−dσ}e^{-L}), tending to zero exponentially. Thus all cosets are covered by profiles plus *one* fresh generator. The entire modular argument, after conditioning, transfers to actual residue positions through the O(L²/Q)=e^{-L}poly(L) coupling bound. Include count and basis failures as well. Uniformly over the anchors under consideration, the probability of failure of this construction is bounded by

    O(exp(−C L^{1−dσ})) + O(exp(−C' L)) + O(L²/Q),          (8)

with positive constants after possibly decreasing C,C'. In particular it is smaller than every fixed negative power of L. The conditional estimates are uniform over all good tile counts and basis outcomes, so no independence of the basis and the integer residue coordinates beyond the stated disjoint sampling regions is assumed.

## 7. Exact nonnegative lattice correction, and simultaneous interior coverage

On success, each coset modulo Λ has a representative v∈S that is a main type sum plus one selected fresh vector. All coordinates are nonnegative. The fresh vector has a_i≤(R+2)x_i/L. By (7), for all sufficiently small p,

    0≤v_i≤(1−2η)x_i+(R+2)x_i/L ≤ (1−3η/2)x_i.

Choose a fixed neighborhood size τ>0 with τ<η/2. For any integer target y satisfying

    (1−τ)x_i ≤ y_i ≤ (1+τ)x_i  for every i,

take a representative v of its coset. Then y−v∈Λ, and the scaled vector w with w_i=(y_i−v_i)/x_i lies in [η,2]^d (take η<1/4). Since B=diag(h_i)D, and x_i/h_i=L^{1+σ} for every i,

    B^{-1}(y−v) = L^{1+σ} D^{-1} w ≥0

coordinatewise by (6). Because y−v∈Bℤ^d, these coefficients are integers. All basis columns are selected generators, so this gives an exact additive representation of y by v and nonnegative integer multiples of them. It holds simultaneously for every integer y in that neighborhood, using the same finite type code, not a separate event for each target. This is the step that uses repetitions and does not prove the upper analogue for S*.

To deduce (B), fix c>c_d and ε>0. The direct source Theorem 1.2 gives a fixed C_d with high probability all points outside R_p(C_d) belong to S. If ∏x_i≥C_d X_p+1 then automatically x is outside this shifted region. It suffices to cover integer points with min_i x_i≥p^{-ε} and cX_p≤∏x_i≤C'X_p for some fixed C'>max(c,C_d)+1. Every coordinate in this range is between 1 and C'X_p. First fix c_0∈(c_d,c), and apply Sections 4–6 with the compact interval [c_0,C'] and exponent ε/2, obtaining a common neighborhood size τ and uniform bounds (8). Now choose a sufficiently small fixed ω>0 with ω<τ and c/(1+ω)^d≥c_0, and a grid of anchors x_i=(1+ω)^{j_i}, j_i integers between 0 and ⌈log_{1+ω}(C'X_p)⌉. For every such target y take x_i≤y_i<(1+ω)x_i by flooring its log-grid index. This anchor satisfies min_i x_i≥p^{-ε}/(1+ω)≥p^{-ε/2} eventually; its normalized product lies in the fixed compact interval [c/(1+ω)^d,C']⊂(c_d,∞). The chosen compact interval [c_0,C'] then contains all these anchor parameters, so the previously established uniform failure bound (8) applies. There are O(L^d) anchors of interest, so a union bound gives simultaneous success with high probability, as each failure is o(L^{-d}). Their neighborhoods cover all specified targets, and the source covers the exterior. This proves (B). No independence across anchors is required.

## 8. Global gap shape and genus; comparison with distinct subset sums

We need to separate the polynomially large interior from strips near the coordinate hyperplanes, as the latter have different thresholds. For fixed C>0 and d≥2, the number of points in R_p(C) having some coordinate <p^{-ε}, divided by G_p, is O_{d,C}(ε)+o(1) for each fixed ε>0 as p→0. Here is a direct bound using the same shifted volume method as source Appendix A. Cover each lattice point by its disjoint half-open unit cube in the positive orthant. For any coordinate z_i therein, z_i+L≤(1+1/L)(x_i+L), so every cube is within the continuous region ∏(z_i+L)≤C X_p(1+1/L)^d. A cube from a strip x_i<p^{-ε} also has z_i≤p^{-ε}+1. Set y_i=log((z_i+L)/L)≥0. The region is ∑y_i≤W:=log(CX_p(1+1/L)^d/L^d)=L+O(log L), and Jacobian L^d e^{∑y_i}. The strip imposes y_i≤M:=log((p^{-ε}+1+L)/L)≤ε L+O(1). For d≥2 the volume in this strip is at most

    L^d ∫_0^W e^s [∫_0^{min(M,s)} (s-u)^{d−2}/(d−2)! du] ds
      ≤ L^d M e^W W^{d−2}/(d−2)! = O_{d,C}(ε G_p)+o(G_p).

Indeed L^d e^W=O(p^{-1}L^{d+1}), M=O(εL+1) and W∼L. Sum over coordinates. For d=1 the number of points in the strip is at most p^{-ε}+1=o(G_p) for any fixed 0<ε<1. We always take ε↓0 after the limit p→0, so this suffices.

On the complement of the strips, ∏(x_i+L)/∏x_i=1+o(1) uniformly because L/p^{-ε}→0. Also by (1), R_p(c_small) has cardinality asymptotic c_small G_p/(d−1)! for fixed positive c_small. We can therefore use the pointwise lower (A) uniformly on the polynomial interior portion of R_p(c_-) minus R_p(c_small), for any fixed 0<c_small<c_-<c_d. On this portion the normalized plain product belongs eventually to a compact interval inside (0,c_d), by the uniform ratio and fixed endpoints. Uniform o(1) in (A) implies by summing probabilities an expected o(G_p) number of points of S there, hence by Markov this count is o_P(G_p). The strips contribute at most O(ε)G_p+o(G_p), and R_p(c_small) at most O(c_small)G_p. Taking ε and c_small arbitrarily small after p→0 proves

    |S∩R_p(c_-)| = o_P(G_p)  for every fixed c_-<c_d.         (9)

Identically, using (A) for subset sums, for every c_-<c_d^*,

    |S*∩R_p(c_-)| = o_P(G_p).                                (10)

For the outside of R_p(c_+) with c_+>c_d, the source outer bound restricts all gaps to R_p(C_d) with high probability. Outside the coordinate strips, normalized plain-product is at least c_+−o(1)>c_d uniformly, so (B) covers this whole portion simultaneously. Inside the strips within R_p(C_d) the normalized count can be made arbitrarily small by ε↓0. Thus for every c_+>c_d,

    |(ℤ_{≥0}^d\S)\R_p(c_+)| = o_P(G_p).                       (11)

If c_+≥C_d the same conclusion is immediate on the source event; if needed one can enlarge C_d first. Combining (9) and (11) with the annulus bound |R_p(c_+)\R_p(c_-)|/G_p →(c_+−c_-)/(d−1)! from (1), and sending c_-↑c_d, c_+↓c_d proves the symmetric-difference statement (C). The genus limit follows since the two set cardinalities differ by at most their symmetric difference and (1) holds at c_d.

Likewise (10) implies |ℤ_{≥0}^d\S*|≥|R_p(c_-)|−o_P(G_p) for each c_-<c_d^*, which yields the stated lower bound in probability by taking c_- near c_d^*. Since S*⊂S, on the high-probability event of cofiniteness of both (source Theorems1.2–1.3), |S\S*| equals the difference between their genus counts. Subtract the already proved semigroup limit to obtain the positive normalized lower bound (C). Equivalently, take any annulus with constants strictly between c_d and c_d^*: it consists of S-points except for o_P(G_p) gaps but of S*-gaps except for o_P(G_p) occupied points. This resolves the source's second §5.3 question in the macroscopic negative direction. It does not give an upper bound with constant c_d^* or a complete asymptotic shape for S*.

## 9. Coordinate faces and failure of the single shifted-product parameter

Fix a coordinate face with exactly k free coordinates. If a target has all other coordinates zero, any representation as sum of vectors in the nonnegative orthant must use only vectors of that face, for either repeated or distinct coefficients. The restricted Bernoulli set is exactly the k-dimensional model, since all relevant selections are independent with parameter p. Thus (A), (B) restricted to that face give the relative-interior monoid threshold c_k using the product of its k positive coordinates and scale p^{-1}L^{k+1}. For d≥2 we have c_d<c_1 because (d+1)^{d+1}ζ(d+1) ≥27 >4ζ(2), so its reciprocal is strictly smaller.

Fix any c∈(c_d,c_1). Let the balanced target in d dimensions have every coordinate equal to ⌊(cX_p)^{1/d}⌋. These coordinates grow at polynomial rate, its normalized plain and shifted products both tend to c, and (B) implies its membership probability tends to 1. Let the axis target have first coordinate ⌊c p^{-1}L²⌋ and all other coordinates zero. Its normalized shifted product is

    (⌊c p^{-1}L²⌋+L)L^{d−1}/(p^{-1}L^{d+1}) → c.

Its membership depends only on the one-dimensional axis Bernoulli set. The normalized plain positive coordinate approaches c<c_1, so (A) for d=1 implies its membership probability tends to zero. Both sequences have the same limiting shifted scalar, yet opposite membership limits; hence that limiting scalar alone cannot describe all pointwise limits. This also shows why we do not assert a sharp global outer containment at c_d: for any fixed c in this interval the axis point lies outside R_p(c_d+δ) for small δ>0 but remains a gap with probability tending to one.

## 10. Closing scope

The type entropy and residue covering proof of the one-dimensional companion generalizes to arbitrary fixed d using an actual small near-coordinate-axis integer lattice made of selected generators. The lattice tiles provide exactly uniform residue populations; a bounded determinant second moment controls arbitrary finite abelian quotients. A positive-cone correction makes all filled residue representatives into exact integer sums at nearby target points. Conversely a finer deterministic prime rectangular grid decouples the entropy count from the residue values, making the lower threshold pointwise. This establishes every assertion above under the original Bernoulli model, with axes included as in the source. The source's known outer bound and its Appendix A count are credited and used exactly for global shape; no independent claim to their coarse containment theorem. We have no exact upper threshold for FS(A), no universal finer fluctuation law, and no complete boundary-layer description. The explicit positive gap-shape distinction, however, is already rigorous without a subset-sum upper theorem.