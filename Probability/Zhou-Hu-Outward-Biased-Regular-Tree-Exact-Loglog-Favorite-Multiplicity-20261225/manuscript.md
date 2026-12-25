# Exact log-log favorite-site multiplicity for outward-biased walks on all regular rooted trees

Private research candidate, December 25, 2026; independent verification pending. This strengthens the transient assertion of Zhou–Hu, *Favorite Sites for Random Walks on a Binary Tree*, arXiv:2612.17864v1 (December 11, 2026), Theorem 1.1, which proves that every fixed positive number of favorite sites is attained infinitely often when the walk drifts outward. We determine the sharp almost sure growth constant and cover all finite branching degrees. Their recurrent regimes are not claimed to be new here. Hao–Li–Okada–Zheng (arXiv:2409.00995v2 Theorem 1.2) previously established the analogous log-log law on Z^d with d≥3, and Hu–Song–Zhou–Zhou (arXiv:2610.02727v1 Theorem 1.2) for transient one-dimensional walks with finite second moment; both the general favorite-site problem and those precise precedents are credited. The latter paper also uses iid regenerative blocks for spatial escape-rate analysis; regenerative ideas and the two-point Green matrix are standard components, not claims of new principles. Our new scope is outward-biased walks on rooted regular trees and the sharp elementary regenerative proof.

## 1. Exact statement

Fix integer b≥2 and 0<α<1/2, let β=1−α. The tree has b children at every vertex, one root o and one parent at every nonroot vertex. At a nonroot vertex the walk chooses its parent with probability α and each child with probability β/b; at the root it chooses each child with probability 1/b. Starting at o, write ξ(v,n)=#{0≤t≤n:X_t=v}, L(n)=max_v ξ(v,n) and A(n)={v:ξ(v,n)=L(n)}. As in Zhou–Hu, visits at time zero are counted.

For the auxiliary infinite (b+1)-regular tree oriented toward a fixed end, every vertex has one parent toward that end and b children away from it. Give the same nonroot transition probabilities at all vertices there. This oriented walk is spatially homogeneous under end-preserving automorphisms. Let p be its strict return probability to its starting vertex and γ=1−p. These are bulk constants, not the return probability to the reflecting root.

**Theorem.** Almost surely for the rooted walk,
```
L(n)/log n → 1/|log p|,
limsup_{n→∞} #A(n)/log log n = 1/|log γ|.
```
The result also holds for the end-oriented infinite tree walk started at any vertex, and in the homogeneous outward law conditioned never to cross its starting vertex's parent edge. All logarithms are natural.

The constants are explicit. Put q=α/β. Let h be the probability, starting at any vertex of the end-oriented tree, of ever hitting one specified child. Then
```
α h² − [1−(b−1)α/b] h + β/b = 0,
h = smaller real root in (0,1),
p=α(1+h), γ=1−α(1+h).
```
For ordinary simple random walk on the (b+1)-regular tree (α=1/(b+1)), q=h=1/b, p=1/b, γ=1−1/b. In particular for rooted binary tree with simple bulk transitions α=1/3 the favorite multiplicity limsup constant is 1/log 2. The theorem makes no assertion at α=0 or α=1/2, where the return/escape parameters and regenerative arguments are different.

## 2. Homogeneous tree and its return probabilities

