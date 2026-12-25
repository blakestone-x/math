# Exact exponential asymptotics for the expected number of 2-optimal random tours

**Full mathematical resolution of Manthey–van Rhijn Conjecture 17 (MFCS 2025), passed two independent internal proof audits.** The research director and independent skeptical reviewer reconstructed the fixed-tour geometry, block dependence and matching upper/lower exponential limits. Original proof frozen at SHA256 2f4533757d40caea722a819ce007c909ccc4957cb458f9d52d6fd3076903efd8 (15,788 bytes); the mathematical text is unchanged. No external or machine-formal verification claim. The exact same iid-uniform complete-graph model is used, for all integer n, not just the subsequence used in the paper's Theorem 3. The result resolves their explicit upper-bound conjecture and identifies the exact exponential factor in their stronger numerical suggestion. It does not address the worst-case time of local search, Euclidean TSP, counting complexity (already established in their paper), or a full multiplicative asymptotic.

## 1. Statement

Let K_n be the undirected complete graph on n labeled vertices, its edge weights independent U[0,1] variables. A tour is an undirected Hamiltonian cycle, with rotations and reversals identified. Let N_n be the number of tours whose weight cannot be strictly decreased by removing two edges and adding two other edges to form another Hamiltonian cycle (2-optimality), exactly as defined in the source.

Define
```
Z(a)=∫_0^∞ exp(−y²/2−a y) dy,  a≥0.
```
There exists a unique λ>0 satisfying
```
λ = [∫_0^∞ y exp(−y²/2−λ y)dy]/Z(λ),
equivalently 2λ Z(λ)=1.
```
Then
```
lim_{n→∞} ( E N_n / sqrt(n!) )^(1/n)
     = b = exp((λ²−1)/2) Z(λ)
     ≈ 0.5975869785513.
```
In particular b<1. Equivalently the expected number is
```
E N_n = sqrt(n!) b^(n+o(n)) = sqrt(n!) exp(n log b+o(n)).
```
For every b<c<1 the bound E N_n=O(c^n sqrt(n!)) follows, proving Conjecture 17 and a strictly stronger all-n statement. We do not assert the bound O(b^n sqrt(n!)) itself, since an exp(o(n)) correction may be unbounded.

The source paper, B. Manthey and J. van Rhijn, *Counting locally optimal tours in the TSP*, MFCS 2025, LIPIcs 345, Article 73, DOI 10.4230/LIPIcs.MFCS.2025.73, arXiv:2410.18650, §5 Conjecture 17 states that E N_n=O(sqrt(n!)) for independent U[0,1] weights. Its §4 restricts the proved upper-bound construction to n=2^k+1 and obtains the exponential-factor upper bound with base 1.2098; its final discussion suggests an exponential factor with base below one but does not prove it. Our limit identifies that base.

## 2. Conditional formulation and exact chord dependency

Fix the tour in cyclic order 0,1,…,n−1, taking all indices modulo n. Its nth closing edge joins n−1 to 0. Let X_i be the weight of its ith edge {i,i+1}. The remaining edges, called chords, are independent U[0,1] weights Y_e, independent of the X_i.

For n≥5, the possible nontrivial 2-opt changes correspond exactly to unordered pairs {i,j} of disjoint tour edges: j is not i or i±1 modulo n. Removing these edges leaves two disjoint paths. The unique different reconnection making a Hamiltonian cycle adds the two chords {i,j}, {i+1,j+1}; the other nonoriginal pairing joins the endpoints of each path internally and does not make one tour. Thus a change improves exactly when
```
Y_{ {i,j} } + Y_{ {i+1,j+1} } < X_i+X_j.
```
The event of local optimality is the intersection of the complementary inequalities, including ties (continuous weights make ties irrelevant).

There is a useful exact structure not needed in the source's chord-disjoint construction. Index every chord by its unordered endpoint pair e={i,j}, and define
```
T(e)={i+1,j+1}.
```
This is a permutation of the chord set. Every bad move is indexed by a chord e and involves precisely Y_e and Y_{T(e)}. Every orbit of T has size n, except for diameter chords when n is even, which have orbit size n/2 (because a smaller power can fix an unordered pair only by swapping endpoints). For n≥5 all orbits have at least 3 chords. Conditional on tour weights, the events along one orbit are attached to consecutive pairs of independent variables in cyclic order; different orbits use disjoint variables. There are exactly n(n−3)/2 such moves.

