# Exponential-dimensional coherence and the complete entropy/escaped-covariance variational law

Reviewed mathematical manuscript, 25 December 2026. Two independent internal mathematical audits passed; an additional collaborating reviewer corroborated the all-law extension.

## 1. Source, exact scope and contributions

Qi-Man Shao and Wen-Xin Zhou, *Necessary and sufficient conditions for the asymptotic distributions of coherence of ultra-high dimensional random matrices*, Ann. Probab. 42 (2014), 623–648, DOI 10.1214/13-AOP837, arXiv:1402.6173v1, Remark 2.1 (physical PDF p. 3) explicitly leaves open the distribution-dependent first-order coherence limit when log(p)/n tends to a positive constant. The previously known Gaussian result of Tony Cai and Tiefeng Jiang, *Phase Transition in Limiting Distributions of Coherence of High-Dimensional Random Matrices*, J. Multivariate Anal. 107 (2012), 24–39, DOI 10.1016/j.jmva.2011.11.008, arXiv:1102.2926, is sqrt(1−exp(−4γ)) at log(p)/n→γ∈(0,∞). That Gaussian/spherical result, the primary source's subexponential moderate-deviation regime, and the original proofs are prior.

Our principal result is an exact distribution-dependent first-order formula for the exponential regime for every nondegenerate finite-variance law. The additional growing-alphabet argument of Section 2A, independently suggested by the review lane, removes all tail-regularity assumptions. For laws with regular one-sided log-quadratic tails (including arbitrary bounded laws, both superquadratic tails, positive finite quadratic rates that may differ by sign, and one infinite and one finite rate), an explicit marked escape cone characterizes the variational state closure. For every law admitting no positive exponential-square moment we prove exact coherence saturation at one even for irregular sparse tails. We do not claim the full second-order extreme-value law. A more general supporting theorem characterizes the complete joint empirical distributions and escaped second moments across any fixed number of columns.

Two methodological antecedents are important. Parham Noorzad, Michelle Effros and Michael Langberg, *The Multivariate Covering Lemma and its Converse*, arXiv:1508.03349v2, Theorem 1, sections 3–5 and the proof's overlap-subset second moment, already establish the all-subset rate-constraint mechanism for independent codebooks generated under target marginals. We do not claim a new covering lemma principle. Our exact finite-type computation below is that mechanism in the independent column setting; the distinction is empirical-set convergence with arbitrary reference distribution and the escaped-moment/coherence application. Steven S. Kim and Kavita Ramanan, *A conditional limit theorem for high-dimensional ℓ^p spheres*, J. Appl. Probab. (2019), arXiv:1509.05442, Proposition 3.10 proof, equations (3.6) and subsequent tilted-measure calculation, already give the scalar entropy plus escaped-moment large-deviation penalty for generalized Gaussian inputs. The entropy-tilt method below is expressly credited to that prior approach. We combine the multi-column all-subset constraints, marked matrix escapes and exact feasibility in one exponentially large empirical ensemble, rather than claim first discovery of either ingredient.

## 2. The empirical spectrum of an exponentially large set of columns

Let P be a Borel probability law on R, and for each n let X_1,...,X_{p_n} denote independent columns, each a vector of n IID P entries. Assume log(p_n)/n→γ with 0<γ<∞. The random arrays for different n may be coupled arbitrarily, including as one infinite IID array; all almost-sure assertions hold for any such coupling. Fix a positive integer k. For any ordered k-tuple I=(i_1,...,i_k) of distinct column indices, write

    L_I = (1/n)sum_{r=1}^n δ_(X_{r,i_1},...,X_{r,i_k}).

For every probability Q on R^k and nonempty S⊂[k], write Q_S for its marginal on the coordinate subset S in increasing order. D(Q||P^k) denotes relative entropy in natural logarithms with value +∞ when absolute continuity fails. Define the compact weak-topology candidate set

    F_k(γ) = { Q: D(Q_S||P^{|S|})≤|S|γ for all nonempty S⊂[k] }.

**Theorem 1 (empirical-distribution characterization).** For arbitrary P, the finite random set of all L_I converges almost surely in Hausdorff distance for any compatible bounded weak metric to F_k(γ). This includes simultaneous attainability throughout the closed feasible region, not only existence of a tuple with a specified strictly feasible typical law. The all-subset conditions (rather than merely the full joint entropy) are essential because each marginal tuple must itself be present in the ensemble. The proof uses the standard multivariate covering mechanism credited in Section 1.

### 2.1. Exact finite-type second moment

The following computation will be reused for escaped moments. Let R be a probability on a fixed finite alphabet with zero-probability letters removed. Divide the p_n columns into k disjoint groups of size N=floor(p_n/k), ignoring the remainder. Consider a prescribed joint type T_m on R's k-fold alphabet over m rows, m=n−b where b is any fixed nonnegative integer. Let p_S be the exact probability that |S| independent R columns over those rows have type (T_m)_S; let p_full denote the k-column probability. If desired, impose extra conditions on b reserved rows: for group j, its column's entries in these rows must satisfy a predetermined product event A_j with probability q_j>0, independently of the m bulk rows and other columns. Set q_S=prod_{j∈S}q_j and q_full=prod_j q_j, using q_j=1 when b=0. For tuples choosing one column per group, let Z count those satisfying their reserved-row conditions and the complete bulk type.

Then E Z=N^k q_full p_full. For any two such tuples that share exactly the column indices in S, the probability both succeed is

    (q_full p_full)^2/(q_S p_S).                            (1)

To prove this, the shared columns must satisfy the shared extra events (probability q_S) and have exactly the projected bulk type (probability p_S). Conditional on any particular shared bulk sequence with that type, the probability of completing it to the full type is independent of the sequence: any two shared sequences of the same type can be transformed into one another by a common row permutation, while all unshared IID columns are invariant under that permutation. By averaging the conditional probability it equals p_full/p_S. The unshared groups of the two tuples use distinct whole independent columns, so their conditional completions are independent, and independent extra-row events give the factor q_full²/q_S. Multiplication proves (1), including S=[k]. Disjoint tuples have independent events. There are at most N^{2k−|S|} ordered tuple pairs with that overlap, so

    Var Z/(E Z)^2 ≤ sum_{nonempty S⊂[k]} N^{−|S|}/(q_S p_S).
                                                               (2)

