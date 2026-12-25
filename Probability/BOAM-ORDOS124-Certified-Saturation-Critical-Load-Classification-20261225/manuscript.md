# Certified saturation growth for FCFS multiserver jobs, exact rational evaluation and critical-load classification

Research manuscript, 25 December 2026. Two independent internal mathematical audits passed on the exact original proof (SHA-256 c599b457d891f74c50268adc40d74336f8def13b4a9d866a548ff3b2c5282243); this reviewed copy changes only the status sentence. The audit receipts accompany this manuscript. No external peer review or definitive priority claim. François Baccelli, Diletta Olliaro, Marco Ajmone Marsan and Andrea Marin, *The Multiserver-Job Stochastic Recurrence Equation for Cloud Computing Performance Evaluation*, [arXiv:2601.20653v1](https://arxiv.org/abs/2601.20653), establish the monotone-separable workload recursion (equations (2)–(3), Theorem 4.1) and the deterministic saturation growth constant (Theorem 5.1, equations (5)–(7)). On PDF p.11 (§5, before Remark 4 and Algorithm 2) they explicitly identify complexity of evaluating the saturation constant as open, and give a numerical consecutive-estimate procedure. [ORdős problem 124](https://ordos-problems.github.io/problems/multi-server-job-queue-stability-region.html) asks for certified evaluation with explicit complexity bounds for a specified finite representation, and distinguishes critical-load behavior from strict stability. This work proves a two-sided deterministic expectation bracket for every integrable iid mark law, quantifies its accuracy and stability under duration truncation, provides a finite-sample confidence algorithm for bounded marks with no saturated-state enumeration, an exact rational algorithm for finite rational marks, and an exact criterion for finite minimal stationary workload at critical load for the latter marks. The statistical runtime is polynomial in the *normalized numerical tolerance*, not claimed polynomial in the binary bit-length of arbitrarily large duration scales and an absolute tolerance. The exact rational procedure may enumerate exponentially many states.

## 1. Source model and elementary map properties

Let N≥1 be the number of identical servers. The iid marks (B_j,S_j) have B_j∈{1,…,N}, S_j>0 and 0<E S_j<∞, permitting dependence between size and duration within each mark. Interarrival gaps τ_j are iid positive with finite mean, independent of all job marks. A job occupies its B simultaneously required servers for its entire duration, and FCFS prevents later jobs starting before head-of-line jobs have started.

For ordered h=(h_1≤…≤h_N), define

    F_{b,s}(h)=sort( (max(h_b,h_i)+s 1_{i≤b})_{i=1}^N ).

The formula makes sense for all real ordered h and is the source saturation map. The reflected workload at arrival epochs obeys

    W_{j+1}=(F_{B_j,S_j}(W_j)−τ_j 1)^+,                         (1)

with coordinatewise positive part and 1=(1,…,1); sorting commutes with a common shift and positive part. The saturated pile, with all jobs available at the beginning, is H_0=0 and H_{j+1}=F_{B_j,S_j}(H_j). The source Theorem 5.1 gives γ=lim_n max H_n/n almost surely, deterministic under the iid model, and the strict-stability threshold λ_c=1/γ. We use the cited growth-limit result and do not re-claim the saturation rule.

The map F is coordinatewise monotone and translation-equivariant:
F(h+t1)=F(h)+t1 for all real t. Monotonicity follows from order of every raw coordinate, preserved by sorting, as in the primary Lemma 1. Thus F is nonexpansive in sup norm: if ||h−h'||∞≤d, sandwich h' between h−d1 and h+d1. For fixed b, ||F_{b,s}(h)−F_{b,s'}(h)||∞≤|s−s'|, by the same sorted-coordinate bound on raw vectors. These statements hold on the entire ordered real cone, not just nonnegative h.

Let m(h)=min h, M(h)=max h, and D(h)=M(h)−m(h). Every coordinate of F_{b,s}(h) lies between h_b and max(h_N,h_b+s), so

    D(F_{b,s}(h))≤max(D(h),s).                                   (2)

The same spread inequality holds after a common shift and positive part, since positive part is increasing and 1-Lipschitz. From zero initial state, either saturated or reflected, spread after n jobs is at most max_{1≤j≤n} S_j. Furthermore M(H_{j+1})≤M(H_j)+S_j, and the sum of coordinates increases by at least B_j S_j, since the raising operation is coordinatewise nondecreasing before the service increment and sorting preserves sums. Hence pathwise

    (1/N)Σ_{j<n} B_j S_j ≤ M(H_n) ≤ Σ_{j<n} S_j.

By the strong law,

    0<E(BS)/N≤γ≤E S<∞.                                           (3)

## 2. Deterministic expectation bracketing for general finite mean

**Theorem 1.** For each integer l≥1, let H_l be a fresh saturated pile from zero using l iid marks. Then

    E m(H_l)/l ≤ γ ≤ E M(H_l)/l,                                 (4)
    [E M(H_l)−E m(H_l)]/l ≤ E max_{1≤j≤l}S_j/l.                  (5)

The upper/lower bracket converges to a point for every finite-mean mark law. If E S^p<∞ for some p>1, its width is at most (E S^p)^(1/p) l^{−(p−1)/p}. If S≤M almost surely, width is at most M/l.

**Proof.** For a block of l marks, let Φ denote the composition of the l maps F. For any ordered initial vector h, monotonicity and translation equivariance give the coordinatewise inequalities

    m(h)1+Φ(0) ≤ Φ(h) ≤ M(h)1+Φ(0).

Split a long iid sequence into consecutive length-l blocks. The fresh-zero block piles H_l^{(k)} are independent and identically distributed. Inductively the minimum of the actual saturated pile after L blocks is at least Σ_{k=1}^L m(H_l^{(k)}), while its maximum is at most Σ_{k=1}^L M(H_l^{(k)}). Both block extrema are integrable by the pathwise bound in §1. Divide by Ll, apply the strong law, and compare with the cited limit γ of the maximum along this subsequence. This proves (4). Equation (2) gives (5). For any cutoff A>0, max_{j≤l} S_j≤A+Σ_{j≤l} S_j 1_{S_j>A}. The limsup of its expected value divided by l is at most E[S 1_{S>A}], which tends to zero as A→∞. The p-moment rate follows from max S_j≤(Σ S_j^p)^(1/p) and Jensen; the bounded-support rate is immediate. □

**Theorem 2.** Couple any two iid joint mark laws by taking the same B_j at each step, but durations S_j and S'_j with an iid joint coupling (of triples), integrable. Their saturation constants satisfy

    |γ−γ'|≤E|S−S'|.                                               (6)

If S'≤S almost surely, then γ'≤γ. In particular cap S at M>0 and write its saturation constant γ_M. Then

    γ_M≤γ≤γ_M+E(S−M)_+.                                          (7)

**Proof.** For coupled saturated piles, by nonexpansiveness and the duration-distance bound at fixed b, their sup norm difference at step n is at most Σ_{j<n}|S_j−S'_j|. Divide by n and use both growth limits and the strong law. Monotonicity of F in S also gives coordinatewise domination when the durations are ordered. □

No rates from mixing of the saturated shape process are required in (4)–(7). The expectation gap converges even when the duration has infinite variance. A certified bound on the tail mean in (7) suffices to reduce certified approximation of an integrable unbounded law to its bounded cap, provided capped marks can be sampled. This does not assert a uniform distribution-free sample complexity for black-box unbounded finite-mean laws without a tail bound.

## 3. Explicit confidence algorithm for bounded marks

**Theorem 3.** Suppose S≤M almost surely, with M>0 given. For numerical tolerance δ>0 and confidence failure η∈(0,1), one can output an interval of width at most δ containing γ with probability at least 1−η, using O((1+M/δ)^2 log(2/η)) simulated iid marks. Each update uses O(N) scalar comparisons/additions, and no normalized-state enumeration.

**Proof.** If δ≥M, [0,M] suffices by (3). Otherwise take

    l=ceil(18 (M/δ)^2 log(2/η)),

and let Z=M(H_l) from one independent sequence of l marks. Changing one mark from (b,s) to (b',s') with both s,s'≤M affects the raw pile update from their common preceding state h only within the interval [m(h),M(h)+M], which has length at most 2M by (2). Hence their sorted outputs differ in sup norm by at most 2M. All later common maps are nonexpansive, so |Z−Z'|≤2M. The normalized variable Z/l has bounded-differences sensitivity 2M/l in each of the l independent marks. By McDiarmid's inequality,

    P(|Z/l−E Z/l|≥a) ≤ 2 exp(−l a²/(2M²)).

Take a=δ/3. By the choice of l, failure probability is at most η. Also M/l≤δ/3: because M/δ>1 and log(2/η)>log 2, l≥3 M/δ. By Theorem 1, γ lies between E Z/l−M/l and E Z/l, so

    I=[max(0,Z/l−δ/3−M/l), Z/l+δ/3]                              (8)

has width ≤δ and the required coverage. Every simulated pile is sorted, and its update consists of the N−b ordered untouched coordinates and b identical values h_b+s; merge the equal run into the ordered list, in O(N) work.

The displayed sample number can be rounded upward from any certified upper bound to the logarithm. Equation (8) may be evaluated in exact rationals when the mark law is rational and δ rational; there is no floating-point assumption in the mathematical guarantee. □

For rational finite-support law given by a list of triples (probability, server count, duration), choose a common integer denominator for all duration rationals (e.g. product of the denominators), of bit length at most the total input bit length L. Then simulate integer pile heights in this unit. Pile heights are at most lM, so the integer state coordinates have O(L+log l) bits. Construct a cumulative probability table with common denominator of the rational probabilities (also at most L bits); exact sampling via independent uniform random bits and rejection from the next power-of-two range has acceptance probability at least 1/2 at every attempt. This gives expected O(L) independent bits per mark and polynomial search/bit arithmetic; if a deterministic runtime cap is desired, use η/2 in (8), and limit attempts per mark to ceil(log_2(2l/η))+1, declaring failure on exhaustion. The union bound makes this additional failure probability at most η/2. Conditional on no sampling exhaustion one need not assume an unaltered law; couple the capped algorithm to the ordinary exact sampler and count the exhaustion event directly. The total work and bits are thus polynomial in N, L, M/δ and log(2/η). Numerical durations can be enormous in a binary representation, and this is explicitly an additive-scale bound, not a polynomial-in-L claim at fixed absolute δ when M is enormous. In normalized units M=1 it is polynomial in N, L, δ^{-1}, log(2/η).

For general integrable marks with a supplied certified tail bound E(S−M)_+≤δ/2, apply the bounded theorem with tolerance δ/2 to capped durations. Increase its upper endpoint by the certified tail bound to obtain width ≤δ with the same coverage, by (7). When positive lower endpoint is available, invert the interval to bound λ_c=1/γ; (3) supplies the independent strictly positive lower bound E(BS)/N if this expectation is known. We do not claim the confidence interval estimates response time or critical-load convergence rates.

## 4. Exact rational computation by the normalized pile graph

Assume now iid finite rational support with all listed probabilities positive (discard any zero-probability marks), and S>0. Write durations in a common lattice unit 1/D with integer D>0, M=max S and K=DM∈N. After each saturated update subtract the minimum, and denote the normalized state by z=H−m(H)1.

The state lies in

    X={ z: z_1=0≤z_2≤…≤z_N≤M, all D z_i integers }.

This follows from (2) and the preservation of the duration lattice under maximum, addition, sorting and subtraction. The number of such states is at most binom(K+N−1,N−1), by the count of nondecreasing length-(N−1) sequences in {0,…,K}. Let X_0 consist only of states reachable by finite words of allowed marks from 0; it can be constructed by exact finite breadth-first exploration. For each state z and support mark a=(b,s), define the reward and next normalized shape

    r(z,a)=m(F_{b,s}(z)),
    z'=F_{b,s}(z)−r(z,a)1.                                     (9)

The rewards are rational in [0,2M]. Parallel edges with different marks and possibly different rewards are kept separately, with their given positive probabilities. Successive shape states form the finite Markov chain with this labeled transition distribution. Define ordinary conditional expected one-step reward rbar(z)=Σ_a p(a) r(z,a).

The exact growth constant γ is rational and can be evaluated by rational linear algebra. Indeed the accumulated rewards along a path starting at zero equal m(H_n), by translation equivariance and induction on (9). The difference between this sum and M(H_n) is at most M. Thus the almost-sure Cesàro reward average is γ by the source growth limit. From every reachable recurrent class C the long-run reward mean is Σ_{z∈C}π_C(z) rbar(z), where π_C is its unique stationary probability vector; this follows from the finite Markov ergodic theorem applied to the labeled edge process, equally valid in periodic classes. Every such class is reached with strictly positive probability from 0 because it is reachable via a finite positive-probability path. Consequently each class mean equals the same deterministic γ. Solve the rational stationary equations on any one reachable recurrent class and compute the common mean. Alternatively compute absorption probabilities and average class means, with the same answer. This is an exact algorithm, even if the chain has several recurrent classes.

With V=|X_0| and q input support size, graph construction requires O(Vq N) scalar operations and a dictionary of rational normalized vectors. Rational linear systems on ≤V states require polynomial bit complexity in V, q, and the input bit lengths (e.g. fraction-free elimination, with Hadamard determinant bit-size bounds after clearing probability denominators). Since V≤binom(K+N−1,N−1), this procedure can be exponentially large in N and in the binary length of K. The certified algorithm of §3 avoids this enumeration at bounded numerical scale. The rationality conclusion uses rational durations and mark probabilities, not the phase-type mark assumption of earlier finite saturated balance-equation methods.

## 5. Exact critical-load criterion for finite rational marks

We retain the setup of §4 and assume the interarrival gaps are independent iid positive with finite mean E τ=γ. Returns to finite shape states may be periodic and no irreducibility of the whole reachable graph is assumed. For a labeled edge from z to z' as in (9), its centered reward is r(z,a)−γ. A directed cycle below means a closed nonempty finite walk of allowed labeled edges; equivalently it suffices to test simple cycles, counting loops and parallel edges.

**Theorem 4.** At the critical mean E τ=γ, the backward minimal stationary workload is finite almost surely, and the empty-start workload converges in law to a finite limit, if and only if both of the following hold:

(i) τ=γ almost surely (deterministic arrival gaps);

(ii) every directed cycle in the reachable normalized shape graph has total centered reward ≤0.

If either fails, the maximum of the backward workload from zero diverges to +∞ almost surely as the starting time goes to −∞, and the empty-start maximum diverges to +∞ in probability. Condition (ii) is computable by the exact rational graph of §4 and the ordinary negative-cycle algorithm on costs γ−r(z,a). This is a criterion for the minimal workload and empty-start weak convergence, not uniqueness of stationary regimes, finite coupling or total variation at equality.

**Proof.** Use a two-sided iid sequence of marks and gaps and let W_{[−l,0]} be the workload at epoch 0 obtained by starting with zero at epoch −l and applying (1) through epoch −1. By monotonicity, these ordered vectors are coordinatewise nondecreasing in l, because a longer run has a nonnegative vector at the shorter run's initial epoch. The spread is bounded by M. Thus their limit is either finite in every coordinate or +∞ in every coordinate. If finite, the limit defines a stationary solution by shift of the two-sided input and continuity of each map, and is minimal among nonnegative stationary solutions (iterate from zero and compare). The forward empty-start vector after l jobs has exactly the same distribution as W_{[−l,0]}, since the two-sided input is stationary iid. This proves the assertions about forward weak convergence or divergence once the pathwise backward alternative is established.

First suppose (i) and (ii). For any finite word of marks from normalized shape zero, the centered reward sum along its shape path is bounded above uniformly over all words: delete repeated-vertex cycles, whose contribution is nonpositive, until a simple path remains. The latter has length ≤V−1 and edge centered reward at most 2M, so the sum is at most 2M(V−1). Hence, using the terminal spread, every saturated pile from zero for any word of length n satisfies

    M(H_n)−nγ ≤ C :=2M(V−1)+M.                                (10)

Take now any reflected trajectory started from zero and a time n. Its spread is at most M by (2). If its minimum is zero at n then its maximum is ≤M. Otherwise let j<n be the last epoch on or before n with minimum zero (it exists at the initial time). The vector W_j lies between 0 and M1. At each subsequent epoch through n the output minimum is positive, so no component was truncated in (1). As τ=γ, unreflected iteration for the tail word and translation equivariance show that the maximum at epoch n is bounded by M + M(H_{n−j})−(n−j)γ ≤M+C, by comparison of W_j to M1. This is a deterministic uniform bound on all finite trajectories from zero, regardless of the word of marks. In particular the backward minimal limit is finite.

For the converse, fix any reachable recurrent class C of the normalized pile graph. Construct a stationary two-sided normalized chain on C with distribution π_C, whose edges are generated by the support mark law p independently of the past at every forward step. Such a stationary marked chain exists by the consistent finite-dimensional distribution obtained from π_C and the iid conditional mark choices; the mark sequence alone is iid, because each new mark has law p independently of all preceding history. Add an independent two-sided iid gap sequence. Its marginal input law is the original two-sided input law. Let z_j be these normalized states and r_j=r(z_j,a_j) the edge rewards. Along the word over [−l,0), the unreflected maps applied from z_{−l} give exactly

    Φ_{[−l,0)}(z_{−l}) = z_0+(Σ_{j=−l}^{−1} r_j)1.

Since 0≤z_{−l}≤M1, monotonicity and translation give

    Φ_{[−l,0)}(0) ≥ z_0+(Σ_{j=−l}^{−1} r_j−M)1.

The reflected trajectory from zero is coordinatewise at least the unreflected shifted vector Φ_{[−l,0)}(0)−(Σ τ_j)1. This follows by induction using F on ordered real vectors, its monotonicity and translation equivariance, and the fact replacing a real coordinate by its positive part can only increase it. In particular

    M(W_{[−l,0]}) ≥ Σ_{j=−l}^{−1}(r_j−τ_j)−M.                  (11)

The mean centered one-step reward in this stationary chain is zero by §4 and Eτ=γ.

If τ is not deterministic, or if any reachable recurrent class has a directed cycle with nonzero centered reward for deterministic gaps, choose such a class (any class in the nondeterministic-gap case). The process in reverse time is a stationary finite irreducible chain on C with marked edges, with transition probabilities obtained by stationary reversal; each positive forward labeled edge has positive reverse probability. Choose a state v and consider successive complete backward return cycles to v, after the first backward hit of v. By the strong Markov property of the marked chain these complete cycles are iid, including their independent gap samples. Their expected lengths are finite (finite irreducible chain) and their expected centered reward sums equal zero by the usual renewal-reward identity: expected accumulated edge reward per return cycle divided by expected length is its stationary mean, here zero. This ratio holds in reversed time as well, since each reversed edge carries the reward of the corresponding forward edge and stationary average is unchanged. Absolute integrability follows from bounded r and finite expected gaps and return lengths.

Their return-cycle sums are nondegenerate. If gaps are not almost surely constant, condition on the finite positive-sized mark/shape return cycle; the gap sum over that many iid independent nonconstant gaps is nonconstant (the convolution of a nondegenerate real law with independent copies is nondegenerate), whereas the reward sum is fixed. If gaps are deterministic and a centered nonzero directed cycle exists, some simple labeled cycle has nonzero sum, by decomposition of closed walks. Choose v on that simple cycle. Its reversal is a possible first-return cycle at v with strictly positive probability and has nonzero centered sum. Since the mean return sum is zero, its law is not a point mass.

A scalar iid random walk of finite zero mean and nondegenerate increments oscillates, in particular has supremum +∞ almost surely (the classical zero-drift random-walk oscillation theorem, requiring no variance). Applied to the sequence of complete backward return sums, the centered sums in (11) have unbounded supremum along the backward return endpoints; the finite initial segment to the first hit of v contributes only a finite offset. Hence the backward workload supremum is infinite almost surely in this stationary extension and therefore under its original iid input marginal. Monotonicity in l gives the claimed divergence.

It remains to treat deterministic gaps and the possibility of a positive centered cycle only in reachable transient states, when all cycles in recurrent classes have centered reward exactly zero. Every path entirely in a recurrent class then has its centered sum bounded above and below by a finite uniform constant, obtained by removing centered-zero cycles and bounding a residual simple path of length ≤V−1. If condition (ii) fails, fix a reachable positive cycle of gain g>0, a finite word of allowed marks leading from zero into its base state, and a finite word leading from that base state to some recurrent class (such a path exists in any finite directed Markov graph with at least one outgoing edge at each state). For each integer L≥1 form the word consisting of the initial path, L repetitions of the positive cycle and the exit path. It has positive probability and occurs at some location ending before epoch 0 almost surely in the two-sided iid mark sequence; indeed disjoint blocks of its finite length are independent tests of the same positive chance, so it occurs infinitely often toward −∞. Take the countable intersection over L.

Start the saturated block from zero at the beginning of one such occurrence, and run it all the way to epoch 0. Its normalized shape after the designated exit is in the selected recurrent class and remains there for every subsequent allowed mark. Thus its centered reward sum at epoch 0 is at least Lg−C' for a finite constant C' independent of L and of its location, since the initial and exit words are fixed and every subsequent recurrent path has uniformly bounded negative centered reward. The actual backward workload from zero at that starting epoch dominates the saturated vector shifted by total gaps, as in (11), now without any initial stationary shape correction. Its maximum is therefore at least Lg−C'. Let L increase. This proves divergence in the remaining transient-cycle case and completes the equivalence. □

**Examples and scope.** With N=1 and a single deterministic duration s, the normalized graph consists of one state and one loop of reward s=γ. Deterministic gaps s give W_n=0 from empty for all n, so the critical endpoint can be included in the finite-minimal-workload sense. If the same single-server duration is used with nondegenerate iid positive gaps of mean s, critical workload diverges by the usual reflected centered-random-walk mechanism, consistent with Theorem 4. With arbitrary finite rational multiserver marks, the graph criterion tests all reachable cycles, not merely recurrent cycles of a particular observed saturated trajectory. The transient case addresses rare finite prefixes, which matter to a backward construction even if the typical saturated shape has already entered a recurrent class. Theorem 4 does not assert a sharp general critical theorem for nonlattice continuous durations, dependent gap inputs, or arbitrary non-iid marks.

## 6. Comparison with prior work and exact contribution

The source Baccelli et al defines the exact workload map and derives the strict saturation threshold, in agreement with the earlier monotone-separable theory of Baccelli and Foss. Their §5 formula (8) treats regeneration when global jobs require every server, and Algorithm 2 estimates the growth rate numerically. We do not claim the general saturation representation, monotonicity, regeneration criterion, or first numerical evaluation. The new analysis here is an explicit two-sided expectation bracket with universal finite-mean error control, duration coupling estimate, finite confidence budget and update/storage complexity avoiding enumeration at bounded numerical scale, and the exact lattice finite-state/critical-boundary results. Isaac Grosof, Yige Hong, Mor Harchol-Balter and Alan Scheller-Wolf, *The RESET and MARC Techniques, with Application to Multiserver-Job Analysis*, Performance Evaluation 162 (2023), article 102378 ([DOI](https://doi.org/10.1016/j.peva.2023.102378)), provide saturated finite-state methods for phase-type service marks; the finite-state Markov-chain stationary equations, regenerative mean and cycle test used here are standard, not new. Our exact graph represents rational deterministic job duration marks (including mixtures with B-dependent duration), without a phase-type service requirement. Exact rational complexity may be very large; no strong polynomial threshold evaluation or arbitrary absolute precision polynomial in bit length alone is claimed.

The standard zero-mean random-walk oscillation theorem, McDiarmid bounded differences, stationary finite-state Markov renewal identities and exact rational linear algebra are used as established tools. The finite critical classification concerns the special source iid renewal/independent iid mark model at equality, and does not reinterpret the source's strict stability convention as an error: weak convergence from zero at a deterministic critical endpoint can occur, whereas conditions for positive recurrence or stronger mixing differ.

Primary source inspected directly (equations (2)–(3), Theorem 4.1 and Theorem 5.1, §5 explicit question and Algorithm 2). Internal repository exact arXiv-ID search gave zero. Direct independent World Research State search of exact 2601.20653, ORdős124 multiserver-job saturation certified complexity, and the supplemental critical-load saturation cycle criterion gave no matches; related He WRS-P001255 concerns stationary-ergodic ordinary multiserver FCFS total variation rather than the parallel-job saturation constant. Conventional searches of the exact question, spread/finite-error saturation simulation, critical load of FCFS multiserver jobs and indexed alternate research catalogs found the original and related strict-capacity and two-class literature, not the exact theorem package here. Classical ingredients are credited; priority remains subject to deeper external comparison. 