For later use, whenever x_i≥0 let
```
P(x) = (1/2) Σ_{unordered disjoint tour-edge pairs {i,j}} (x_i+x_j)^2.
```
For n≥5, straightforward expansion over all unordered pairs and subtraction of the n adjacent pairs gives the exact identity
```
2P(x)=(n−2)Σ_i x_i²+(Σ_i x_i)^2−Σ_i (x_i+x_{i+1})².
```
Using Σ_i(x_i+x_{i+1})²≤4Σ_i x_i², and nonnegativity for the upper bound,
```
[(n−6)Σ x_i²+(Σ x_i)^2]/2 ≤ P(x)
 ≤ [(n−2)Σ x_i²+(Σ x_i)^2]/2.
```

## 3. An almost-lossless conditional upper bound

Fix an integer L≥2 and a small cutoff ε∈(0,1/2), to be sent to their limits only after n→∞. Given actual tour weights X_i, set x_i=min(X_i,ε). If the actual tour is 2-optimal, no move can improve even at these smaller tour weights. Thus its conditional probability is bounded above by the probability that none of the truncated bad events
```
B_e = {Y_e+Y_{T(e)} < x_i+x_j},   e={i,j}
```
occurs. For each threshold s=x_i+x_j≤2ε<1, the exact triangular uniform sum probability is
```
p_e=P(B_e | X)=s²/2.
```
Hence Σ_e p_e=P(x).

Partition each cyclic chord orbit of length m into disjoint consecutive blocks of at most L variables, using floor(m/L) full blocks and a final shorter block if needed. Retain only move tests whose two variables are in the same block and consecutive in its linear order, omitting tests across block boundaries (including the cyclic wrap). Exactly ceil(m/L) tests are omitted, with one omission if m≤L; all retained tests in different blocks depend on disjoint chord variables. Rotating this entire partition around the orbit makes every move equally likely to be omitted. The mean retained p-weight over the m rotations is therefore
```
(1−ceil(m/L)/m) Σ_{e in orbit} p_e.
```
For each orbit choose a rotation attaining at least that mean, which is possible deterministically conditional on the X_i because only finitely many choices exist (break ties by first rotation). Since m≥n/2,
```
Σ_{retained} p_e ≥ (1−1/L−2/n) Σ_all p_e.
```
This can be used as an upper bound on the actual conditional probability even though the chosen rotation depends on X, because X is fixed throughout that conditional calculation.

Within one retained block, any two distinct tests either have disjoint chord variables or share exactly one. For disjoint tests,
```
P(B_e∩B_f | X)=p_e p_f ≤2ε² min(p_e,p_f)≤ε²(p_e+p_f).
```
For overlapping tests, write the common variable V and the other independent uniforms U,W, with thresholds s≤t≤2ε (interchange labels if needed). The event U+V<s has probability p_e and implies V≤s. Conditional on U,V, the second event V+W<t has probability at most t≤2ε. Therefore
```
P(B_e∩B_f | X)≤2ε min(p_e,p_f)≤ε(p_e+p_f).
```
Each test has at most two overlapping neighbors within its linear block, and at most L other tests in total. Thus the sum of intersection probabilities over all pairs in a block is at most (2ε+L ε²) times the sum of its individual p_e. The first two terms of inclusion–exclusion (Bonferroni) give
```
P(at least one retained bad event in the block | X)
 ≥ (1−2ε−L ε²) Σ_block p_e.
```
Choose ε small enough that this coefficient is positive. The probability of no retained bad event in the block is at most the exponential of minus that lower bound (1−u≤e^(−u), with u≤1 automatically by the probability inequality). Multiply over independent blocks. We obtain
```
P(fixed tour is 2-optimal | X)
 ≤ exp(−κ_n P(x)),
κ_n=(1−2ε−L ε²)(1−1/L−2/n),
```
for all sufficiently large n at these fixed L,ε. This does NOT assume the original move tests are all independent. The grouping retains asymptotically an arbitrarily large fraction of their full negative exponent by taking L large, then ε small. The shared-variable intersections are lower order when tour edges are small, which is what the original independent-subfamily approach does not exploit.

## 4. Upper exponential asymptotic

