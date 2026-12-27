# Linear vertical connectivity of random representable matroids: sharp entropy threshold and exact low-rank cocircuit law

Internally audited manuscript. Independent mathematical/source audit and separate coordinating reconstruction passed; external review and worldwide priority remain provisional. 

## 1. Source and scope

Gao, Mausberg and Nelson, *Evolution of random representable matroids: minors, circuits, connectivity and the critical number*, arXiv:2404.17024v1, https://arxiv.org/pdf/2404.17024v1, Section 1.3, Theorem 19(b), Eq. (2) and the paragraph following Figure 2. Current published version J. Combin. Theory B 181 (2026) 62–94, DOI https://doi.org/10.1016/j.jctb.2026.07.004, https://www.sciencedirect.com/science/article/pii/S0095895626000444. Direct published source indexed with the same question and Theorem 19 wording; preprint HTML https://arxiv.org/html/2404.17024v1 lines 206–307 verifies precise definitions and exact Eq. (2). The authors obtain matching lower/upper thresholds for sublinear k, but for k/n→t∈(0,1) their lower entropy bound does not meet Kelly–Oxley's upper bound. Their explicit open question is to determine the asymptotics for linear k. We prove the lower bound is sharp in every fixed interior t∈(0,1), and separately prove the exact equality of vertical connectivity with row-code minimum distance with high probability in the entire regime where that distance is asymptotically below n.

Notation follows source: q fixed prime power; v_1,v_2,… iid uniform in F_q^n; A_m=[v_1,…,v_m]; M_m the represented matroid on indices [m]; rank is vector-space rank, loops allowed. A vertical j-separation is a partition X,Y with min(r(X),r(Y))≥j and r(X)+r(Y)−r(M)≤j−1. κ(M) is the least positive j allowing such a separation, infinity if none. Vertically k-connected means κ≥k. This is not Tutte connectivity.

**Initial-clock convention.** The literal infinity convention in source §1.3 makes κ(M_1)=∞ for every one-column matrix, because it is impossible to partition one column into two positive-rank sets. Thus a literal first hitting time over m≥1 is always 1. The source's intended growing-matroid onset is manifestly nontrivial (Theorems 16 and 19, proof takes κ=1 for early free prefixes). We define τ_k=min{m≥2:κ(M_m)≥k}, or equivalently in probability the first such time after full rank. Our theorem answers this intended convention, not an impossible reinterpretation of the singleton. All fixed-m statements use the exact source definition without modification.

## 2. Main theorem

Put η=(q−1)/q and define the q-ary entropy, in base q, by
H_q(x)=[−x log x−(1−x)log(1−x)+x log(q−1)]/log q,
with 0 log 0=0. It is strictly increasing from 0 to 1 on [0,η]. For β>1 define δ_β∈(0,η) uniquely by H_q(δ_β)=1−1/β and D(β)=βδ_β.

**Theorem A.** For every integer sequence k_n/n→t∈(0,1), τ_{k_n}/n converges in probability to the unique β_t>1 satisfying D(β_t)=t. Equivalently β_t=1+α_t, where α_t>t obeys

t log((1+α_t)/t)+(1+α_t−t)log((1+α_t)/(1+α_t−t))+t log(q−1)−α_t log q=0.

This is precisely the threshold in the source lower Eq. (2). No claim for t=1 or k/n→1 is made. The deterministic fixed-rank monotonicity is part of the proof, not an inference from independent marginal events.

**Theorem B (stronger fixed-slice statement).** If m=m_n and m/n→β>1 with D(β)<1, then with probability tending to one,
κ(M_m)=d_m:=min_{0≠y∈F_q^n}|{i:y·v_i≠0}|.
In particular the full fixed-m distribution of κ differs by o(1), uniformly over integer levels, from the minimum distance of a uniform n-dimensional linear code in F_q^m. This is an equality with high probability for the same realized matrix, not merely asymptotic equality on the n scale. Section 7 gives the existing coding-theory distribution transfer, not a new proof of that prior.

## 3. Two elementary preliminary estimates