On the end-oriented tree use integer height increasing by 1 away from the chosen end and decreasing by 1 toward it. Height increments are iid with probabilities β,α, because conditional on any past the probabilities of the two increments are constant. Consequently height tends to +∞ linearly almost surely and the walk is transient. A child reaches its parent with probability q by the one-dimensional biased ruin probability (the only first crossing down from that child's height passes through its parent). Starting at u and asking to hit a fixed child v, decompose by the first step: direct v has probability β/b; another child returns with probability q then tries afresh, and the parent must first hit u (probability h by homogeneity) and then v (h again). Hence h=β/b+(b−1)(β/b) qh+αh². There is strictly positive probability of escaping through a different child without return, so h<1; also h>0. The quadratic is positive at 0 and negative at 1, since its value at 1 equals (b−1)(2α−1)/b<0. Thus the smaller root lies in (0,1) and is unique there. A parent first step returns to starting vertex with probability h; a child first step returns with probability q. So p=αh+βq=α(1+h)∈(0,1). From any starting vertex, repeated strong Markov at strict return times gives
```
P_x(ξ(x,∞)≥m)=p^(m−1), m≥1.
```

For distinct x,y, let a=P_x(H_y<∞) and c=P_y(H_x<∞), where H is the first hitting time. Hitting along the unique simple path factors into the appropriate edge-hit probabilities q or h. Thus ac=(qh)^dist(x,y). In particular
```
sqrt(ac) ≤ u0=sqrt(qh) < sqrt(p).
```
Indeed p−qh=α(1−qh)>0. Retain the constant
```
ρ=(p+u0)/(1+u0) < sqrt(p).
```
The strict inequality follows by rearranging p+u0<sqrt(p)(1+u0). Also ρ>p>0.

## 3. Regeneration with disjoint site sets and exponential durations

We give details, because naive use of independent local times of different sites would be wrong.

Consider the homogeneous walk and its height H_t. Let the first candidate time be the first hit of height H_0+1 (almost surely finite). At a candidate time T of height k, test whether the height ever subsequently reaches k−1. If not, declare T a regeneration time. If it does, let F be this first downcross time and set the next candidate to the first time after F at height one above the largest height so far. At that new time use the same test. For all failed trials the stopping times T and F, the maximum attained through F, and the next candidate time are measurable with respect to the usual filtration at the respective stopping times. Success itself depends on the future and is not a stopping time. Success probability at each candidate is 1−q, constant by strong Markov and biased ruin. Consequently failure counts have geometric tails.

Here is a proof of the exponential duration bound. For biased ±1 increments with drift β−α>0 the time τ to first reach +1 starting at 0 has an exponential moment: P(τ>t)≤P(H_t≤0)≤r^t for some r<1 by a Chernoff bound. Hitting height j>0 has distribution of sum of j iid copies of τ (by successive level hits). Conditional on failing the candidate test, height relative to its candidate is the negative-drift walk with probabilities of +1 and −1 interchanged, stopped on hitting −1: the Doob conditioning function at x≥0 is q^(x+1), giving probability βq=α upward and α/q=β downward. That stopped duration has the same exponential-tail bound by reflection. Its maximum overshoot M before the failure is no more than its duration F−T. From the failure point k−1 to the next candidate height k+M+1 requires M+2 upward levels, with fresh iid crossing times; the conditional mgf is (E exp(θτ))^(M+2). Together with the exponential moment of F−T, for sufficiently small positive θ this bounds the mgf of elapsed candidate-to-candidate time conditional on failure. This conditional mgf tends to 1 as θ↓0 by dominated convergence, and the failure probability is q<1. Choose θ so that q times that mgf is below 1. Strong Markov at successive trial times and summing the geometric series then show that the first successful candidate time, measured from starting height, has finite exponential moment, including initial height-one hitting time. This computation can be done entirely with stopped failed trials; it does not treat success as a stopping time.

Every successful candidate is the first-ever visit to a strict fresh height. Thereafter the walk never reaches height one lower. Since the underlying graph is a tree, it stays in the candidate vertex's descendant subtree. Consequently no vertex visited strictly before that time is visited at or after it. To define the next regeneration, restart the trial construction from that cut, beginning with first hit of one higher height. Successive regeneration times R_1<R_2<... are finite. All blocks are half-open time intervals [R_i,R_{i+1}), i≥1; their visited vertex sets are pairwise disjoint and disjoint from the finite initial prefix [0,R_1).

We justify iid blocks despite the non-stopping cuts. Let P^+ be the homogeneous path law from a specified vertex conditioned never to go to height one below its initial height (event probability 1−q). For any fixed candidate index j, the event that all previous trials failed and that this candidate is reached by a given finite pre-candidate path is measurable at its stopping time T_j. Success is the survival event on its future. By the strong Markov property, after specifying the finite pre-candidate path and the successful test, the future path measured relative to the new vertex has the fixed law P^+, independent of that pre-candidate path. The relabeling uses an end-preserving tree automorphism taking that vertex to a fixed root (choose a deterministic one for each vertex); the law is invariant under it. Sum over candidate index, stopping-time value, and such finite paths. The same argument applies if the starting law was P^+: in that case, the initial survival condition requires that the finite pre-candidate path did not cross the starting lower level, and, at a successful higher candidate, future survival automatically ensures the old survival condition thereafter. Thus conditioning on initial survival restricts only the pre-candidate path and does not modify P^+ at the new cut. Induction gives that full relative block trajectories, in particular the vector of within-block local times as an unlabeled multiset and its length, are iid after the first cut, each distributed as the first cut interval when started under P^+. The first cut duration under P^+ has exponential moment since for any nonnegative random variable its expectation conditional on survival is at most its unconditional expectation divided by 1−q. Write D_i=R_{i+1}−R_i, with mean μ_D∈(0,∞). The strong law gives R_i/i→μ_D and D_i=O(log i) almost surely by exponential tails and Borel–Cantelli.

## 4. Uniform rare two-site estimate by discovery times

For the homogeneous infinite tree, consider the two-state chain of successive visits to the set {x,y}, terminating when there is no future visit. Its substochastic matrix Q has entries of first strict hitting distributions. Its Green matrix, counting the initial visit, is
```
G=(1/γ) [[1,a],[c,1]],
G=(I−Q)^−1 .
```
Diagonal expected visits =1/γ; offdiagonal by hitting then strong Markov. Thus eigenvalues of Q are 1−γ/(1+u) and 1−γ/(1−u) where u=sqrt(ac)≤u0. Since Q is nonnegative, its spectral radius is its positive Perron eigenvalue ≤ρ (the other eigenvalue's absolute value cannot exceed it). For completeness the matrix power bound can be made uniform irrespective of asymmetric a/c. Entries of Q lie in [0,1]; for 2×2 matrices with eigenvalues λ1,λ2 of modulus≤ρ, Cayley-Hamilton gives Q^j=A_j Q−det(Q) A_{j−1}I for j≥2, where A_j=Σ_{s=0}^{j−1} λ1^s λ2^(j−1−s), also valid for repeated eigenvalues. Hence ||Q^j||∞≤C(j+1)ρ^(j−1), with j=0,1 covered by increasing C. The probability of at least r visits to the pair, counting initial visit, when starting in the pair is a row sum of Q^(r−1), thus at most C(r+1)ρ^(r−2), uniformly for all distinct sites and all r≥1.

Fix integers m,L≥1. For a walk segment of times 0,...,L, we bound the probability that two distinct sites both receive at least m visits during this segment, regardless of anything outside it. Choose the discovery time t≤L of the earlier-discovered of these two sites in this segment; put x=X_t. The second site y has its first visit after t and within at most L further steps. All visits to both sites inside the segment occur at times≥t. For an upper bound, no restriction on future visits after the segment is needed except that the first y visit following t occurs within L steps from t. Condition on the history at deterministic t and apply strong Markov subsequently.

For a fixed y≠x, classify by i=min(m, number of visits to x before that first y visit). In 1≤i<m, the i-th visit to x must happen (probability p^(i−1)); thereafter the first y visit is within L additional steps, with probability at most P_x(H_y≤L), and after the first y visit the segment's required counts demand ≥m−i further visits to x and ≥m visits to y counting that first y visit. The two-site estimate bounds this conditional probability by C(2m−i+1)ρ^(2m−i−2). More formally one restricts the histories up to the i-th x visit and the subsequent y hitting time to those which have no premature y or extra x visits; dropping these restrictions only upper bounds the product of the three probabilities. For i=m, the first m visits to x, the y hitting event within L, and eventual m visits to y have bound p^(2m−2)P_x(H_y≤L). Dropping the requirement of no earlier y visits and the segment end restriction in the same way is legitimate. For each t these bounds can be summed over all y because
```
Σ_{y≠x} P_x(H_y≤L) ≤ L
```
by counting distinct sites in the first L steps. This avoids an exponential volume union bound and avoids assuming independence of local times. Sum first over i, using p/ρ<1 and p^(2m−2)=O(ρ^(2m)), then over t=0,...,L. Enlarge constant for m=1. The result is
```
P(two distinct sites each accumulate ≥m visits in [0,L])
 ≤ C(L+1)^2 (m+1) ρ^(2m).
```
By conditioning, this also holds under P^+ with factor 1/(1−q).

Let Y_m be the number of sites with within-block local time at least m and M the maximum within-block local time of a typical iid block from Section 3. Since D has an exponential moment, choose L=ceil(A m) with fixed A sufficiently large so that E[D;D>L] decays exponentially faster than p^m. In a block of length D≤L, if Y_m≥2 then two sites each receive ≥m visits in the initial segment of length L of the P^+ path. Also Y_m≤D. Hence for some σ∈(0,p) and constant C, using ρ²<p and absorbing polynomial factors by choosing σ above ρ²,
```
P(Y_m≥2) ≤ C σ^m,
0 ≤ E Y_m − P(M≥m) ≤ E[D 1{Y_m≥2}] ≤ C σ^m.    (1)
```
No distributional independence of multiple sites within a block has been used.

## 5. Exact block-maximum tail from a renewal reward identity

Let R(n) be the number of distinct sites discovered through time n on the unconditional homogeneous walk. For fixed integer m≥1 let Z_m(n) be the number of these discovered sites whose *eventual* total local time over the entire infinite walk is at least m. At each deterministic discovery time t, the event that X_t is new is measurable at time t. Strong Markov (or just Markov at t) and the exact return probability give
```
E Z_m(n) = p^(m−1) E R(n).                  (2)
```
We emphasize that Z_m(n) uses eventual local times, and therefore no issue of incompletely accumulated visits at time n appears.

On the iid regenerative segmentation, each site is visited within only one block or the finite initial prefix. Let B be the number of distinct sites in a typical block, 1≤B≤D. By the strong law applied to block lengths and rewards, R(n)/n→E B/μ_D almost surely. Similarly Z_m(n)/n→E Y_m/μ_D since full-block contributions are exactly the within-block counts of sites with ≥m visits, and the incomplete block may affect the count by at most its full length. The finite prefix contributes bounded random counts and block lengths are o(n) as shown. Both ratios bounded by 1+1/n, permitting dominated convergence in (2). Therefore for every m≥1,
```
E Y_m = c p^(m−1), c=E B>0.
```
This is an exact identity, not just a rate estimate. Combining with (1), 
```
P(M≥m) = c p^(m−1) + O(σ^m), 0<σ<p.       (3)
```
The implied constant depends on b,α; in particular P(M≥m)>0 for all large m. It follows that P(M=m)>0 for all sufficiently large integers m, and the conditional ratio p_m=P(M>m | M≥m) tends to p. This resolves the key lattice issue: merely knowing the logarithmic tail exponent would not suffice for the favorite multiplicity constant.

## 6. Elementary iid record-tie law

Let M_i, i≥1, be the iid block maxima and U_i=max_{j≤i}M_j. Formula (3) implies U_i/log i→1/|log p| almost surely. A direct proof uses integer ceilings/floors at geometric i=2^j: for upper deviation (1+ε)log i/|log p| the union bound≤C i^{−ε}, summable along 2^j; for lower deviation (1−ε)log i/|log p| the probability of missing the level in i trials is ≤exp(−c' i^ε), also summable. Monotonicity between these indices and ε→0 gives the stated limit.

For an attained record level m, let N(m) count observations equal to m from its first record occurrence up to just before the first subsequent observation strictly larger than m. Conditional on the history at its first occurrence as a record, future observations are fresh iid. Examine only those ≥m: each has conditional probability p_m of being >m, independently, until first such success. Thus for integers k≥1,
```
P(N(m)≥k | first record history at m) = (1−p_m)^(k−1). (4)
```
For any deterministic m, the unconditional probability that it is an attained record and has N(m)≥k is at most this expression (define first occurrence as a stopping time when finite). Fix ε>0. For large m the expression at k=ceil((1+ε)log m/|log γ|) is O(m^{−(1+ε/2)}), since 1−p_m→γ. Borel–Cantelli gives the upper estimate for all attained sufficiently large levels.

For lower estimate, enumerate successive strict record levels m_j and their first indices T_j, stopping times. All are finite almost surely by unbounded iid distribution. The conditional record height increment m_{j+1}−m_j has tail bounded by C p^(r−1) at integer r≥1 uniformly for large m_j, by (3) and the ratio P(M≥m_j+r)/P(M>m_j); the finite remaining m_j values can be included by increasing C. Thus increments have uniformly bounded exponential moments for small θ>0. Since m_1 also has an exponential moment and each increment≥1, iterating conditional expectations yields E exp(θm_j)≤C_0 C_1^j, hence j≤m_j≤C_2 j eventually almost surely by Chernoff and Borel–Cantelli. Let k_j=max(1, floor((1−ε)log m_j/|log γ|)). The event N(m_j)≥k_j is measurable by the next record history F_{T_{j+1}}, with conditional probability given F_{T_j} equal to (4). For all large m_j this is bounded below by m_j^{−(1−ε/2)}. On the almost sure event m_j=O(j), the sum of these conditional probabilities diverges. The conditional Borel–Cantelli lemma (with filtration F_{T_j} and events at the next filtration time) gives infinitely many successful j. Letting ε↓0 through a countable sequence establishes sharp lower record-tie counts. For k_j=1 at small m_j nothing special is required.

At every observation index i, let V_i=#{h≤i:M_h=U_i}. For each attained record m, V_i rises through N(m) before dropping at the next strict record, and reaches N(m) at the index immediately preceding the latter. Since log U_i=log log i+O(1) almost surely as i→∞, the preceding two bounds prove the iid law
```
limsup_i V_i/log log i = 1/|log γ|.        (5)
```

## 7. From complete blocks to favorites at every actual time

It remains to justify that a block attaining the largest local time normally contributes one site, and that small incomplete-block effects cannot create incorrectly large favorite multiplicities.

Choose δ>0 small enough that (1−δ)|log σ|/|log p|>1, using (1). Let m_i=floor((1−δ) log i/|log p|). Then by (1) the event that block i contains two sites each with final within-block local time≥m_i has probability O(σ^m_i), summable over i. Almost surely for all sufficiently large i that never occurs. Also U_i∼log i/|log p| and diverges. For any h≤i of sufficiently large index, m_h≤m_i≤U_i eventually. Therefore any earlier completed block with a site at level U_i contains exactly one such site. Finite early blocks, including initial prefix, have finite maxima and cannot attain U_i once i is large. At time R_{i+1}−1, exactly the first i blocks have finished. All their site sets disjoint, so the genuine favorite set cardinality equals V_i eventually almost surely, and L(R_{i+1}−1)=U_i.

At any intermediate time n in block i+1, R_{i+1}≤n<R_{i+2}, the completed-block maximal local time is U_i, once the initial prefix is dominated. Therefore total maximum ≥U_i, and block i+1 has at most one site even in its completed form with local time≥U_i, for all sufficiently large i (since U_i≥m_{i+1}). Every previous block attaining that same level or any higher level likewise has at most one such site. If the ongoing block's current maximum is <U_i it contributes no favorite; if it equals U_i it adds at most one; if it exceeds U_i it alone contributes, necessarily one. This bounds #A(n)≤V_i+1 and U_i≤L(n)≤U_{i+1}. Since R_i/i→μ_D, log log n differs from log log i by o(1) uniformly for such n. At completed-block times the equality above supplies the lower limsup in (5). Squeezing proves both statements of Theorem for all times, not just regeneration times.

Finally the full homogeneous theorem holds also under P^+, because that law is conditioning on an event of positive probability. For the rooted walk, after each departure to a child of o, the path until the next possible root hit is identical to the homogeneous law started at that child until parent hit. Its probability of returning to o is q<1, constant after every departure by strong Markov. Thus only finitely many root returns occur almost surely. At the final departing excursion the future has the homogeneous P^+ law based at that child (factorization at the departure stopping time, summed over the eventual number of failed attempts). It may traverse some sites from the earlier rooted path, but that path is finite and the outward transient future visits each of these sites only finitely often. Their combined total visit counts are finite random numbers; growing L(n) eventually exceeds all of them. All other sites have precisely the future local times, so finite prefix effects vanish, and shifting time by a finite random duration does not change log/loglog asymptotics. This completes the proof.

## 8. Prior scope and limits

Primary source Guang-Shuo Zhou and Ze-Chun Hu, arXiv:2612.17864v1, pp.1–2, model (1.1), Theorem 1.1. Their full transient theorem asserts each fixed favorite cardinality occurs infinitely often and limsup cardinality is infinite. The present proof is a quantitative refinement, not a first resolution of that earlier assertion. Their null recurrent and positive recurrent statements are outside the mathematical claim here.

Closest quantitative prior: Chenxu Hao, Xinyi Li, Izumi Okada and Yushu Zheng, *Favorite sites for simple random walk in two and more dimensions*, arXiv:2409.00995v2, Theorem 1.2 and Section 3; Zechun Hu, Renming Song, Guangshuo Zhou and Qianqian Zhou, *Favorite sites of one-dimensional transient random walk*, arXiv:2610.02727v1, Theorem 1.2 and Section 3, includes the same escape-parameter log-log constant for walks on Z and regenerative methods for later parts. Neither theorem covers the biased tree with branching b≥2. We credit those exact prior laws and the two-point approach (their quantitative thick-site controls), not claiming first log-log phenomenon or generic regeneration. The novelty candidate is the formula in the outward tree setting and the concise block-tail identity with two-point estimate; standard max local time growth is included as a supporting consequence, not separate originality claim.

Indexed searches Dec25 for exact tree favorite cardinality/loglog returned Zhou–Hu and related lattice work, not a matching tree theorem. Internal GitHub query 'Favorite sites binary tree' in blakestone-x/math returned zero. Supplementary direct WRS screening by the designated reviewer on Dec25 returned zero matches for the exact source identifier 2612.17864 and title/summary 'favorite sites tree'; provisional clearance only. No comprehensive priority guarantee, no external peer review and no Lean formalization.