For finite alphabet types the ordinary multinomial bounds give, uniformly for all such types,

    p_S ≥ (m+1)^{−|A|^{|S|}} exp(−m D((T_m)_S||R^{|S|})).

They follow by counting sequences of the given type and bounding its multinomial count between polynomial times exp(mH) and exp(mH). Thus if all target entropy constraints, augmented by reserved-row log costs, are strictly below |S|γ, then (2) decays exponentially as n→∞; Chebyshev bounds P(Z=0) by (2). This exact computation is the type-class form of the multivariate covering lemma, not an independent prior claim to its principle.

### 2.2. Weak lower and upper bounds

For the lower bound fix Q∈F_k(γ) and a weak neighborhood U of Q. Replace Q by (1−ε)Q+εP^k for sufficiently small ε>0 so the new law remains in U and all constraints are strict (entropy convexity, γ>0). Continue calling this strict law Q. Choose a finite measurable partition of R into cells so fine on a large compact interval carrying nearly all Q-marginal mass that any probability with projected joint cell distribution sufficiently close to Q's projected law is in U. One direct justification uses a bounded-Lipschitz metric for a bounded underlying compatible metric, coupling the two laws by their joint cell labels on the high-probability compact region, with small cell diameter and low complement probability. Since Q≪P^k, remove any P-null cells. By relative-entropy contraction under the partition, all projected constraints remain strict. Approximate the projected Q by valid integer types T_n (round finite cell masses, preserving zeros), so their projected entropies converge. Apply Section 2.1 with b=0 and alphabet law R the cell probabilities under P; with probability 1−exp(−c n) some tuple has type T_n and hence empirical law in U. The precise exponent c>0 depends on Q,U,γ. Borel–Cantelli proves eventual realization almost surely. Compactness of F_k(γ) (entropy sublevel compactness, weak-continuous marginal projections, lower semicontinuity) lets us take finitely many such target neighborhoods for each prescribed positive Hausdorff accuracy, and then countably many accuracies tending to zero.

For the upper bound let K_s={ν:D(ν||P^s)≤sγ}. Each is weakly compact. For any η>0 the closed set of probability laws at weak metric distance at least η from K_s has infimum entropy strictly exceeding sγ: otherwise a sequence of laws violating the distance would have a converging subsequence in a slightly enlarged compact entropy sublevel and limiting law in K_s. By the Sanov large-deviation upper bound for IID samples its empirical probability is at most exp[−n(sγ+c)] for some c>0 for all large n. A union bound over ≤p_n^s ordered tuples of s distinct columns is summable. Thus for all s≤k and countably many η↓0, every empirical s-tuple eventually lies within η of K_s almost surely. It follows that all k-tuples are uniformly close to F_k(γ): if not, take a sequence of offending k-joint laws, each asymptotically close to compact K_k, so a subsequence converges weakly to some Q. The marginal laws are asymptotically close to compact K_s, so their limiting laws lie in those sets by weak continuity of projection. Thus Q∈F_k(γ), a contradiction. The lower and upper bounds prove the assertion. No topology involving unbounded moments has been asserted yet.

## 2A. Universal finite-variance coherence: remove every tail-regularity restriction

The independently suggested growing-alphabet argument below covers irregular positive exponential-square laws, and identifies the augmented-state closure implicitly. Section 3 evaluates it explicitly for regular tails.

For any probability Q on R^k with finite coordinate second moments write its state

    A(Q)=(Q, E_Q xx^T, (E_Q(x_i^+)²)_i, (E_Q(x_i^-)²)_i).

Use the product topology of a bounded compatible weak metric and Euclidean metric on the finite moments. Let

    G_k(γ)=closure { A(Q): Q∈F_k(γ), E_Q|x|²<∞ }.

This closure is essential: with exponential-square rather than superquadratic tails it may contain states for which the matrix and signed moments exceed the corresponding moments of Q. Define for P nondegenerate with finite variance

    C_P(γ)=sup { |Corr_Q(X_1,X_2)| :
       Q∈F_2(γ), finite second moments, both variances positive }.

**Theorem 1A (complete arbitrary finite-variance limit).** For every nondegenerate finite-variance law P and every γ>0,

    L_n → C_P(γ)   almost surely.                            (A1)

If P has a positive exponential-square moment, G_k(γ) is compact, and the finite ensemble of all A(L_I) converges almost surely in Hausdorff distance to G_k(γ) for each fixed k. In this case C_P(γ)=1 if and only if γ≥γ_c of Section 4, with γ_c=∞ in the nonatomic case. The small-γ law C_P(γ)∼2√γ also holds without regular-tail assumptions. If P has no positive exponential-square moment, C_P(γ)=1 for all γ>0. Thus Theorem 1A addresses all finite-variance laws in the original exponential-dimensional regime. No second-order distributional law is asserted.

Proof of augmented-state compactness and upper bound. Suppose E_P exp(tX²)<∞ for some t>0. Choose fixed B large enough that t B−log E exp(tX²)>γ+2. By Chernoff and union over p_n columns, almost surely for all sufficiently large n every column has empirical second moment ≤B. In particular every individual entry in the array has |X_{ri}|≤√(Bn). The same exponential entropy test gives E_Q X_i²≤[γ+log E exp(tX²)]/t for every feasible Q, by truncation and monotone convergence. Thus G_k(γ) is compact by tightness of probability measures and bounded Euclidean moment coordinates; every weak Q coordinate of a closure state remains in F_k(γ) by lower semicontinuity of each marginal entropy.

Fix ε∈(0,1). Partition [-√(Bn)-1,√(Bn)+1] into O_ε(log n) bounded cells, including a bounded central interval subdivided into mesh at most ε, and two geometric progressions in the tails with consecutive endpoints ratio 1+ε. Endpoint conventions assign every endpoint to an adjacent cell; truncate the final cells at the cutoff and include two unbounded exterior cells. By construction the diameter of any bounded cell containing x is at most ε(1+|x|) (an immaterial universal multiple of ε would also suffice). Let A_n denote this alphabet and R_n its P-probability law, ignoring zero-mass cells.