Let p_n be the probability the fixed tour is 2-optimal. Fix L,ε as above, and any κ>0 satisfying
```
κ < (1−2ε−L ε²)(1−1/L).
```
Since κ_n→the right side, for all sufficiently large n we have κ_n(1−6/n)≥κ and κ_n≥κ. Put y_i=√n min(X_i,ε). The lower bound on P(x) in §2 and the conditional estimate imply
```
p_n ≤ E exp(−(κ/2)Σ_i y_i²−(κ/(2n))(Σ_i y_i)^2).
```
For any a≥0, the elementary square inequality
```
−(κ/(2n))(Σ y_i)^2 ≤ −κ a Σ y_i + nκ a²/2
```
follows from (Σ y_i−na)^2≥0. The y_i are independent (the atom created by truncation does not affect independence). Therefore
```
n^(n/2) p_n
 ≤ exp(nκ a²/2) [ √n E exp(−κ y_1²/2−κ a y_1) ]^n.
```
Evaluate the one-dimensional expectation exactly:
```
√n E exp(−κ y_1²/2−κ a y_1)
 = ∫_0^{ε√n} exp(−κ y²/2−κ a y)dy
 +√n(1−ε) exp(−κ n ε²/2−κ a ε√n).
```
For fixed ε>0 and κ>0 the second term tends to zero, while the first tends to its convergent infinite integral. Thus
```
limsup (1/n) log[n^(n/2) p_n]
 ≤ κ a²/2 + log ∫_0^∞ exp(−κ y²/2−κ a y)dy.
```
For every κ<1 arbitrarily near one, select fixed sufficiently large L and then fixed small ε, so the required strict inequality holds. Taking κ→1, dominated convergence (e.g. using κ≥1/2 and a≥0) yields for every fixed a≥0
```
limsup (1/n) log[n^(n/2) p_n] ≤ a²/2 + log Z(a).
```
This corrects for the entire tail of the tour-weight integral; in particular it does not condition on the unsupported assertion that all original tour weights must be small.

## 5. Matching lower exponential asymptotic

Now fix any B>0 and restrict actual tour weights to X_i∈[0,B/√n]; for n large, this lies inside [0,1] and all pair thresholds are at most 2B/√n<1. Conditional on these tour weights, the good events B_e^c (using the actual X) are coordinatewise increasing events in the independent chord variables. The product probability lower bound
```
P(no bad moves | X) ≥ Π_e (1−p_e)
```
is Harris's positive association for independent coordinates. For completeness, for any two increasing bounded functions of one real variable, their covariance is nonnegative by comparing two independent draws and taking half the product of their differences. The same result for finitely many independent coordinates follows by conditioning on all but the last and induction: conditional covariance is nonnegative and the conditional means are increasing functions of the remaining coordinates. Apply iteratively to products of good indicators (also increasing). No independence of overlapping good tests is assumed.

Here p_e=(X_i+X_j)^2/2≤2B²/n. For n large these are at most 1/2, and log(1−p)≥−p−2p². Since there are n(n−3)/2 moves, Σ p_e²≤2B⁴. Hence, uniformly on the restricted box,
```
P(no bad moves | X) ≥ exp(−P(X)−4B⁴).
```
Scale y=√n X, and use the upper bound on P(X) from §2, dropping the negative adjacent-pair correction and replacing (n−2)/n by 1. Integration on the restricted box gives
```
n^(n/2) p_n ≥ exp(−4B⁴) J_n(B),
J_n(B)=∫_{[0,B]^n} exp(−Σ_i y_i²/2−(Σ_i y_i)^2/(2n)) dy_1...dy_n.
```
For B>0 define Z_B(a)=∫_0^B exp(−y²/2−a y)dy and let m_B(a) be the mean of the probability density proportional to this integrand on [0,B]. The function m_B is continuous, positive, and strictly decreasing in a, because m_B'(a)=−Var_a(Y)<0. Thus there is a unique λ_B∈(0,B) with m_B(λ_B)=λ_B: at a=0 the mean is positive, at a=B it is strictly less than B.

Let Y_1,...,Y_n be iid with this truncated tilted density. Completion of the square gives the exact identity
```
J_n(B)=Z_B(λ_B)^n exp(nλ_B²/2)
       E exp(−n( (Σ_i Y_i)/n−λ_B)^2/2).
```
The final expectation has logarithm o(n). It is at most one; for each δ>0 the law of large numbers implies P(|sample mean−λ_B|≤δ)→1, so the expectation is at least exp(−nδ²/2)(1−o(1)). Divide its logarithm by n, take the lower limit, then δ→0. Therefore exactly
```
lim (1/n)log J_n(B)=log Z_B(λ_B)+λ_B²/2.
```
This proves the corresponding lower bound on liminf (1/n)log[n^(n/2)p_n], since B is fixed and 4B⁴/n→0.