For fixed β>1 and m/n→β, A_m has full rank except with probability ≤(q^n−1)q^{-m}=exp(−c n), by testing every nonzero annihilator. For each projective line [y] of the dual space, W_y=|{i:y·v_i≠0}| is Bin(m,η). For distinct projective lines these random variables are independent: per column the two linear forms are jointly uniform on F_q², independently over columns. There are N_n=(q^n−1)/(q−1) lines. For each fixed 0<x<η,
P(W_y≤xm)=q^{-m(1−H_q(x))+o(m)}.
Indeed the binomial mass at floor(xm) gives the lower bound by Stirling, and the at most m+1 terms up to that level are bounded by the maximal term, at that endpoint for large m. Thus the expected number of low-weight lines is q^{n−m(1−H_q(x))+o(n)}, and its variance is at most its expectation. Union bound and Chebyshev give d_m/n→D(β) in probability. This is the elementary random-linear-code Gilbert–Varshamov distance law, classical prior; here used as a tool.

D is continuous and strictly increasing from 0 to infinity: β and δ_β both increase, and δ_β→η>0 as β→∞. Moreover D(β)<β−1 for every β>1, because H_q strictly concave, H_q(0)=0, H_q(η)=1, hence H_q(x)>x for 0<x≤η. At δ_β, βδ_β<β−1. This strict gap is essential in the separator bound.

For each fixed ε>0 and m=O(n), with probability tending to one there is **no** set I⊆[m] having rank s≤(1−ε)n and |I|≥s+εn. Indeed the number of s-dimensional subspaces U⊂F_q^n is at most C_q q^{s(n−s)}, with C_q=∏_{j≥1}(1−q^{-j})^{-1}<∞, from the Gaussian binomial formula. For any prescribed I, all its columns lie in U with probability q^{−(n−s)|I|}. Union over U, all 2^m subsets and at most n+1 ranks gives probability ≤C_q(n+1)2^m q^{−ε²n²}. The assertion is simultaneous, allowing the eventual separator sides to depend arbitrarily on the matrix.

## 4. Full-rank fixed-slice threshold: direct proof of Theorem A

Fix k/n→t∈(0,1), m/n→β>1. Work on full rank, a high-probability event.

If D(β)<t, choose a nonzero functional y with minimum support d_m. Let X be the indices in its kernel and Y the support. The X columns span a hyperplane: if their rank were ≤n−2, their annihilator would have dimension ≥2. Choose a functional z independent of y in that annihilator, pick i∈Y, and form z−(z·v_i)/(y·v_i)y. This nonzero functional annihilates X and v_i, contradicting minimality of y's support (full rank implies its support nonempty). Thus r(X)=n−1. Since d_m<t n+o(n)<n whp, s=r(Y) satisfies 1≤s≤d_m≤n−1, and r(X)+r(Y)−n=s−1. This is a vertical s-separation. Therefore κ≤d_m<k with probability tending to one.

If D(β)>t, choose c>0 sufficiently small that D(β)>t+4c and t+4c<1, and use d_m≥(t+3c)n with probability tending to one. Suppose a vertical j<k separation exists. Write r=r(X)≥s=r(Y) after swapping. Then r,s≥j, r+s≤n+j−1. Both r,s<n since r=n would imply s≤j−1, impossible. Put a=n−r≥1 and b=n−s≥a.