For any fixed s≤k the probability that an s-column tuple has a cell-valued joint type T with D(T||R_n^s)>sγ+δ is at most exp[-n(sγ+δ)] for each particular T by the multinomial upper bound. There are at most (n+1)^{|A_n|^s}=exp(o(n)) possible types, since k and ε are fixed. Union over at most p_n^s tuples and all s≤k gives an exponentially summable bound for any fixed δ>0. Taking countably many δ↓0 and ε↓0 shows on a common full-measure event, for each fixed ε, the maximum excess over all subsets S and tuples of D((T_I)_S||R_n^{|S|})−|S|γ is bounded above by a deterministic-or-random number δ_n≥0 tending to zero. Every occupied cell is bounded on this event for large n, by the uniform empirical moment bound.

For a successful observed k-tuple I, lift its cell type T_I to a genuine probability Q_I^n on R^k by sampling the joint cell vector with law T_I and independently, conditional on that vector, sampling each coordinate according to P conditioned on its cell. The conditional P-product is exactly the reference conditional law, so disintegration (or the constant on each cell product Radon–Nikodym derivative) gives, for every S,

    D((Q_I^n)_S||P^{|S|})=D((T_I)_S||R_n^{|S|}).

Couple the lift to a uniformly chosen original row vector of I via its cell vector. If x is this original row and y the lifted row, |y_i−x_i|≤ε(1+|x_i|), almost surely. Therefore the expected coordinate square differences, in the sense E|y_i²−x_i²|, are O(ε)(1+B), uniformly in all tuples, by the factorization of a difference of squares. Likewise E|y_i y_j−x_i x_j|≤O(ε)(1+B) by Cauchy–Schwarz, and the same bound holds for either signed square since the positive and negative part maps are 1-Lipschitz. The bounded-Lipschitz weak metric distance is ≤E min(2,|x−y|)≤O_k(ε)√(1+B). Hence the lift approximates every state to O_k(ε)(1+B), in a fixed product metric using bounded-Lipschitz weak distance.

Finally mix Q_I^n with P^k using mixture weight η_n=δ_n/(γ+δ_n), or zero if δ_n=0, to enforce all exact budgets by convexity: (1−η_n)(sγ+δ_n)≤sγ. All lifted second moments are uniformly bounded by the coupling, P has finite second moments, and η_n→0. This correction changes the state by o(1) uniformly in I. Thus the supremum distance from the empirical state ensemble to G_k(γ) is at most O_k(ε)(1+B)+o(1). Sending ε↓0 through the chosen countable values completes the upper Hausdorff direction. This elementary growing-alphabet argument avoids any use of regular pointwise tail rates or joint escaped-energy asymptotic formulas.

Proof of lower bound. Fix any Q∈F_k(γ) with finite moments. Mix Q with P^k with positive mixture weight tending to zero to obtain strict constraints, then condition on a common compact coordinate box growing to R^k. The latter changes the state by o(1) by dominated convergence; all marginal entropies converge as well, as follows. If Q_R=Q conditioned on the full box, its marginal density relative to Q_S is h_R(x_S)=Q(box|x_S)/Q(box)≤1/Q(box)→1, and h_R→1 Q_S-a.e. by conditional monotone convergence. The term ∫h_R log h_R dQ_S→0 by bounded dominated convergence. The term ∫h_R log(dQ_S/dP^s) dQ_S→D(Q_S||P^s) by dominated convergence, since the negative part of the log density is Q_S-integrable (x log x≥−1/e) and the positive part has finite integral. Thus for large box all inequalities remain strict. Now a fixed fine finite partition has all occupied cells bounded and its entropy types approach the projected constraints by type rounding, as in Section 2.1. The overlap second moment supplies exponentially summable failure probabilities. The successful empirical state approaches A(Q) arbitrarily closely, using uniform bounded-cell moment errors. A countable dense collection in the state graph and an exhaustion by accuracies yields eventual attainment near every such state almost surely, and compact G_k(γ) upgrades it to uniform lower Hausdorff approximation by finite nets. The same lower approximation at any fixed Q requires no positive exponential-square moment, just its finite second moments and strict approximations above.

To transfer the augmented-state conclusion to correlations, note that mean convergence on G_k(γ), and in the empirical ensembles with uniformly bounded second moments, follows from weak convergence and Cauchy–Schwarz tail bounds (first absolute moment tail ≤B/R). Every closure state A=(Q,C,V^+,V^-) has C−E_Q xx^T positive semidefinite by lower semicontinuity of ∫(w·x)² for every w. Thus full covariance C−m_Qm_Q^T dominates covariance of Q. If γ<γ_c, no feasible marginal Q_i is a point mass: its entropy relative to P would be −log P({x})≥−log sup atom mass≥γ_c>γ (if no atoms the entropy is infinite). Consequently all full variances are positive, uniformly bounded below by compactness. The correlation functional is continuous on this compact positive-variance region. Its maximum there equals the supremum over the dense genuine state graph, proving (A1) below threshold. The same affine-line argument in Section 4.2, using C−E_Q xx^T≥0 instead of a particular escaped cone, shows that this compact maximum cannot reach one when γ<γ_c. For γ≥γ_c, Section 4.3 constructs genuine feasible positive-variance laws with correlations arbitrarily close to one, including at the critical value and for a single atom. The lower approximation realizes them; the universal bound L_n≤1 handles the upper and proves (A1). If P has no exponential-square moment, Section 5 already explicitly gives genuine compactly supported feasible laws approaching correlation one, alongside their empirical realization for all sufficiently large n. This proves both sides of (A1) without moment bounds on the full ensemble in that case.

For the small-γ law under an arbitrary positive exponential-square moment, center and normalize P to variance one. On genuine Q states the same entropy MGF estimate in Section 4.4 applies with zero escape and D(Q||P²)≤2γ, yielding uniformly means O(√γ), raw marginal second moments 1+O(√γ), and off-diagonal raw moment ≤2√γ+o(√γ) in absolute value. The same feasible symmetric tilt exp(t XY) gives the matching lower bound, exactly as there. This proves the full asserted scope.