For the untruncated integrals, m(a)=−Z'(a)/Z(a) is strictly decreasing (derivative minus the positive variance), m(0)=sqrt(2/π)>0, and m(a)≤m(0). There is a unique λ∈(0,m(0)) solving m(λ)=λ. The truncated means m_B converge uniformly to m on any fixed compact a interval by tail domination; also m_B(λ_B)≤m_B(0)≤m(0), since truncation to [0,B] can only decrease the mean. Hence the λ_B lie in [0,m(0)], every subsequential limit satisfies the unique equation, and λ_B→λ as B→∞. Dominated convergence gives Z_B(λ_B)→Z(λ). Taking B→∞ in the lower bounds and a=λ in the upper bound of §4 now gives the exact equality
```
lim (1/n) log[n^(n/2) p_n]=log Z(λ)+λ²/2.
```

## 6. Expected count and constant

For n≥3 there are exactly (n−1)!/2 undirected Hamiltonian cycles on n labeled vertices (start at vertex 0, then order the other vertices, identify reverse orientations). Symmetry of iid weights gives E N_n=((n−1)!/2) p_n. Stirling's estimate yields
```
(1/n)log[ ((n−1)!/2) n^(−n/2) / sqrt(n!) ] → −1/2.
```
Combining with the fixed-tour limit proves the asserted factor b.

Differentiate exp(−y²/2−λ y) in y and integrate from zero to infinity:
```
∫_0^∞ (y+λ) exp(−y²/2−λ y)dy=1.
```
The self-consistency condition m(λ)=λ gives 2λ Z(λ)=1. For the strict bound b<1 no numerical estimate is needed. The upper bound of §4 applies at a=0, so log Z(λ)+λ²/2≤log Z(0)=log sqrt(π/2). Hence b≤sqrt(π/(2e))<1, using π<4 and e>2. The exact limiting expression is stronger. For orientation, numerical quadrature and monotone bisection of m(a)−a give λ≈0.6120031809625, exp(λ²/2)Z(λ)≈0.9852543626310, and b≈0.5975869785513. Numerical values are not used in the proof.

The formula log E N_n = (1/2)log(n!)+nlog b+o(n) is the stated exact exponential factor, not an exact multiplicative constant. It justifies O(c^n sqrt(n!)) for every fixed b<c<1, since the logarithmic error is eventually smaller than n log(c/b). Finitely many small n are absorbed by the O-constant.

## 7. Scope and prior

Primary exact statement: Bodo Manthey and Jesse van Rhijn, *Counting locally optimal tours in the TSP*, MFCS 2025, LIPIcs 345, 73:1–73:16, https://doi.org/10.4230/LIPIcs.MFCS.2025.73, full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/html/LIPIcs.MFCS.2025.73/LIPIcs.MFCS.2025.73.html, arXiv:2410.18650. Section 4 introduces the conditional fixed-tour reduction, disjoint-chord tests, and proves the upper bound with base 1.2098 on n=2^k+1; Section 5 Conjecture 17 explicitly asks the O(sqrt(n!)) upper bound for the same iid uniform model and notes numerical suggestion of a factor c^n with c<1. The fixed-tour reduction, basic 2-change geometry, orthant/Gaussian viewpoint in that paper, and classical Harris/Bonferroni/Stirling are not new claims. The present proof uses all tests asymptotically via cyclic chord dependence, with matching product-association lower and tilted one-dimensional integral, identifying the exact exponential factor.

Internal repository exact-ID search 2410.18650 returned no existing packet. Conventional targeted indexed searches for the exact title/authors and conjecture expected 2-optimal tours returned original published paper, thesis and mirrors, no exact later proof. Direct WRS registry screen returned zero for exact source ID 2410.18650 and the title query `counting locally optimal tours TSP`; `2-optimal tours expected number` returned only unrelated travel-search record P008891. These are provisional negative search results, not a proof of novelty. Priority is provisional, not established by search silence. No claim of full multiplicative expansion, proof of Euclidean analogues, or analysis of local-search running time. A finite exact regression checker (included separately as `checker.js`) passed 2,400 chord orbits for n=5…100, 768 quadratic identities, and 211,200 exact weighted block-rotation averages. It also evaluates the display-only numerical constant. Finite regression is not the unrestricted proof.