**Case a≥cn.** For fixed r,s, subspaces U,V of ranks r,s can be chosen in at most C_q² q^{ar+bs} ways. For each assignment of x columns to X and y=m−x to Y with x≥r,y≥s, the probability of inclusion in U,V is q^{−ax−by}≤q^{−a(m−s)−bs}, since b≥a. Multiplying counts yields q^{−a(m−r−s)} C_q². Here m−r−s≥m−n−k+2≥c' n for some c'>0, since β−1>D(β)>t. Union over ≤2^m assignments and ≤n² rank pairs gives O(n²2^m q^{-cc'n²})→0. There is no assumption of independence between the chosen subspaces and matrix: all subspaces and assignments were enumerated deterministically.

**Case 1≤a<cn.** Since r+s≤n+j−1, s≤j−1+a≤k+a−2≤(t+2c)n eventually. The subspace U=span X is proper, so at least d_m columns lie outside U (take any nonzero annihilator of U). All must be in Y, hence |Y|−s≥cn, and s≤(1−c)n. This contradicts the simultaneous rank-deficient-subset estimate in §3. 

Combining both cases proves P(κ≥k)→1 for D(β)>t and →0 for D(β)<t. The upper transition uses a codimension/rank dichotomy: high-codimension covers are killed by quadratic exponents; low-codimension covers would require anomalously excessive dependencies beyond the minimal cocircuit. Merely using the minimum distance as a necessary condition does not suffice.

## 5. From fixed slices to the actual process

For a matroid of rank n, suppose there is a vertical j-separation and delete one element from X without lowering overall rank. If r(X) stays the same, the separation persists. If it drops by one but remains ≥j, again the same separation persists. If r(X)=j before deletion, after deletion its rank is j−1, and the sum-overlap decreases by one; then the restricted partition is a vertical (j−1)-separation for j≥2. The only problematic arithmetic case is j=1 and r(X)=1→0, but it is impossible when overall rank is unchanged: the original inequality gives r(Y)≤n−1, whereas after deletion the total rank would be r(Y). Thus any vertical j<k separation at a full-rank later prefix implies a vertical separation of order <k at every full-rank earlier prefix. Equivalently κ is nondecreasing along additions after full rank. This is the source's fixed-rank deletion argument, spelled out for all edge cases.

Before full rank, take f=ceil(log log n)→∞. The first n−f columns are linearly independent except with probability ≤Σ_{i=0}^{n−f−1}q^{i−n}=O(q^{-f}). Extend them to a basis, condition on this prefix, and express the next 2f columns in that basis. Their coefficient array is iid uniform. The events that each of the first n−f coordinate rows is all zero over those 2f columns are independent, each probability q^{-2f}. Since (n−f)q^{-2f}→∞, with probability tending to one some such row is all zero. Its corresponding original basis column is a coloop at every prefix n−f≤m≤n+f. A matroid of rank at least 2 with a coloop has a vertical 1-separation (the single coloop versus complement); free matroids of size≥2 also do. Hence κ(M_m)=1 simultaneously for all 2≤m≤n+f with probability tending to one. Meanwhile rank A_{n+f}=n with probability ≥1−q^{-f}. These events need not be independent; the union bound suffices.

Now fix β_-<β_t<β_+, both >1, and take m_±=floor(β_±n). The fixed-slice conclusion shows with high probability κ(M_{m_-})<k≤κ(M_{m_+}); the preceding uniform early bound and monotonicity from n+f imply m_-<τ_k≤m_+. Let β_±→β_t. Existence and uniqueness of β_t follows from §3, and multiplying the entropy equation by β_t log q gives exactly Eq. (2) at equality. This proves Theorem A.

## 6. Exact equality with the minimum distance when D(β)<1

The next argument is independent of the intended-clock convention and strengthens the fixed-slice theorem. Write D=D(β)∈(0,1), α=β−1>D. Choose ε>0 sufficiently small that D+2ε<1 and D+ε<α. We will further shrink ε and choose c>0 small.

**Near-minimal hyperplane complement independence.** With high probability, for every hyperplane U whose outside count w≤(D+2ε)n, the outside columns are linearly independent. To see this, fix U=ker y and choose coordinates with y the first coordinate. Conditional on all first-row entries, the remaining n−1 coordinates of every column are iid uniform and independent. If the outside count is w, their projected (n−1)×w random matrix has column rank w except with probability at most (q^w−1)q^{-(n−1)}; this suffices for independence of the original w columns. Uniformly for w≤(D+2ε)n this is ≤q^{-(1−D−2ε)n+1}. The expected number of hyperplanes with outside count ≤(D+2ε)n is at most q^{[1−β(1−H_q((D+2ε)/β))+o(1)]n}, by the binomial exponent (shrink ε so (D+2ε)/β<η). The exponent in brackets tends to zero as ε→0. Choose ε so it is less than (1−D−2ε)/2. Summing the conditional bound over all N_n hyperplanes proves the assertion. In particular, the minimum-support hyperplane has independent outside columns on d_m≤(D+ε)n.

Choose now c>0 with D+ε+c<1, α>D+ε, and c<(D−ε)/(2q). On the events already established d=d_m lies between (D−ε)n and (D+ε)n. Suppose there were a vertical j<d separator of ranks r≥s, codimensions a≤b. For a≥cn, exactly the §4 high-codimension enumeration applies with k replaced by the deterministic upper bound (D+ε)n. Its margin is α−D−ε>0. Thus this case has vanishing probability.

If 2≤a<cn, choose two independent functionals y,z in the annihilator of U=span X. There are q+1 projective forms in their 2D span. For any column outside the common kernel of y,z, exactly q of these q+1 forms evaluate nonzero: the evaluation map on this 2D space is a nonzero linear functional with a 1D kernel. Columns inside the common kernel are counted zero times. Each of the q+1 forms has support ≥d, so at least (q+1)d/q columns lie outside this common kernel, and hence outside U. Thus |Y|≥(1+1/q)d while s≤j−1+a≤d−2+a<d+cn. It follows that |Y|−s≥d/q−cn≥(D−ε)n/(2q). Also s≤(D+ε+c)n< n. The simultaneous rank-deficit bound contradicts this for a fixed positive ε' smaller than both margins. 

If a=1, r=n−1, so s≤j<d. Let w be the number of columns outside U. If w≤(D+2ε)n, near-minimal complement independence implies s≥w≥d, impossible. If instead w>(D+2ε)n then |Y|−s≥εn and s≤(D+ε)n<n, again impossible by the simultaneous rank-deficit bound. This deals with every proper rank side, with no issue from loops or parallel columns.

Therefore κ≥d with probability tending to one. Conversely the minimum-support hyperplane has X span n−1 by §4 and outside count d≤n−1, with Y independent by the near-minimal complement result. It gives a vertical d-separation (indeed a separator of order ≤d already suffices by §4). Hence κ=d whp, proving Theorem B. This structural statement may fail for D≥1 and we make no such claim: finite vertical connectivity is always ≤n−1 and infinity is possible.

## 7. Prior-derived distribution transfer, including the hitting window

Conditioned on full rank, the row space of A_m is uniform among n-dimensional subspaces of F_q^m (right GL_m invariance, transitive action). Therefore Theorem B and Hao–Huang–Livshyts–Tikhomirov, *Distribution of the minimal distance of random linear codes*, arXiv:1912.12833v2, https://arxiv.org/html/1912.12833v2, Theorem 1.1 and Proposition 2.1 (explicit weight distribution with nonzero-coordinate parameter η), imply uniformly over integer k
P(κ(M_m)≥k)=[1−P(Bin(m,η)≤k−1)]^{(q^n−1)/(q−1)}+o(1),
whenever m/n→β>1 and D(β)<1. The HHLT abstract writes binomial parameter 1/q, but their actual weight variable in §2 is the nonzero count with parameter η. Their known much sharper error for the code itself is not claimed for the matroid transfer beyond o(1). HHLT's discrete Gumbel law Theorem 1.2 transfers under the same stated interior condition. It is not a new coding-theory result.

In particular for k_n/n→t∈(0,1) and m_n/n→β_t, §5 gives, uniformly in each such prescribed sequence,
P(τ_{k_n}≤m_n)=[1−P(Bin(m_n,η)≤k_n−1)]^{N_n}+o(1).
This formula captures even the order-one discrete hitting window with exact binomial quantities and accommodates arbitrary deterministic sublinear changes of k_n. It entails no claim that the entire process of minimum-distance fluctuations is independent over m. The transfer is pointwise in m, which suffices for the hitting distribution because the actual vertical-connectivity path is nondecreasing after full rank with the early exception isolated.

## 8. Prior/novelty boundary

Classical random linear code distance threshold (Gilbert–Varshamov typical law), fixed k Kordecki–Łuczak, Kelly–Oxley upper bounds and Gao–Mausberg–Nelson lower bound and monotonicity are explicit prior. HHLT 1912.12833 gives the strong independent-binomial comparison and discrete Gumbel for the code, not the simultaneous separator argument proved here. This manuscript's proposed new part is ruling out every noncocircuit vertical separator at the exact linear threshold, including exact equality with row-code distance while D<1.

Direct journal/current arXiv source confirms the full interior linear asymptotics are expressly asked; searches 2026-12-27 for exact source ID, title/authors and “vertical connectivity”/random matroid entropy threshold found the source and earlier code-distance literature, not an exact solution. Indexed specialist searches for source ID and topic across Hexagon, World Research State, Project Diderot, TrureTuring found no exact match; independent direct source and indexed specialist searches also found no matched exact theorem, but indices are not exhaustive. GitHub code search on live blakestone-x/math for 2404.17024 and Gao Mausberg Nelson yielded zero results. Internal random-linear-code automorphism/birthday theorem is a different probabilistic regime/question, and no such prior result is being republished. No novelty guarantee or first-solution claim. Remaining questions include t=1, exact infinity threshold and critical-number/minor questions in other source sections. No external review or Lean certification yet. The t=1 intersecting-code threshold follows from classical random linear-code fixed-local-property entropy theory and Kelly–Oxley’s hyperplane-cover equivalence; this is not a new endpoint theorem.