Theorem 1A and the regular-tail theorem are consistent: since both give the almost-sure Hausdorff limit under regular positive rates, G_k(γ) equals the explicit marked escaped-moment feasible set of Section 3 in that case. In addition to the more implicit finite-variance formula (A1), the explicit escape cone remains informative when a distribution has a genuine quadratic log-tail asymptotic. No explicit cone representation is asserted for irregular positive-exponential-square laws.

## 3. Positive log-quadratic rates: exact escaped-matrix extension

Assume now the two one-sided tail limits exist in (0,∞]:

    c_+ = lim_{u→∞} -log P(X>u)/u²,
    c_- = lim_{u→∞} -log P(X<−u)/u²,                        (3)

with -log 0=∞. Such laws have at least one positive exponential-square moment. In particular bounded laws have both rates infinite. A rate equal to infinity permits an unbounded but log-superquadratic tail, or a bounded corresponding side. The rates may be unequal. Write x_i^+=max(x_i,0), x_i^-=max(−x_i,0).

For each tuple I retain not only L_I but the actual raw second-moment matrix and the signed diagonal contributions

    C_I=(1/n)sum_r Y_r Y_r^T,
    V_I^±=(1/n)sum_r ( (Y_{r,i}^±)^2 )_{i=1}^k,

where Y_r is its k-dimensional row. Of course C_I has diagonal V_I^++V_I^−. Define the closed finite-dimensional cone

    K_k = cone{ g(r)=(rr^T, ((r_i^+)²)_i, ((r_i^−)²)_i):
                      r∈R^k }.

Here cone means all finite sums, and the displayed generator is homogeneous quadratically for nonnegative scalar rescaling. It is closed: nonzero generators can be normalized to trace(rr^T)=1, giving a compact base (continuous image of the unit sphere); its convex hull is compact in finite dimension, has trace one, and the cone consists of its positive multiples plus zero. Because all entries are bounded by trace in absolute value, a sequence whose trace goes to zero converges to zero. Finite-dimensional Carathéodory implies every element is a finite sum of the displayed generators (with coefficients absorbed into r). In particular its matrix component is PSD and its signed diagonal entries nonnegative. This cone records the compatibility of escaped cross products and one-sided marginal energies, necessary when tails have different rates.

For a proposed weak law Q on R^k with finite second moment and proposed limits (C,V^+,V^−), put

    M=C−∫ x x^T Q(dx),
    E_i^±=V_i^±−∫(x_i^±)^2 Q(dx).

We call (M,E^+,E^−) the escaped second-moment mark. A state is feasible if

    (M,E^+,E^−)∈K_k,

    D(Q_S||P^{|S|}) + sum_{i∈S}(c_+ E_i^+ + c_- E_i^−)
                         ≤ |S|γ   for all nonempty S⊂[k].     (4)

Use ∞·0=0 and ∞ times positive value =∞. In particular escape of a sign with infinite rate is forbidden. The actual marks C,V have finite coordinates. The feasibility set G_k(γ) consists of states (Q,C,V^+,V^−) with these properties. It is compact in the product topology of weak convergence of Q and usual finite-dimensional convergence of C,V, as shown below.

**Theorem 2 (augmented joint empirical characterization).** Almost surely the random finite set of states (L_I,C_I,V_I^+,V_I^−) of all distinct ordered k-column tuples converges in product-metric Hausdorff distance to G_k(γ). If both rates c_±=∞, there is no escaped mark, and equivalently Theorem 1's weak limit set also describes the limit in Wasserstein distance of order 2. When the two finite rates coincide, (4) reduces for the moment-matrix component alone to D(Q_S||P^|S|)+c tr(M_S)≤|S|γ with arbitrary PSD M (the extra signed marks are unnecessary in that symmetric-rate case).

### 3.1. Uniform moment tightness and deterministic cone restriction

For a sufficiently small t>0, E_P exp(t X²)<∞ by (3) and tail integration. A Chernoff bound gives

    P(max_{1≤j≤p_n} n^{−1}sum_r X_{r,j}² > B)
      ≤ p_n exp[-n(tB−log E exp(t X²))].

For large enough fixed B, this is summable. Almost surely all large n have every column's raw second mean at most B. Hence all joint laws of k tuples are uniformly tight (second moment bound kB), matrices C bounded by Cauchy–Schwarz, signed contributions bounded by B, and all state sequences are relatively compact in the product topology. Along any convergent subsequence (Q,C,V), Fatou/positive truncation gives finite second moments of Q.

We check the escaped mark cone condition even without tail regularity. Let χ_R be a continuous cutoff on R^k taking values in [0,1], equal to 1 on the ball of radius R and zero outside radius 2R. For every empirical state, the residual triple

    ( C_I−∫χ_R x x^T dL_I,
      V_I^+−∫χ_R ((x_i^+)²)_i dL_I,
      V_I^−−∫χ_R ((x_i^−)²)_i dL_I )

belongs to K_k, because it is an empirical average of (1−χ_R(x))g(x) with nonnegative coefficients. Let n→∞ along the converging subsequence, use bounded continuous integrands in the truncated moments and closedness of the cone. Next let R→∞, using the finite second moment of Q. The resulting escaped triple belongs to the cone. In particular the raw moment admits the decomposition C=∫xx^T dQ+M with M≥0. This argument also proves closure of the cone condition under convergence of proposed feasible states when their total moments are bounded: after subtracting χ_R truncated moments, add the already valid escaped cone mark to the nonnegative cone integral of the untruncated tail under Q, then take two limits.

### 3.2. Entropy plus one-sided escaped energy cost: upper bound

