# Gaussian Betti law at every fixed late symmetric Hassett stage, with exact variance coefficient

Candidate for independent audit. Resolves the fixed collision-cutoff portion of Choi–Kiem's geometric transition question, not arbitrary growing collision cutoffs. No public edits.

## 1. Scope, statement, prior

Choi–Kiem, Asymptotic distribution of the Betti numbers of overline M_{0,n}, PNAS123 (2026), DOI10.1073/pnas.2601111123, latest arXiv2601.08369v2 https://arxiv.org/html/2601.08369v2 §5.3 after Fig7 explicitly asks at which stage of weighted blowups their Gaussian Betti distribution emerges and its geometric reason. Kiem–Moon, Osaka J.Math.48 (2011), Thm1.1 and proof pp3–4, https://arxiv.org/pdf/1002.2461, gives exact blowup sequence for n=2m+1 smooth GIT quotient Y_n=(P¹)^n//SL₂: stage k=1,...,m−2 blows up label collisions of size m+1−k, with weights 1/(m+1−k)<ε≤1/(m−k). Earlier companion exact12967B SHA8f24df7ed4c4b4708f9d9ad90cb11575579c129fc6e611282c7150080b843258 [first-wall companion](../Proof.md) proves first wall exact triangular macroscopic law and excludes linear variance whenever cutoff r=m+1−k≫√n; all proportional stages non-Gaussian. Here prove affirmative fixed-r side.

Fix an integer r≥3 independent of n. Take odd n=2m+1 sufficiently large, ε any fixed rational weight in (1/r,1/(r−1)] (the chamber has maximal allowed collision multiplicity r−1). Let Y_{n,r}=overline M_{0,n·ε}, i.e. k=m+1−r. Complex dimension n−3, even cohomology. Let K_{n,r} be half-degree with probability proportional to b_{2j}(Y_{n,r}).

Define
 w_d(v)=Σ_{j=1}^{d−2} exp[v(j−(d−1)/2)],   d≥3,
 Ψ_v(y)=Σ_{d≥3} w_d(v)y^d/d!,  P_{r,v}(z)=Σ_{3≤d<r} w_d(v)z^d/d!.
Let R_r∈(0,1) be unique solution
 R_r−P_{r,0}(R_r)=e−2.                                   (1)
