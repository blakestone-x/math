# Sharp complete-feedback guessing asymptotics for fixed and nearly tied biased riffle packets, and global complexity of the known Eulerian score recurrence

**Distinct extension, December 25, 2026. Two independent internal mathematical audits passed, including the director’s independent reconstruction. Priority remains provisional; neither external peer review nor Lean formalization is claimed.**

Original exact mathematical source SHA256 dcee6e0332c0569254874d0e6f16488cf3d2aae6d0b3eb67561137e14be994a1 (17,526 bytes); this audited edition changes status and bibliographic scope only. Only the no-stakes mathematical prediction problem is considered.

## Prior credit and precise new scope

Krityakierne and Thanatipanonda, *The card guessing game: A generating function approach*, J. Symbolic Computation 115 (2023), 1–17, DOI 10.1016/j.jsc.2022.07.001, [arXiv:2107.11142v2](https://arxiv.org/pdf/2107.11142v2), Section 3 p.18, asked for optimal complete-feedback guessing after two or more forward GSR riffle shuffles and a score generating recurrence. **Zixuan He, *An exact interval policy for repeated riffles with complete feedback*, 10 December 2026, [WRS-P006013-v1](https://worldresearchstate.com/research/papers/WRS-P006013/v/1/), historical DOI 10.5281/zenodo.25035467, already answered both.** His Theorems 1–3 establish the Eulerian interval likelihood, strict head dominance, polynomial-cost next decision, and exact full score probability generating function for a stated tie convention. We independently rederived those results but they are priority-overlapping and we make no novelty claim for them. Our original independent reconstruction (SHA 8ec92b05fdb52f68844c0bc07a528430aeae46e136a4682f66f1370a7c938405) is not a novel solution. The new proof below concerns the asymptotic mean beyond that prior exact policy and, separately, the total computation complexity of its known score recurrence.

The full WRS extracted primary paper pp.1–6 was examined directly; p.5 explicitly limits its polynomial cost claim to one decision, not enumeration of all recurrence states. No oracle comparison, Gaussian maximum, coupon time, asymptotic score or partition count is stated. The present results do not reprove or supersede his main solution.

Other mandatory prior: Pengda Liu, *On card guessing game with one time riffle shuffle and complete feedback*, [arXiv:1908.07718](https://arxiv.org/abs/1908.07718), Discrete Applied Mathematics (2021), gives the fair single-riffle expectation n/2+√(2/π)√n+O(1). Markus Kuba, *Card guessing after an asymmetric riffle shuffle*, [arXiv:2601.16607v2](https://arxiv.org/abs/2601.16607), analyzes the single asymmetric case, equivalent to two unequal packet probabilities. The fixed equal-composition multiple-type setting and known-composition greedy rule are classical (Diaconis–Graham, *The analysis of sequential experiments with feedback to subjects*, 1981, and later work). These special cases/ingredients are credited, not new. The theorem here includes arbitrary fixed positive packet probabilities and ties, and a triangular-array near-tie crossover. No novelty claim is made for previously known two-color special cases.

## 1. Model and theorem

Fix an integer a≥2. For each n let p^{(n)}=(p_{1,n},...,p_{a,n}) be a probability vector with all coordinates positive. Sample n iid letters J_1,...,J_n of alphabet {1,...,a} with these probabilities. Set N_{j,n}=# letters j. Cut the initial sorted deck of n distinct cards into consecutive packets of sizes N_{1,n},...,N_{a,n}. Read the letter word in order; for each letter j draw the next card in that packet, preserving internal ascending order. The card guesser knows the vector p^{(n)}, not the realized sizes, and receives the actual card label after every prediction. Let V_n(p^{(n)}) be the maximum expected number of correct guesses. Write O_n(p^{(n)}) for the corresponding optimum with extra information of the initial realized packet sizes.

The uniform fixed p=(1/a,...,1/a) case is the classical forward a-shuffle, in particular the distribution after k ordinary riffle shuffles for a=2^k (Bayer–Diaconis 1992). For unequal packet probabilities this is the explicitly defined biased-packet model; no claim about a differently defined shuffle is needed.

**Theorem 1 (bounded information value).** If inf_{n,j}p_{j,n}≥c>0, then uniformly in n,

    0≤O_n(p^{(n)})−V_n(p^{(n)})≤C_{a,c},

and the exact oracle expectation is

    O_n(p^{(n)}) = Σ_{m=1}^n E max_{j≤a} R_{j,m,n}/m,           (1)

where R_{m,n}~Multinomial(m;p^{(n)}).

**Theorem 2 (fixed probabilities).** For fixed p positive, put p*=max_j p_j and r=#{j:p_j=p*}. For independent standard normals Z_1,...,Z_r,

    V_n(p)=n p*+2√(p*) E[max_{j≤r} Z_j] √n+O_p(log(n+1)).      (2)

If r=1 the remainder improves to O_p(1). For uniform p this is n/a+(2/√a) E max_{j≤a}Z_j √n+O_a(log(n+1)).

**Theorem 3 (near-critical ties).** Assume p^{(n)}→p^0 with every p_j^0>0, and

    √n (p_{j,n}−p_j^0) → δ_j

for real numbers δ_j (necessarily Σ_jδ_j=0). Put p*=max_j p_j^0 and I={j:p_j^0=p*}. Then

    [V_n(p^{(n)})−n p*]/√n
      → ∫_0^1 E max_{j∈I} [δ_j+√(p*/t) Z_j] dt,             (3)

where the Z_j are independent standard normals. The integral is finite. This is the crossover at probability gaps of size n^{-1/2}; it reduces to the coefficient in (2) when all δ_j=0. For a single dominant coordinate it is δ_j. The centering is n times the limiting largest probability, not n times the varying largest probability. If centered at n max_j p_{j,n}, subtract max_{j∈I}δ_j from the right side.

## 2. Proof of Theorem 1: the initial-information gap is bounded

Conditional on packet sizes, all letter words with those counts are equiprobable, because each has the same product ∏_j p_{j,n}^{N_{j,n}}. The oracle can identify the packet of each already exposed label. With m remaining cards and R_{j,m,n} remaining in packet j, that packet's first unrevealed card is known and has next-card probability R_{j,m,n}/m. Other labels of that packet have zero probability. Since every guess is followed by the same revelation regardless of correctness, guesses cannot affect future information or future deck order; pointwise conditional probability maximization maximizes total expected score. Hence choose a largest remaining packet. Unconditionally its remaining counts are the counts of the final m letters of the original word, giving (1). This is the standard known-composition rule applied after conditioning.

To compare with the unassisted observer, count determined inverse descents d in the observed prefix: adjacent card labels x,x+1 with their relative order already known and with x+1 seen before x. Any such descent must correspond to an actual packet cut between x and x+1 (within any one packet labels ascend). When d=a−1, there are a−1 distinct forced cuts, exhausting all available cuts of the a-packet model, including any coincident cuts associated with empty packets. Thus all packets must be nonempty and the packet boundaries and packet sizes are exactly inferred from the actual observed prefix. From that time an observer can match the oracle's predictions, including a deterministic tie convention.

Let τ be the time to first appearance of all a letters in an infinite independent extension of the same word distribution p^{(n)}. Uniformly in n with p_min≥c, P(τ>t)≤a(1−c)^t and Eτ≤a/c. Let B_n be the event that every realized N_{j,n}≥cn/2 and τ<cn/2. Chernoff bounds for binomial counts and the preceding tail bound give P(B_n^c)≤C exp(−c' n) with constants depending only on a,c. On B_n every packet is nonempty and none can have been exhausted by time τ. The first card of each packet j≥2 has appeared by τ, whereas the adjacent predecessor label, the last card of packet j−1, has not. Thus every one of the a−1 packet cuts is represented by a determined inverse descent at τ. An ordinary feasible strategy can guess arbitrarily until d=a−1, and thereafter match exactly a specified oracle tie policy. Coupled on the same word, its total score differs from the oracle score by at most τ on B_n and n otherwise. This gives

    0≤O_n−V_n≤Eτ+nP(B_n^c)≤C_{a,c}.

The first inequality holds because the oracle can ignore its additional information. The second uses an ordinary feasible strategy, whose expected score is no greater than V_n. The proof is about expectation and does not assert samplewise ordering of scores of arbitrary optimal policies. The d=a−1 inference is valid even for unequal packet probabilities; the positive word probabilities are never used to infer packet sizes until cuts force them.

## 3. Proof of Theorem 2: multinomial maxima

Write R_j=R_{j,m} for a multinomial vector with fixed p. Choose one j_0 attaining p*. If j has p_j<p*, Hoeffding's inequality for the difference R_j−R_{j_0}, a sum of independent terms in {-1,0,1} with negative mean −m(p*−p_j), bounds P(R_j≥R_{j_0}) by exp(−c_p m). Hence the contribution to E max_j R_j from nonmaximizing j beyond max over maximizers is at most a m exp(−c_p m). If there are no nonmaximizing coordinates the error is zero.

If r=1, E R_{j_0}=m p*, so oracle expectation (1) differs from n p* by at most Σ_{m≥1}a exp(−c_p m), finite. Theorem 1 gives O_p(1).

For r≥2 consider full centered multinomial vector (R−m p)/√m, normalized summands bounded with covariance diag(p)−pp^T. This covariance is positive definite on the subspace perpendicular to the all-ones vector: its quadratic form is the variance of a random coordinate drawn with probabilities p, vanishing only on constant vectors. A standard Gaussian representation is

    Y_j=√p_j Z_j − p_j Σ_{h=1}^a √p_h Z_h,

with independent standard normals. For tied maximizers, p_j=p*, so the second term is common to all such j and has expectation zero. Thus E max_{j∈I} Y_j=√p* E max_{j≤r}Z_j.

The coordinate maximum over I is 1-Lipschitz in Euclidean norm. Apply the iid fixed-dimensional Wasserstein-1 CLT bound of Martin Raič, *A multivariate central limit theorem for Lipschitz and smooth test functions*, [arXiv:1812.08268v2](https://arxiv.org/pdf/1812.08268), Section 3 Eq.(3.5), after using orthonormal coordinates on the covariance subspace and its fixed invertible square-root normalization. Bounded iid summands satisfy its third-moment hypothesis. Consequently the normalized expectation differs from the Gaussian one by O_p(m^{-1/2}), and

    E max_j R_{j,m}
      = m p* + √(m p*) E max_{j≤r}Z_j + O_p(1).

Here the previously discarded nonmaximizer term is exponentially bounded and absorbed in O_p(1). If one does not use the quantitative normal approximation theorem, the ordinary CLT plus bounded second moments yields the same √n coefficient with o(√n) instead of O(log(n+1)) remainder.

Divide by m, sum over m≤n in (1), and use Σm^{-1/2}=2√n+O(1), Σm^{-1}=O(log(n+1)). Theorem 1 transfers the result. For fair two packets E max(Z_1,Z_2)=1/√π, yielding the known √(2/π) coefficient of Liu. For a=2 unequal probabilities the unique-dominant conclusion is consistent with the prior biased single-riffle regime and is not claimed as a first result for that case.

## 4. Proof of Theorem 3: near-critical profile

For all sufficiently large n choose c>0 with min_j p_{j,n}≥c; finitely many exceptions do not affect limits. Theorem 1 bounds the information gap uniformly. If j∉I, then its probability is separated below those in I by a fixed positive amount for large n. The same Hoeffding argument excludes nonmaximizers from expected maxima at a total O(1) cost after summing (1), uniformly over n. Thus it remains to consider I.

Set δ_{j,n}=√n(p_{j,n}−p_j^0), bounded and tending to δ_j. For t=m/n define

    f_n(t)=E max_{j∈I}[δ_{j,n} + (R_{j,m,n}−m p_{j,n})/(√m √t)].

For j∈I, p_j^0=p*, so exactly

    [E max_{j∈I} R_{j,m,n}/m−p*]√n=f_n(m/n).

Consequently the centered scaled oracle mean is (1/n)Σ_{m=1}^n f_n(m/n)+o(1) from nonmaximizers. Fix t_0>0 and let m=m_n with m_n/n→t_0. A triangular-array CLT for bounded iid summands in each row (Lindeberg automatic after normalization by √m_n) gives

    (R_{m_n,n}−m_n p^{(n)})/√m_n ⇒ Y^0,

where Y^0 has covariance diag(p^0)−p^0(p^0)^T and representation of Section 3 with p^0. The second moments of these centered normalized vectors are uniformly bounded by their covariance trace ≤1; this proves uniform integrability of the coordinate maxima after scaling by 1/√t near t_0. Thus

    f_n(m_n/n) → f(t_0):=E max_{j∈I}(δ_j+Y^0_j/√t_0).

The Gaussian common summand in tied coordinates has mean zero, yielding the integrand in (3). This convergence is uniform for m/n∈[ε,1] for any fixed ε>0: otherwise choose a violating sequence, extract a subsequence m/n→t_0∈[ε,1], and apply the convergence just proved and continuity of f(t) on (0,1]. The continuity follows by dominated convergence for t bounded away from zero.

For small t the bound

    |f_n(t)| ≤ max_j |δ_{j,n}| + t^{-1/2} E ||(R−m p^{(n)})/√m||₂
             ≤ C+t^{-1/2}

holds uniformly, using second moments and Cauchy–Schwarz. The corresponding f has the same integrable bound. The average contribution of m≤ε n has absolute value at most C ε+(1/√n)Σ_{m≤ε n}m^{-1/2}≤C ε+2√ε, while the integral near zero is bounded analogously. Riemann convergence on [ε,1], then ε↓0, proves (3) for the oracle. The bounded information gap transfers it to the unknown-packet game. Changing centering uses max_j p_{j,n}=p*+max_{j∈I}δ_j/√n+o(1/√n), since nonmaximizers remain strictly separated. No distributional limit of the score itself, nor uniformity as a grows, is asserted.

## 5. Total complexity of He's known exact Eulerian recurrence

This separate addendum concerns equal packet probabilities only. For integer a≥2 and fixed n, use He's state (c,L) of already determined inverse descents c and multiset L of lengths of maximal consecutive intervals of unrevealed card values. His Theorem 1 establishes feasibility c<a, and Theorem 3 gives the exact integer score PGF recurrence with the shortest maximizing interval then least-head tie rule. We use those results as prior.

Every remaining interval except possibly the rightmost is immediately followed by a revealed label. Its last unrevealed label and that revealed successor are an adjacent pair whose inverse descent is already determined. They give distinct such descents, hence r−1≤c where r=|L|. On a feasible state, c<a, so r≤a. This gives O_a(n^a) possible length multisets with sum≤n, by comparison to ordered a-tuples of length values in {0,...,n}. The bound on feasible c is ≤a−1; thus for each fixed a there are polynomially many positive-mass states, not factorially many prefixes. His recurrence decreases remaining total by one and zero-mass states can be skipped, so it computes the entire exact score probability generating function in polynomial bit time for every fixed a. His polynomial next-decision arithmetic bound and explicit integer coefficient arithmetic imply polynomial work per state: sum over at most n next-card branches, each degree-≤n integer polynomial, with coefficients bounded by a^n (counts of shuffle words). No new PGF recurrence is claimed.

For arbitrary a use r unrestricted: for each remaining total m there are p(m) integer partitions of m and at most n choices for c. Therefore at most (n+1)Σ_{m≤n}p(m)=exp(O(√n)) positive-mass states. The elementary generating bound p(m)≤e^{tm}∏_{k≥1}(1−e^{-tk})^{-1}, t=1/√n, with logarithm of product bounded by Σ_{q≥1}1/[q(e^{tq}−1)]≤π²/(6t), proves this without invoking a full partition asymptotic. Hence He's known recurrence is computable in exp(O(√n)) poly(n,log a) bit time for arbitrary a, and polynomial in n when a is fixed. This is a complexity consequence absent from his explicit p.5 disclaimer, not a competing solution to the original optimal-policy and recurrence questions.

An independent BigInt checker based on our independently rediscovered and now fully credited occurrence-level equivalent formulation of He's recurrence passed 35,020 positive prefixes for n≤7 and a=2,3,4,8, exact full score distributions against direct permutation enumeration, and the source n=10,a=4 prefix (5) numbers. Checker SHA256 c8e98fa6d1782f7441bed06b873e43bfc8f8513507f22e87abdedcc1ad1bf44e. It is optional reproduction of the prior recurrence, not evidence of new novelty.

## 6. Priority scope

We found exact He prior via direct WRS search with fuller keywords; it supersedes the original strategy and PGF novelty and is prominently credited. Its entire pp.1–6 extracted manuscript was inspected; no oracle, multinomial maximum expectation, Gaussian coefficient, coupon-collector, partition count or fixed-a whole-PGF complexity result appears. Direct WRS supplemental full-text query for the precise additional asymptotic is requested; conventional exact multi-riffle complete-feedback Gaussian/expected-score searches located related work on one riffle, asymmetric one-riffle and fixed known equal-composition decks, but not the oracle comparison for arbitrary positive fixed probabilities and near-critical ties. The broader direct internal, LTS, Hexagon and EvidencePress checks for source title and ID were clear, but missed He in a different registry, so this is explicitly a provisional check of the **distinct** additional results, not a priority guarantee. No claim is made about the already solved original policy, one-riffle special cases, other feedback regimes, or real-world gambling. No external referee or Lean formalization is claimed.

**End of manuscript.**