For a subset S of size s, let f be any bounded continuous real function on R^s. Choose real t_+<c_+, t_-<c_-; it suffices to consider nonnegative values including zero. The law tilted from P^s by exp[sum_{i∈S}(t_+(x_i^+)²+t_-(x_i^−)²)] has finite normalizer Z_t by (3). For any one empirical s-tuple,

    E exp[n(∫ f dL + sum_{i∈S}(t_+ V_i^+ + t_- V_i^−))]
      = (∫ exp[f(x)+sum_{i∈S}(t_+(x_i^+)²+t_-(x_i^−)²)] P^s(dx))^n.

Define the corresponding continuous test of a state:

    Φ_{f,t}(Q,C,V)
      = ∫ f dQ + sum_i(t_+ V_i^+ + t_- V_i^−)
           − log ∫ exp[f(x)+sum_i(t_+(x_i^+)²+t_-(x_i^−)²)] P^s(dx).

By Markov and union over ≤p_n^s tuples, the probability some has Φ_{f,t}≥sγ+δ for fixed δ>0 is summable. Thus almost surely every subsequential limit obeys Φ≤sγ simultaneously for all these tests. To make the simultaneous quantifier rigorous without an uncountable intersection, the sets {Φ>sγ+δ} are open in the metrizable, second-countable state space for each f,t, rational δ>0. Their union admits a countable subcover from these sets by the Lindelöf property. Apply Borel–Cantelli to those countably many tests; a limit point in any such open violation region would eventually have empirical states there, impossible. Repeat for finitely many subsets S. This handles all tests and all marginal states.

By the variational formula for relative entropy with respect to the tilted probability law, for a state with finite second moments one has

    sup_f Φ_{f,t}
      = D(Q||P^s) + sum_i(t_+ E_i^+ + t_- E_i^−).

Indeed the difference of log-densities of P^s and its tilt is the specified quadratic tilt minus log Z_t, so the identity follows by entropy change of reference (the quadratic expectation is finite). If D(Q||P^s)=∞ already t=0 suffices. This is the same scalar entropy-tilt mechanism as the Kim–Ramanan prior mentioned above. On the escaped cone we have E_i^±≥0, so taking t_± upward to c_± independently gives precisely

    sup_{f,t} Φ_{f,t}
       = D(Q||P^s)+sum_i(c_+E_i^+ + c_-E_i^−).

If a c is infinite and its total associated E positive, the supremum is infinite as required. The test bounds for all subsets are therefore exactly (4) for subsequential limits. This proves upper feasibility without assuming uniform integrability of second moments, which may fail in the finite quadratic-rate regime.

For a proposed state satisfying (4), taking f=0,t_+=t_-=t>0 below both rates in the singleton constraints yields t(V_i^++V_i^−)≤γ+log E exp(tX²). Thus the feasible set has uniformly bounded total moments and Q tight, just as the observed states. The cone condition is closed on that bounded domain by Section 3.1's truncated-cone argument. The inequalities (4) are there equivalent to the suprema of the continuous tests just given (applied to continuous projections), hence are closed. This proves compactness. It also ensures that subsequential upper feasibility implies uniform upper Hausdorff proximity of the observed sets to G_k(γ).

### 3.3. Strict feasible states and finite exceptional rows: lower bound

Fix any feasible state. It suffices to approximate it by strictly feasible states: replace Q by Q^θ=(1−θ)Q+θP^k and the escaped mark triple by (1−θ)(M,E^+,E^−) for any 0<θ<1, defining the new total C,V by adding their finite bulk moments. Convexity of entropy makes the left side of each (4) at most (1−θ)|S|γ, strictly smaller because γ>0. The scaled escaped mark still belongs to the cone (and no infinite-rate sign becomes positive), and the new states converge to the old state in all coordinates as θ↓0. We now work with a strict feasible state.

Next truncate Q to Q_R=Q conditioned on all coordinates in [−R,R]. For large R this law has compact support, its first and second/sign moments converge to those of Q by integrability, and all marginal relative entropies converge. To verify the last fact, Q_{R,S} has RN density f_R with respect to Q_S given by the conditional probability of the increasing full-coordinate box event given X_S, divided by Q(box). Thus f_R→1 Q_S-a.e., and for large R it is uniformly bounded, say by 2. The identity

    D(Q_{R,S}||P^s)
     = ∫ f_R log(dQ_S/dP^s) dQ_S + ∫ f_R log f_R dQ_S

holds, and the first logarithm is Q_S-integrable (its positive part finite by finite entropy, its negative part universally integrable), while the second integrand bounded and converges to zero. Dominated convergence proves the entropy convergence. Consequently preserve all strict margins by choosing R sufficiently large. For any desired state accuracy, we may henceforth replace Q by such a compactly supported law and approximate its bulk moments using sufficiently fine finite partitions (with a complement cell of Q probability zero).

Choose a finite cone decomposition for the target escaped triple,

    (M,E^+,E^−)=sum_{l=1}^b g(r_l),

with r_l∈R^k. For each coordinate i assign exactly b reserved input rows, requiring its entry in row l to be close to sqrt(n) r_{li}; the remaining m=n−b rows will realize the desired compactly supported bulk type. When r_{li}=0, require the reserved entry to lie in any fixed bounded set of positive P-probability; its scaled value tends to zero and its cost rate is zero. When r_{li}>0 (resp. <0), the corresponding one-sided rate c_+ (resp. c_−) is finite, by the feasibility cost conventions; if it had been infinite the escaped signed mark would have forced all such nonzero coordinates absent. Require the entry in a fixed small relative window about sqrt(n) r_{li}. By (3), for every a>0 and Δ>0 with finite rate c on the relevant side, the probability P(X∈(a sqrt(n),(a+Δ)sqrt(n)]) on the positive side satisfies

    lim_{n→∞} -(1/n) log P(window) = c a².

This follows by subtracting the two strict tail probabilities, whose exponential rates differ since c>0 and a+Δ>a. Endpoint atoms cause no issue with this half-open convention. Use the reflected statement for negative side. In particular, for a small fixed relative window that contains r_{li} with lower absolute end just smaller than |r_{li}|, the asymptotic input cost of the restriction is at most c r_{li}² and its scaled coordinate can be as accurately localized to r_{li} as desired. (One may use one-sided windows starting at |r_{li}| if desired; either way the limiting cost is bounded by c r_{li}² plus an arbitrarily small error.) Therefore the product probability q_i of the reserved-row requirements in group i obeys

    limsup −n^{-1}log q_i ≤ c_+ E_i^+ + c_- E_i^−,