Define explicit positive constant
 ν_r=[ (3−e)/6 − ∂_v²P_{r,v}(R_r)|_{v=0} ]
                       /[ R_r (1−P'_{r,0}(R_r)) ].        (2)
Then
 (K_{n,r}−(n−3)/2)/√n ⇒ N(0,ν_r)                        (3)
in distribution and all absolute polynomial moments; Var K_{n,r}/n→ν_r. For r=3 (ordinary stable moduli), P=0, R=e−2, and ν_3=(3−e)/(6(e−2)), exactly Choi–Kiem's known coefficient (credited, no novelty claim). For every fixed r≥4 this gives Gaussian already at earlier stages, with a distinct explicit equation for variance and a structural reason. Sequentially as r→∞, ν_r→1/12. This is a limit of the FIXED-r constants and NOT an assertion for any arbitrary r_n→∞, nor resolution of precise crossover window. We do not claim even n or symmetric-group quotients.

Prior ingredients: Li Li, Chow motive of Fulton–MacPherson configuration spaces and wonderful compactifications, arXiv math/0611459 https://arxiv.org/pdf/math/0611459 Thm3.1 p9 gives exact positive motive decomposition for building-set compactifications with nest-dependent Tate shifts; his Theorem4.1 p20 derives child-count factors for ordinary diagonal nests. Totally prior. Kiem–Moon already cites Li's building-set geometry; our application to quotient arrangement and asymptotic finite-core transfer is new candidate. Classical Hausmann–Knutson Cor4.3 counts weighted smooth GIT/3D polygon core Betti numbers, https://arxiv.org/pdf/dg-ga/9706003 p14, and main Dombry–Mazza companion derived universal core total bound. Standard smooth implicit singularity/quasi-powers analytic combinatorics credited (Flajolet–Sedgewick). Direct current literature search Choi Kiem intermediate symmetric Hassett fixed weight Betti normality, source ID with transition, WRS/Hexagon/AIProofWatch, found original and authors' arXiv2610.38161 fixed genus≥1 ALL-LIGHT models (not genus0 fixed positive weights); their recent any-curve FM results also distinct. No matching theorem found; repository 1002.2461 and Kiem Moon Betti exact zero prior to earlier companion (same-program own overlap explicitly acknowledged). Negative gates provisional. No first claim for ordinary r=3, Li motive formula, or Kiem–Moon construction.

## 2. Exact quotient-diagonal building set and nest weights

For odd n stable=semistable symmetric GIT. Every stable tuple has at least three distinct points and no coincident block larger than m; PGL₂ acts freely and smooth quotient operations commute, as Kiem–Moon proof p3. In Y_n let D_S locus with labels S coincident for r≤|S|≤m. These smooth closed quotient subvarieties form a building set for the arrangement of their nonempty intersections. Here are details to justify applying Li Thm3.1 literally, not assume a motive formula for arbitrary stack.

Before quotient, intersections of these diagonal conditions are indexed by partitions of labels obtained by merging overlapping prescribed blocks. They are nonempty on stable locus iff every merged block has size≤m; for such partition choose distinct points for all its blocks. There are at least three blocks since n odd and max≤m. Each intersection is irreducible smooth open of product (P¹)^k, and its quotient is smooth irreducible projective weighted GIT with integer weights the block cardinalities. No semistable boundary exists because total n odd forbids exact half; all stable points have free PGL₂ action. Diagonal tangent equations are locally equalities of coordinates within blocks; different initial diagonals intersect cleanly, tangent intersections give merged partition conditions. Smooth quotient preserves these tangent assertions (common free orbit tangents may be removed via local slice/normal equations). Each nontrivial block in an intersection is a union of overlapping originally chosen blocks, hence size≥r. Minimal members of building set containing that intersection are exactly D_B for its individual nontrivial merged blocks B, which have disjoint labels, transverse independent equality constraints, and their intersection is the given stratum. This is Li's defining building-set property.

The Li nests are precisely laminar collections of such S with nonempty common intersection: incomparable overlapping labels are forbidden, since their union if stable is another member of building set containing the entire merged diagonal as intersection of the two; if union>m intersection empty. Disjoint label blocks meet transversely and have as minimal factors those very blocks, so incomparable disjoint families are permitted; a nested chain of label inclusions corresponds to reverse geometric inclusions. More formally Li's nest definition via a chain of intersections and their minimal factors yields this family: order a laminar forest by growing ancestors, successively replacing each block's disjoint descendants by their union at that step (reverse geometric chain if needed); intermediate partitions have allowed block sizes≤m. Conversely factors at successive nested partitions produce laminar blocks. This is the same combinatorial proof as Li's Theorem4.1 for diagonal arrangement, with only restriction to nonempty stable intersections and sizes≥r. No additional empty/forbidden nests. Every laminar collection whose maximal blocks have size≤m has stable intersection by assigning distinct positions to maximal blocks and singletons (at least three such root groups).

The wonderful compactification is exactly Kiem–Moon stage k=m+1−r: blow up these diagonals in decreasing label size (geometric inclusion-compatible order), strict transforms, with all earlier unstable centers having empty stable preimages, and quotient commutes with blowup as their construction proves. Thus Li Thm3.1 applies to smooth projective Y_n and this building set. Its cohomological realization gives exact additive Poincaré formula
 P_{Y_{n,r}}(u)= Σ_{laminar forests F} P_{core(F)}(u) · ∏_{internal S in F} (u+...+u^(d_S−2)).  (4)
Here forest consists of internal S (r≤|S|≤m) and all singleton leaves, with root groups maximal S and remaining singletons; d_S number of immediate children of S including singleton children not belonging to any smaller chosen S. Core is GIT quotient with root block weights their cardinalities, total n. Explanation of factor: Li r_G=dim(intersection of strictly containing geometric members of nest)−dim G; inside label block S, the maximal proper chosen descendants are disjoint children, and their total equality codim is Σ_(non-singleton child)(|child|−1). Subtract from dim difference |S|−1 gives r_G=|S|−1−Σ(|child|−1)=d_S−1. Tate shift 1,...,r_G−1 gives factor shown. If d_S=2, factor empty and forest contributes zero, so restrict to internal degree≥3. Empty nest yields all singleton roots and base Y_n. Weighted core has k≥3 root groups and all weights≤m; strict polygon inequality and genericness follow from odd total. By Hausmann–Knutson even cohomology and Poincaré duality, its half-degree center (k−3)/2. All contributions nonnegative; motive decomposition realizes true Betti count, not alternating Euler signs.

For core total B_core use exact universal bound (previous polygon theorem derived directly from HK):
 1≤B_core≤2^(k−1)√(k−1)/2 ≤ k 2^k.                    (5)
Lower since nonempty, upper from B_core=Σ_j(k−2−2j)a_j with a_j counts short subsets containing longest; a_j≤binom(k−1,j); sum of positive part ≤2^(k−1) E[√(k−1)(−T)_+ ]≤2^(k−1)√(k−1)/2. For k=3 polygon triangle core a point, lower enough. Ordinal labels of roots do not affect B_core, which depends symmetrically on their sizes. This will be the only core size estimate needed.

## 3. Rooted decorated trees and genuine analytic scheme

A component (one root group) with s labeled leaves is either a singleton (s=1) or a rooted tree all internal clusters have at least r descendant leaves, every internal node has d≥3 children, and decoration integer j=1,...,d−2. Tree weight exponent is sum of j. Different children unordered (label sets disjoint). Every such tree obtainable from laminar labels uniquely, and upper bound on cluster sizes is automatic when root size≤m. Center of decoration distribution exactly (s−1)/2: for each tree sum internal (d−1)=s−1, and j center (d−1)/2, including singleton. Define F_s(v)=weighted sum over these labeled trees with factor exp(v(degree−(s−1)/2)); zero for 2≤s<r, positive for s=1 or s≥r (star with s children), entire and even in v. Exponential GF T(z,v)=Σ_s F_s(v) z^s/s!.

Decomposition by root children gives
 T=z+Ψ_v(T)−P_{r,v}(z).                                 (6)
Indeed internal root chooses unordered collection of d≥3 child trees with centered weight w_d(v). The only forbidden totals <r occur when every child singleton (any nonsingleton child already≥r), so subtract precisely terms d<r with T replaced by z. Thus equation exact, with nonnegative ordinary coefficients at v=0. Rewrite with U=T−z,
 U=Ψ_v(z+U)−Ψ_v(z)+[Ψ_v(z)−P_{r,v}(z)],
which at v=0 is a nonnegative analytic implicit scheme, even though (6) displays subtraction.

At v=0, w_d=d−2 and Ψ_0(y)=(y−2)e^y+y+2, so y−Ψ_0(y)=(2−y)e^y−2, derivative (1−y)e^y positive until y=1, zero there, second derivative −y e^y negative at1. Let H_r(z)=z−P_{r,0}(z). For z∈[0,1], derivative ≥1−P'_{r,0}(1)>0 since Ψ_0'(1)=1 and omitted tail positive. H_r(0)=0, H_r(1)> e−2 (strictly because P_r truncates Ψ). Unique R∈(0,1) with H_r(R)=e−2. Positive real branch T increases from0 to1 on [0,R), analytic before R since derivative in T nonzero, and has nonzero square root at R because derivative in z positive and second y derivative negative. Nonnegative coefficients and Pringsheim show radius exactly R: a smaller positive singularity contradicts regular real implicit solution, a larger radius contradicts square-root branch. T(R)=1 by monotone limit. At any complex z on |z|=R other than R, triangle inequality strict |T(z,0)|<1 since coefficients positive at s=1 and every integer s≥r, any phase equality would force consecutive exponents same phase and z/R=1. In particular |Ψ'_0(T)|<Ψ'_0(1)=1; implicit derivative nonzero there, ordinary analytic continuation past circle. This proves unique dominant singularity and a Δ-domain.

For completeness uniform complex v near0 needed for quasi-powers/derivatives. Ψ_v entire in y and jointly analytic in bounded v by factorial tail; P finite polynomial. Critical point τ(v) solves Ψ'_v(τ)=1, analytic near τ(0)=1 by Ψ''_0(1)=e≠0. Radius branch R(v) analytic near R(0)=R by equation
 R(v)−P_{r,v}(R(v))=τ(v)−Ψ_v(τ(v)),
derivative in R positive at0 as above. Both branches are even in v by even weights and uniqueness. Local factorization of analytic function y−Ψ_v(y) around critical point gives difference from critical value =−(y−τ(v))² times analytic nonzero factor, with positive factor at v=0. Similarly z−P minus critical value linear at R(v). Taking analytic square roots and applying inverse function theorem to (y−τ(v)) times analytic factor yields local expansion
 T(z,v)=τ(v)−c(v)(1−z/R(v))^(1/2)+c_2(v)(1−z/R(v))+...,
convergent in square-root variable, c analytic nonzero and c(0)>0. Branch matches real increasing solution at v=0, and by analytic continuation the power-series branch near z=0. Uniform Δ-domain for z/R(v): away from a small disk about1, choose slightly expanded compact annulus region on which v=0 branch derivative remains nonzero, by previous strict modulus and compactness. The analytic implicit function theorem on finitely many neighborhoods continues branch for small |v|; they agree on overlaps by uniqueness and connection to original disk (shrink neighborhoods if needed). Inside small disk about1 use explicit local square-root expansion matching outer continuation on overlap. Near z=0 formal analytic branch given by ordinary implicit derivative at0, also uniformly. Thus same Δ-domain and local Puiseux expansion with analytic, uniformly bounded coefficients on sufficiently small closed v disk. This standard analytic square-root schema justifies uniform transfer (Flajolet–Sedgewick singularity analysis with parameters):
 [z^s]T(z,v)=C(v) R(v)^(-s) s^(-3/2) (1+O(1/s)),         (7)
uniform for complex v near0, C(v)=c(v)/(2√π) analytic and nonzero. Remainder after local analytic terms and next square-root term is relative O(1/s); regular local integer powers do not contribute leading algebraic coefficient. In particular a_s=F_s(0)R^s/s!≥0, Σ a_s=T(R,0)=1, a_s∼C(0)s^-3/2, and a_s≤C_0 s^-3/2 all s≥1. No probabilistic tree asymptotic assumption.

Let μ_s(v)=F_s(v)/F_s(0) for possible component sizes. By (7) choose analytic logarithm near0 and write, for large s,
 log μ_s(v)=s log[R(0)/R(v)]+log[C(v)/C(0)]+E_s(v),
where E_s even analytic, E_s(0)=0, uniform O(1/s) on fixed smaller complex disk by nonzero leading term. Cauchy estimate plus evenness gives E_s(v)=O(|v|²/s) on a further fixed disk. Let ν_r=−R''(0)/R (R'(0)=0). Then
 log μ_s(v)= ν_r s v²/2 + O(s|v|⁴ + |v|²)                (8)
uniform over all possible s and small complex v, extending to finitely many small sizes by even analyticity of their finite mgf. In particular valid for singleton μ_1=1 with O(v²) term absorbing main. Centering exact so no linear terms.

Variance constant: differentiate critical equation twice at v=0. All first derivatives in v vanish; τ derivative term multiplied by 1−Ψ'_0(1)=0. Hence
 R''(0)=[∂_v²P_{r,v}(R)|_0−∂_v²Ψ_v(1)|_0]/(1−P'_{r,0}(R)).
Compute w''_d(0)=(d−2)((d−2)²−1)/12=(d−1)(d−2)(d−3)/12. Thus ∂_v²Ψ_v(y)|_0= (1/12)∫_0^y t³ e^t dt, and at y=1 equals (3−e)/6. Since R<1 and P truncation, numerator for ν strictly positive. This proves (2), and r=3 matches prior exact coefficient.

## 4. The weighted core remains negligible: rigorous root count bound

From (4), sum over unordered root label groups in forest. Order them artificially and divide by k!, where k number of roots; ordered block size list s_i has multinomial n!/∏s_i! allocations of labels. All s_i≤m, and sum n. Product of component count F_{s_i}(0) and core total B_core(s) is total Betti weight. Thus exactly
 B_{n,r}=(n!R^-n) Σ_{k≥3} (1/k!) Σ_{s_1+...+s_k=n;1≤s_i≤m}
                    B_core(s) ∏ a_{s_i}.               (9)
Zero a_s excludes absent sizes. This includes base as k=n singleton roots. Conditional forest distribution weighted by its whole cohomology contribution equals this positive measure on k,s (and individual decoration choices). The inner dependence on sizes only via core, no other missing factors.

Lower bound on normalized sum in (9): take k=3 and s1,s2 in [0.30n,0.34n] integers, s3=n−s1−s2 in [0.32n,0.40n], all ≤m and ≥r eventually. There are Θ(n²) sizes and product a_{s_i}≥c n^-9/2. Core is nonempty triangle (point, B≥1). Hence sum≥c n^-5/2. This is why conditioning against a single giant root does not create an exponentially small denominator.

Upper for prescribed k: drop collision cap, any composition of n has a part ≥n/k. Choose index (overcount k); fixing remaining values determines this part, and sup a_s for s≥n/k is ≤C_0(k/n)^(3/2). Remaining a_s sum to1 by (7). So composition sum ≤ C_0 k^(5/2)n^-3/2. By (5) and 1/k!, normalized probability of root count k under Betti weight bounded
 P(k)≤C n k^(7/2) 2^k/k!.                               (10)
Consequently k≤⌈10 log n⌉ with probability→1, with superpolynomial decay of tail by Stirling (for n large). Stronger for any fixed θ, expectation of exp(|θ|k/(2√n)) on complementary tail tends0: replace 2^k with (2 exp(|θ|/(2√n)))^k≤(2 exp(|θ|/2))^k and same factorial decay. No assertion k tight needed.

## 5. Gaussian limit from component quasi-powers; all moments

Conditional on root sizes and label allocation, uniform degree counts from (4) factor into independent rooted decorated component degree variables and core degree variable. Their exact centers are (s_i−1)/2 and (k−3)/2, summing to (n−3)/2. For v=θ/√n real θ fixed, product rooted centered mgf by (8) is
 exp[ ν_r n v²/2 + O(n|v|⁴+k|v|²)]
 = exp[ν_r θ²/2 + O_θ(n^-1+k/n)].
This holds even for small component sizes; no lower cutoff or hidden uniform CLT argument. For core centered degree support [−(k−3)/2,(k−3)/2], centered mgf lies between exp(−|θ|k/(2√n)) and exp(|θ|k/(2√n)). Thus on k≤10 log n conditional full centered mgf tends exp(ν_r θ²/2) uniformly in sizes. On complementary tail rooted product bounded by a constant (k≤n), and expected core bound tends0 by (10). Averaging proves mgf convergence for every fixed real θ. In particular distribution converges Gaussian and uniform exponential moments near0 give convergence in every absolute polynomial moment. Variance law follows. No local limit assertion, no assumption of Gaussian core; core may itself have broad/non-Gaussian distribution, but its dimension logarithmic with high Betti weight and therefore negligible.

Geometric explanation: late-stage cohomology is a positive sum over nested diagonal forests, of which root groups collapsing to a residual GIT core number at most logarithmically under normalized Betti mass. Independent rooted collision decorations supply extensive variance; core's own non-Gaussian behavior no longer contributes at √n scale. This addresses a substantial actual portion of Choi–Kiem's requested transition mechanism.

## 6. Sequential limit of variance constants as r grows (not joint-stage theorem)

Define T_r^tail(z)=Ψ_0(z)−P_{r,0}(z), t_r=T_r^tail(1)∼(r−2)/r! as r→∞ by consecutive term ratios O(1/r). Let d_r=1−R_r>0. Since H_r(R_r)=e−2 and H_∞(z)=(2−z)e^z−2 is strictly increasing below1, R_r→1 (uniform truncation on [0,1]). Taylor H_∞(1−d)=e−2−(e/2)d²+O(d³) gives
 (e/2)d_r²(1+O(d_r))=T_r^tail(R_r)≤t_r,
so d_r=O(√t_r), hence r d_r→0. Tail relative variation is O(r d_r): 0≤t_r−T_tail(R)≤d_r T_tail'(1), and T_tail'(1)=O(r t_r) by same factorial ratio. Thus T_tail(R)∼t_r and d_r∼√(2t_r/e). Denominator
 R_r(1−P'_r(R_r))=R_r[(1−R_r)e^(R_r)+T_tail'(R_r)]∼e d_r
because T_tail'(1)=O(r t_r)=o(d_r).

Let Q(y)=∂_v²Ψ_v(y)|_0=(1/12)∫_0^y t³ e^t dt. Numerator Q(1)−∂_v²P_{r,v}(R_r)|_0 = Q(1)−Q(R_r)+Q_tail(R_r). First term ∼(e/12)d_r; second ≤Q_tail(1)=O(r² t_r)=o(d_r) from w''_d(0) polynomial ratio to d−2. Hence ν_r→1/12. No uniformity in r in earlier singularity transfer; the base radius tends1 and derivative tends0, so cannot claim arbitrary joint r_n growth from this sequential limit. The earlier companion excludes linear variance for r_n≫√n; the exact crossover remains an important open question.