with the natural finite zero convention. The contribution of these fixed exceptional rows to the raw sample moments is within arbitrary prescribed error of the designated escaped triple, by continuity of g in the finitely many scaled coordinates; their empirical weak mass b/n tends to zero. This explicitly realizes escaped covariance, including possible nonzero correlations at the same exceptional row and one-sign-infinite restrictions.

Discretize the compact bulk Q into fine bounded cells of diameter at most ε and one or two complement cells, with projected law supported only on bounded cells. Use their P probabilities as alphabet law R; discard P-null cells. For T_m approximating its projected joint law in the m bulk rows, all relative entropies of subset types tend to the projected entropies, which are bounded above by the true bulk entropies by contraction. The exact finite-type covering argument of Section 2.1 with reserved events q_i now has exponent for any shared subset S at most

    D(Q_S||P^s)+sum_{i∈S}(c_+ E_i^+ + c_- E_i^−) < sγ.

Thus probability no tuple realizes all reserved windows and the prescribed bulk type is exponentially small. Every successful tuple has empirical laws weakly close to Q, bulk raw moments close to the prescribed ones because all cells occupied by its type are bounded and uniformly small, and its escaped mark close to the designated one by the reserved-row construction. The factor m/n→1 does not alter the limit. All these errors can be made arbitrarily small by first choosing the strict mixture, then large R, fine partition and narrow relative windows, always with one strictly positive entropy slack in each subset inequality. Borel–Cantelli proves every such desired state neighborhood realized eventually almost surely. A finite net of the compact feasible set at each accuracy and a countable sequence of accuracies prove uniform lower Hausdorff proximity. This completes Theorem 2.

When c_+=c_-=∞, each E_i^±=0, hence M=0 from the cone trace identity. In that case the state limit is entirely determined by Q and its second moments. Weak convergence plus convergence of the second-moment trace is equivalent to Wasserstein-2 convergence for probability laws on Euclidean space with finite second moment. The compactness and subsequence characterization of Theorem 2 therefore also yield Hausdorff convergence for Wasserstein-2 when both rates are infinite. For equal finite rates, the sum of one-sided escapes is M's diagonal by the cone construction; every PSD M has a decomposition into rank-one vectors and therefore some compatible signed marks, so the projection to (Q,C) gives the simplified formula stated after Theorem 2.

## 4. Exact first-order coherence

Assume P nondegenerate with finite variance. The correlation of two nonconstant empirical columns is Pearson correlation (centered by their own empirical means), exactly Shao–Zhou's equation (1.1). Define L_n to be the maximum absolute correlation over nonconstant pairs, excluding constant columns (if fewer than two eligible columns, assign L_n=0 for definiteness). For nonatomic P this is just the source's unmodified definition; the convention matters only when P has atoms and p is exponentially large. Under the positive-rate hypotheses of Section 3, define

    V(Q,C)= C−m_Q m_Q^T,       m_Q=∫x Q(dx),

for k=2 states in G_2(γ). Since C consists of the bulk second moment plus PSD escape, V is PSD. If its two diagonal variances are positive, put

    R(Q,C)= |V_12|/sqrt(V_11 V_22),   in [0,1].

Define

    ell_P(γ) = sup { R(Q,C) : (Q,C,V^+,V^−)∈G_2(γ),
                                   V_11,V_22 of covariance positive }.   (5)

Here the notation V_ii in the variance condition refers to V(Q,C), not to the signed mark vectors V^±. The product state Q=P² with no escape is feasible and has strictly positive variances, so the sup is over a nonempty set.

**Theorem 3 (coherence limit and saturation).** For the positive one-sided log-quadratic rates in (3), L_n→ell_P(γ) almost surely. The variational formula (5), with all subset constraints (4), gives its exact value. In the special case c_+=c_-=∞ it becomes

    sup |Corr_Q(X,Y)| subject to
      D(Q_1||P)≤γ, D(Q_2||P)≤γ, D(Q||P²)≤2γ,

over positive marginal variances. Furthermore write

    Z_col= sum over atoms x of P({x})²,     γ_c=−(1/2)log Z_col,

with γ_c=∞ if P is nonatomic. Then

    ell_P(γ)=1   if and only if   γ≥γ_c.                       (6)

For every positive finite γ<γ_c the supremum is attained and is strictly below 1. In particular the limit depends on the entry distribution: for uniform Rademacher law it reaches one by γ=log(2)/2, while the known Gaussian coherence limit is below one at every finite γ. All statements for atomic laws respect the nonconstant-column convention.

### 4.1. Continuity of means and the nondegenerate region

On any product-convergent state sequence with uniformly bounded total second moment, weak convergence implies convergence of first moments: for each coordinate, the absolute first-moment tail outside radius R is at most its second moment divided by R (or by Cauchy–Schwarz with Markov); use bounded continuous truncations for the inside. Thus covariance computed from the actual C is continuous along these sequences. Fix a feasible state with positive variances. Theorem 2's Hausdorff lower approximation supplies sample states converging to it, whose covariance converges, so their empirical correlations eventually exist and converge to R. By a countable maximizing sequence of feasible states, liminf L_n≥ell_P(γ) almost surely.

Let p_max=sup_x P({x}) with zero if nonatomic. The supremum is a maximum when positive, because there are at most countably many atoms and finitely many above any positive bound. Since Z_col≥p_max², γ_c≤−log p_max (including the nonatomic convention). For γ<γ_c no feasible marginal Q_i can be a point mass: such a law has relative entropy −log P({x})≥−log p_max>γ or infinity. Hence every feasible state's two bulk variances are positive, and the full variances after adding PSD escape are likewise positive. On the compact feasible state set the full covariance is continuous as just proved, so its diagonal variances are uniformly bounded away from zero. By Theorem 2 upper proximity, every sample pair state is asymptotically close to that compact set; if a subsequence of pairs with correlations exceeding ell_P(γ) by a fixed positive amount existed, its converging subsequence would have feasible limit with nonzero variances and identical limiting correlations by continuity, contradiction. This proves limsup L_n≤ell_P(γ) for γ<γ_c and also attainment of the variational sup. For γ≥γ_c we will prove ell_P(γ)=1 below, and then the liminf and universal upper bound L_n≤1 finish the theorem.

### 4.2. Necessity of atomic collision threshold

For γ<γ_c suppose some feasible state attained R=1. Then its covariance V has rank one, with a nonzero linear form on R² of the form Y−aX for some a≠0 having variance zero; both marginal variances are positive. The covariance is the sum of bulk covariance of Q and the PSD escaped matrix M. For the zero-variance linear form, both terms must individually vanish, so Q is supported on an affine graph Y=aX+b. (The two marginal bulk variances are nonzero in this region, as above.) The P²-measure of this graph satisfies

    P²(graph) = ∫ P({a x+b}) P(dx)
              = sum_{x atom of P, a x+b atom of P} p_x p_(ax+b)
              ≤ sum_x p_x² = Z_col.

The equality expression uses injectivity of the affine map and countability of the atoms; the inequality follows by Cauchy–Schwarz on these atom matchings. In the nonatomic case the measure is zero. Relative entropy of any law supported on a measurable event of reference mass z is at least −log z (normalize the reference on the event or use the two-point entropy projection), so D(Q||P²)≥−log Z_col=2γ_c>2γ. This contradicts (4) even without the nonnegative escape penalty. Thus in the compact positive-variance region ell_P(γ)<1.

### 4.3. Sufficiency at and above threshold, including one atom

If P has at least two atoms, let Q be the diagonal law putting mass p_x²/Z_col at (x,x) on all atoms. It has finite second moment since P has finite second moment and p_x²≤p_x. It has positive variance. Its relative entropy with respect to P² is exactly −log Z_col because it is that probability measure conditioned on the diagonal atomic event. Its two equal marginal entropies satisfy 2D(Q_i||P)≤D(Q||P²): this is the entropy chain rule D(Q||P²)=D(Q||Q_1⊗Q_2)+D(Q_1||P)+D(Q_2||P), with first term nonnegative and finite-total condition. Hence Q with zero escape is feasible for γ≥γ_c, and R=1. Realization near a boundary entropy constraint is already justified by mixing toward P² in Theorem 2. We do not assert exact equality L_n=1 eventually at every critical sequence p_n.

If P has exactly one atom at a with mass p∈(0,1), then γ_c=−log p>0. The pure diagonal law collapses variance; instead choose an interval B away from a, of positive P-probability h, around any fixed b≠a in the support of its nonatomic part, with diameter as small compared with |b−a| as desired. Let P_B be P conditioned on B. Define

    Q_ε = (1−ε) δ_(a,a) + ε (P_B⊗P_B),      0<ε<1.

This law has equal, positive-variance marginals. Because the two mixture components' supports are disjoint, direct entropy calculation gives

    D((Q_ε)_1||P)
        =(1−ε)log[(1−ε)/p]+ε log[ε/h],
    D(Q_ε||P²)
        =(1−ε)log[(1−ε)/p²]+ε log[ε/h²].

As ε↓0 the first equals γ_c+ε log ε+O(ε) and the second 2γ_c+ε log ε+O(ε), both strictly below the critical respective budgets for small ε. For fixed B, the covariance of the two coordinates is the variance of their conditional mean by mixture state, namely ε(1−ε)(m_B−a)². The common marginal variance is this plus ε σ_B², where m_B and σ_B² are the mean and variance under P_B. Hence their correlation is

    (1−ε)(m_B−a)² / [(1−ε)(m_B−a)² + σ_B²].

Choosing B narrow around b and then ε small gives correlation arbitrarily close to one, with both constraints strict, using zero escape. Thus ell_P(γ_c)=1 also in this single-atom case. Any γ≥γ_c contains these feasible states. This completes (6).

### 4.4. Gaussian check and small exponential-rate behavior

For standard Gaussian P, c_+=c_−=1/2. Our variational constant recovers the known Gaussian formula, not a new Gaussian theorem. For any feasible state, Q has finite entropy relative to P², hence a Lebesgue density, finite covariance V_Q and finite differential entropy. The covariance of the complete state is V=V_Q+M. Using the Gaussian maximal-entropy inequality and monotonicity of determinant on positive definite matrices,

    D(Q||P²)+(1/2)tr M
      ≥ (1/2)( |m_Q|²+tr V−2−log det V )
      ≥ −(1/2)log(1−R²).

The first inequality is the usual entropy formula against the standard Gaussian, with second-moment escape adding to the energy and Cov_Q≤V, both positive definite since Q is ac. The second inequality writes det V=V_11 V_22(1−R²), and each v−1−log v≥0. Bound (4) gives R≤sqrt(1−exp(−4γ)). Equality in the feasible set is achieved by Q a centered bivariate normal with marginal variances one and correlation sqrt(1−e^{-4γ}), no escape and zero marginal costs. This yields precisely Cai–Jiang's prior limit.

For any law under (3) with positive rates, the small-γ limit of the variational constant is

    ell_P(γ) ∼ 2 sqrt(γ) as γ↓0.                             (7)

To see it, center and rescale P to mean zero and variance one (correlations unchanged, and rates still positive). Its exponential-square moment at some t>0 implies existence of finite moment-generating functions near zero for X,Y,X²,Y² and XY under P², since |XY|≤(X²+Y²)/2. The entropy test on any such observable f with finite two-sided exponential moment gives |E_Q f−E_{P²} f|=O(sqrt(D(Q||P²))) for small entropy, by the expansion of log E exp(t(f−Ef)) at t=0. Thus uniformly for feasible q, its means are O(sqrtγ), marginal second moments 1+O(sqrtγ), and product moment at most 2sqrtγ+o(sqrtγ) in absolute value from log E exp(t XY)=t²/2+o(t²). Indeed choose t=±2sqrtγ in the entropy bound D≤2γ. Escaped M has trace O(γ) by the positive minimum finite tail rate (or zero if both rates ∞), so its cross entry is O(γ). Centering reduces product moment by at most O(γ), and both full variances tend uniformly to one. This proves limsup ell_P(γ)/(2sqrtγ)≤1. For the reverse inequality use Q_t proportional to exp(t XY)P² with t small positive, no escape. Its joint entropy is t²/2+o(t²), and its marginals are equal by symmetry with marginal entropy at most half joint entropy. The tilt has product moment t+o(t), means tending to zero with first derivative zero (since E_P X=0), variances tending to one; hence correlation t+o(t). Choosing t=(2−δ)sqrtγ for any fixed 0<δ<2 gives strict feasibility for small γ. Taking δ↓0 proves (7). This is a first-order matching to the known subexponential coherence scale, not a theorem about interchange of a varying γ_n↓0 with the n→∞ limit.

## 5. Every finite-variance law without a positive exponential-square moment

**Theorem 4.** Assume only 0<Var_P X<∞ and E exp(t X²)=∞ for every t>0. For any γ>0 and p_n as above, L_n→1 almost surely, with the nonconstant-column convention. No tail smoothness or regular variation is required. This includes any law whose tail has a subquadratic logarithmic rate along a subsequence, and in particular any law with one one-sided log-quadratic limit zero. The theorem remains valid for very sparse atom tails.

Fix any η>0. There are arbitrarily far one-sign bounded bands B with absolute endpoints a and (1+η)a, tending to infinity, such that log(1/P(B))/a² can be arbitrarily small. Indeed partition the two tails into multiplicative geometric bins with ratios 1+η, disjoint half-open endpoints. If all sufficiently far bins on both sides had P(B)≤exp(−c a²) for some c>0, then for t<c/(1+η)² the weighted sum over bins would give E exp(tX²)<∞, contrary to hypothesis. Taking c→0 selects bands with P(B)>0 and log(1/P(B))/a²→0; we may choose a subsequence with a→∞. Their masses tend to zero.

Fix γ>0 and a compact interval K with P(K) sufficiently close to one that P_0=P conditioned on K has entropy d_0=−log P(K)<γ/4 and is nondegenerate. Choose these far bands B disjoint from K. Let d_B=−log P(B)→∞ and P_B=P conditioned on B. Define the compactly supported joint law

    Q=(1−ε)(P_0⊗P_0)+ε(P_B⊗P_B),
    ε=γ/(4d_B)   for all sufficiently large bands B.

By convexity of entropy, D(Q||P²)≤2(1−ε)d_0+2ε d_B<γ<2γ (strict), and each marginal entropy is less than γ/2. Their equal means and variances give correlation

    Corr_Q = A/[A+(1−ε)σ_0²+ε σ_B²],
    A=ε(1−ε)(m_B−m_0)²,

where m,σ refer to P_0 and P_B. Here ε a²→∞ by band choice, |m_B−m_0|≥a−|m_0|, and σ_B²≤η² a²/4 (bounded-interval variance bound). Hence along sufficiently far bands Corr_Q has limit inferior at least 1/(1+η²/4). Let η↓0 to obtain compactly supported positive-variance strictly feasible laws with correlation arbitrarily close to one.

For each fixed such compact joint law, the type argument of Section 2.1 realizes it with arbitrary moment accuracy: choose a fine finite partition on its compact support and complement cells assigned zero mass in its projected target type, so a successful pair of columns has all entries in bounded occupied cells. Then its empirical mean and raw moments are close to those under Q by uniform small-cell error. No upper moment tail condition on the full P is used. The strict projected constraints hold by entropy contraction and all-type realization has exponentially small failure probability. For a countable sequence of target correlations tending to one, Borel–Cantelli gives almost surely liminf L_n≥1, and the universal upper bound proves the result. This argument avoids relying on outliers at n-dependent tail locations: a fixed remote compact band is chosen separately for each target accuracy and realized by the exponential ensemble for all sufficiently large n. Hence arbitrarily irregular subquadratic-tail sparsity does not invalidate the result.

## 6. Verification and prior limitations

The principal source Remark 2.1 and exact DOI were checked directly. The paper's original subexponential-dimension theorem, and Cai–Jiang's spherical/Gaussian exponential limit, are prior. The all-subset second moment is the multivariate covering-lemma mechanism of Noorzad–Effros–Langberg arXiv:1508.03349v2 Theorem 1 and Sections 3–5; we explicitly distinguish the present same-reference empirical-set and escaped-matrix application instead of claiming a new general typicality principle. The scalar escaped-moment test is prior Kim–Ramanan arXiv:1509.05442 Proposition 3.10 proof; its joint rate calculation is exactly entropy plus the tail coefficient times missing p-th moment. The new proposed scope is complete empirical realizability with compatible one-sided matrix escapes and simultaneous subset budgets, and its exact sample coherence formula, atomic saturation threshold, arbitrary no-positive-exponential-square saturation theorem, and the complete distribution-dependent first-order law without tail regularity from Section 2A. No empirical application, second-order fluctuation law or dependent-column result is claimed.

Internal exact GitHub query for arXiv1402.6173 returned zero. Conventional indexed prior searches for exponential-dimensional non-Gaussian coherence, empirical-type subset entropy, quadratic-tail moment escapes and saturation found original Shao–Zhou/Cai–Jiang, the multivariate covering lemma, scalar joint entropy/moment large deviations and adjacent high-dimensional projection results, not the complete variational and threshold theorem asserted here. Direct WRS exact source and initial joint-empirical-type search returned zero; a general coherence query yielded only unrelated Wigner entropy. Supplemental direct WRS queries on quadratic-tail escaped-covariance coherence, maximum sample correlation collision atoms, and random-codebook empirical covariance escaped moments all returned zero in the 12,447-work catalogue, as independently checked by the priority lane. Supplemental direct WRS searches for irregular-tail escaped moments and exponential-dimensional coherence were also provisionally clear. Indexed Hexagon/EvidencePress checks are not exhaustive direct catalog reviews. The two independent internal audits passed; no external expert validation, formal verification or guaranteed priority.
