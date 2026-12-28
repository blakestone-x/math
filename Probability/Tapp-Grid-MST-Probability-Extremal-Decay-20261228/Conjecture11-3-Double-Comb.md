# Tapp Conjecture 11.3 is false: square-grid spanning trees with exact least decay base and nonzero finite scaled log-passing-time variance

Two independent mathematical/source audits passed, 28 December 2026 UTC; direct WRS/Diderot and conventional source/alias screening found no matching resolution, priority and external review provisional. This is a literal counterexample to the conjecture under all three assumptions, with **both** the true decay base and the variance limit finite and defined. It is not merely criticism of extrapolating a Gaussian CLT to large deviations. A subsequence of actual square grid sizes is used, which the original source expressly allows.

## 1. Source and precise statement

Kristopher Tapp, *On the minimum spanning tree distribution in grids*, European Journal of Combinatorics 133 (March 2026), 104325, DOI 10.1016/j.ejc.2025.104325, arXiv:2401.17947v3 (December 17, 2025) https://arxiv.org/html/2401.17947v3 . Direct §6 Definitions6.1–6.4 lines196–217:
- bounded means average degree in the branch–chord incidence bipartite graph divided by the square grid vertex count n² tends to zero;
- convergent means each fixed chord-degree proportion p_n(d) converges to p_inf(d). Associated f(x)=1+x−sum_{d>=3}p_inf(d)(1−x)^d; its geometric mean is fbar=exp(int_0^1 log f(x)dx);
- neighbor-independent means the fraction of ordered chord pairs with overlapping tree paths tends to zero.

Source Definition9.1 lines332–338: A(T)=(product_{i=1}^M P_i(alpha)/M)^{1/M}, with alpha a uniform permutation of M=n²−1 tree edges and P_i=i + number of chords having at least one branch in the first i elements of alpha. Let X=log A(T)=M^−1 sum_i log(P_i/M). Conjecture11.3, lines534–540, asserts Q(F)=exp(lim_{n→infinity} n² Var(X_n)/2)/(e fbar) for bounded, convergent, neighbor-independent families. The use of actual side n in this formula is confirmed by the source sketch M=n²−1. Original footnote1 on first page explicitly extends definitions/results to families indexed by an infinite subset of side lengths, such as the source's fractal family. PDF direct https://arxiv.org/pdf/2401.17947v3 . This is important for selecting a convergent subsequence of bounded positive scaled variances below.

## 2. Construction and theorem

Let L→infinity through positive integers L>=8, take grid side n=L², vertex count V=n²=L^4, branch count M=V−1, chord count N=(n−1)². Tile the grid into k=L² disjoint L×L blocks.

Within each block [L]×[L] use x as column and y as row (top y=1). Include:
1. every horizontal edge of top row y=1, a path of L−1 edges called the trunk;
2. all vertical edges in columns x=1 and x=L, called left and right spines;
3. for each row y=2,...,L, every horizontal edge within columns 2,...,L−1, together with exactly one attachment: if y is odd, include (1,y)–(2,y), attaching the row to left spine; if y is even, include (L−1,y)–(L,y), attaching to right spine.

The two combs plus joining trunk form a spanning tree of a block: the combs attach each core row to exactly one spine, and the top path joins distinct spine endpoints with all its internal vertices outside the combs. Join the blocks by one original grid edge per edge of any fixed spanning tree of their connected quotient L×L grid. This gives a spanning tree T_L of G(n). One explicit quotient choice is the tree of all horizontal quotient edges plus all vertical quotient edges in its first column; for horizontal seam between adjacent blocks choose an edge on the top row of those blocks, for vertical seam in the first block column choose the leftmost edge. All local tree paths stay within their block because the local tree is a connected subtree of the global tree.

Call a **core chord** a vertical grid edge (x,y)–(x,y+1) within a single block with x=2,...,L−1 and y=2,...,L−1. These are not in the tree, and there are exactly (L−2)² per block. Each core chord has endpoints in opposite combs, so its unique tree path contains every edge of that block's trunk. Its length p_c is at least L−1 (trunk length), at most 5L (two horizontal row segments, two vertical spine segments and the trunk). Every noncore chord belongs to the exceptional set of size
 N−k(L−2)² = 4L³−6L²+1 = O(V/L).
Likewise the number of tree vertices with degree !=2 is O(k L)=O(V/L): the core horizontal rows have no branching internally, at most one free end each, spines have O(L) vertices, the trunk interior has degree two, and interblock tree edges add at most 2(k−1) exceptional vertices to these counts.

Theorem: the family T_L has Q=1/4, f(x)=1+x, and satisfies the three source conditions. Moreover there are absolute constants 0<c<C<infinity such that, for all sufficiently large L,
        c <= V Var(X(T_L)) <= C.                         (2.1)
Consequently there is an infinite subsequence L_j→infinity along which the scaled variance converges to v in (0,infinity). The corresponding source family on sides n_j=L_j² has true Q=1/4 but the conjecture's right side is exp(v/2)/4>1/4. Thus the conjecture is false even if one insists that the variance limit exists as a finite real. The proof does not rely on the conjecture's failure to assert existence.

## 3. Exact hypotheses and true decay base

In the terminology of the source, the average degree in the incidence bipartite graph is twice the sum of tree path lengths over all chords divided by M+N. Core chords have length <=5L, and all exceptional chords have length <=M. Thus average degree <=C(L+V/L), which divided by V tends to zero. For each fixed d the fraction of chords with length d tends to zero, since core paths have lengths >=L−1 and exceptional chords are O(V/L). Hence convergent, p_inf(d)=0 for all d, f(x)=1+x, e fbar=4 (int_0^1 log(1+x)dx=2log2−1). For neighbor-independence: core paths in distinct blocks have no tree branch in common, so the number of overlapping ordered chord pairs is at most k(L−2)^4 + 2N O(V/L). Divide by N²≈V², obtaining O(1/k)+O(1/L)→0. The actual overlap among exceptional chords or within a block is unrestricted.

The already independently audited companion 12811 B Tapp-MinimumSpanningTreeDistribution-Grids-Question111-Full-DoubleSpiral-Centipede-Exact-GlobalMinimumDecayBase-OneQuarter-AllSparseBranchingLongCycleFamilies-Hall-TriangularBlocks-Review-20261229.md proves that every grid spanning-tree family with o(V) anomalous-degree vertices and o(V) fixed-bounded-length chords has Q=1/4. Both conditions verified above, so this applies. For self-containedness the short proof is reproduced here, explicitly crediting that antecedent and Tapp's source cut inequality. For any i-tree-branch subset S, deleting it gives i+1 components with at least four boundary edges each in Z². Summing boundary counts yields 4(i+1) <=2(i+|N(S)|)+4n, where N(S) is the set of chords whose path uses S. Add 2n−2 dummy chord vertices adjacent to all branches; Hall's theorem matches every chord to its distinct tree branch on its path. 

Partition the tree into r=o(V) maximal degree-two-interior paths, then into blocks of at most K consecutive edges, ≤M/K+r blocks. For fixed K retain matched chords of tree path length >2K, missing only o(V). Each such chord's path extends to one end of its assigned block (otherwise both endpoints lie in that path block, no internal exit, path length ≤K). Split matched chord-branch pairs in each block into at most two direction groups, ordering by assigned edge position. A group of m pairs has triangular necessary MST rank inequalities: for each chord, all earlier branches in its direction group precede it in weight (or reverse order). Independent consecutive packets of L0 pairs in group give at least m/L0−2 independent inequalities of the form all L0 branch weights of one packet < all L0 chord weights of the next, each with probability 1/binom(2L0,L0). Disjoint variables hold over all groups because the matching is exact. Consequently −log Prob(T)/V has liminf >=a/L0−4a/K for fixed L0,K (a=log binom(2L0,L0)), using retained count N−o(V)≈V. Take K→infinity then L0→infinity to obtain log4. Universal lower probability 1/binom(M+N,M) follows by placing every branch before every chord. Thus the exact base is 1/4. Here these weights describe the MST law; below X concerns a different but independent mathematical representation of a uniform permutation of *only* branches, as defined by the source.

## 4. Model for the passing-time log and moving one branch

Assign independent Uniform[0,1] auxiliary marks U_e to all M branches and order them increasingly. This is exactly the uniform random permutation alpha in the source. A chord is called discovered by prefix i if some branch on its path occurs among the first i marks. Write C_i for discovered chord set, P_i=i+|C_i|. Always i<=P_i<=M+N<2M. Thus X=M^−1 sum log(P_i/M) is square integrable; absolute differences between two permutations are at most log(2M).

Consider two permutations agreeing on all marks except one branch e, whose mark is moved to an earlier position J from a later position J'>=J. Let superscripts lo,hi denote early/late. The ordering of other branches is unchanged. For indices i in [J,J'−1], the new prefix equals the old first i−1 branches plus e, and the old i-th branch e_i is displaced; outside that index interval the discovered sets are unchanged. Define A_i=|C_i^lo minus C_i^hi| (gained chords), B_i=|C_i^hi minus C_i^lo| (lost chords). Two elementary facts:
(i) a gain requires e on that chord's path and no branch of that path in the old prefix;
(ii) a loss requires e_i to be the only path branch in the old prefix, hence i is exactly that chord's earliest old branch rank. Each chord is lost for at most one index i, giving sum_i B_i<=N. 
Also P_i^lo>=P_{i−1}^hi+1 because all old first i−1 branches remain. Here P_0=0. Hence the aggregate possible negative change satisfies
 X^lo−X^hi >= (1/M) sum_{i=J}^{J'−1} log[(P_{i−1}^hi+1)/(P_i^hi+1)]
 >= −(1/M) log[(2M+1)/J],                                    (4.1)
where numerator of telescoped ratio P_{J−1}^hi+1>=J. This bound is deterministic; when J'=J change is zero. These facts use prefix comparison, not independent passing times.

## 5. Positive lower bound on scaled variance by independent trunk projections

Fix a particular block b with trunk S_b of L−1 distinct tree edges. Define two conditioning events referring only to these independent marks:
E_lo: exactly one mark lies in (1/L,2/L), all other trunk marks >4/L;
E_hi: exactly one mark lies in (3/L,4/L), all other trunk marks >4/L.
Each has probability p_L=(L−1)/L * (1−4/L)^{L−2}→e^−4>0. They are disjoint. Couple their corresponding conditional branch configurations by choosing the single special edge uniformly from S_b, all other trunk marks iid uniform on (4/L,1], all marks outside S_b as the original independent uniforms, and giving the special edge independently a mark in the designated lower or higher interval. Thus the two conditional laws have exactly their required distributions and differ by moving one branch e earlier. Let Delta=X^lo−X^hi.

At every affected prefix index in this coupling, every other mark <1/(2L) is included in both prefixes because the moving edge's earlier mark is >=1/L. Each other block whose trunk minimum is below 1/(2L) then has all of its (L−2)² core chords discovered in both prefixes. The number of such other blocks is binomial(k−1, 1−(1−1/(2L))^{L−1}) with success probability bounded below by an absolute positive constant. With probability >=1−exp(−c k), at least c k other blocks activate, so every affected index has i+|C_i^lo cap C_i^hi|>=c M. This is a property of the common unchanged marks, including in the conditional coupling.

Let Z count occurrences of marks outside S_b in (2/L,3/L). This is binomial(M−(L−1),1/L), so P(Z<c M/L)<=exp(−c M/L). Each such edge has some old (high) rank i for which the special high mark is not yet included and its low mark would be included, thus i is affected. Let K_b count core chords of block b whose **nontrunk** path edges all have marks >3/L. Each core path contains the full trunk, and at most 5L other edges. Their marks are independent unconditioned uniforms, so
 E K_b >= (L−2)²(1−3/L)^{5L} >= c L²
for all sufficiently large L. No independence between different chord indicators is assumed. In the high configuration, at every listed rank i (mark in (2/L,3/L)), none of the edges of any such K_b path lies in the prefix (the entire trunk's high marks >3/L). In the low configuration its moving edge belongs to the prefix, so A_i>=K_b. Hence total gains over affected i at least Z K_b.

Write G for the simultaneous two good-count events (many activated other blocks, many intermediate ranks). It has P(G^c)<=exp(−c k)+exp(−c M/L)<=2exp(−c' k). On G put D_i=i+|C_i^lo cap C_i^hi|>=cM. For every affected i,
 log(P_i^lo/P_i^hi)=log(1+A_i/D_i)−log(1+B_i/D_i)
 >= A_i/(D_i+A_i)−B_i/D_i >= A_i/(2M)−B_i/(c M).
So
 Delta >= Z K_b/(2 M²)−N/(c M²) on G.
Take expectations: E[K_b 1_G]>=E K_b−L²P(G^c)>=cL², and Z≥cM/L on G. Since |Delta|<=log(2M) always and N<M,
 E Delta >= c L/M−C/M−log(2M) P(G^c) >= c' L/M.
All constants uniform in b and no covariance between gains assumed. This proves
 E(X|E_lo)−E(X|E_hi) >= c' L/M.                            (5.1)

Now for each block b let Z_b=(U_e:e∈S_b). The Z_b are independent. Put H_b=E[X|Z_b]−EX. The centered H_b are orthogonal in L² and E[(X−EX)H_b]=E H_b², so expanding squared norm yields Var(X)>=sum_b Var(E[X|Z_b]). For a random variable H and independent copy H', Var(H)=1/2 E(H−H')². Restrict to pairs E_lo×E_hi and reverse, then conditional Jensen yields Var(E[X|Z_b])>=p_L² (E[X|E_lo]−E[X|E_hi])²>=c L²/M². Summing k blocks, kL²=V≈M, gives Var(X)>=c/M and thus a strict positive liminf of V Var(X). This lower bound already refutes the formula whenever a finite variance limit exists. Next prove finite uniform upper to obtain such a subsequence unconditionally.

## 6. Uniform upper bound on scaled variance: Efron–Stein and path-length incidence

The only purpose of this upper bound is to ensure the counterexample can be taken with a finite variance limit, not just a potentially infinite or undefined one.

Resample one auxiliary branch mark U_e independently, obtaining X^{(e)}. The Efron–Stein inequality gives
 Var(X) <= (1/2) sum_e E[(X−X^{(e)})²].                     (6.1)
We show the latter sum is O(1/M). Denote M=L^4−1, k=L² throughout. Let J=min(old,new insertion ranks of e in the permutation of M labels), J'=max. The common ordering of the other M−1 labels is a uniform permutation beta. It is independent of J,J': the ranks depend only on the ordered mark values of the others and the two independent values of the moving branch, not on the permutation of their labels. Both individual insertion ranks are uniform on {1,...,M}, so P(J=j)<=2/M, regardless of their dependence. By (4.1) the negative part of the early-minus-late change has L² norm O(1/M), since
 E log²[(2M+1)/J] <= (2/M)sum_{j=1}^M log²[(2M+1)/j] <= C
(the Riemann sum is bounded by a constant multiple of int_0^1 log²(3/x)dx). Sum over all e gives O(1/M) for this contribution to (6.1). 

### 6.1. High probability lower denominator for both permutations
Choose a fixed sufficiently large constant A0 and let i0=ceil(A0 L log M). For any uniform branch permutation and i>=i0, take mark threshold t=i/(2M). The number of marks <=t is binomial(M,t) of mean i/2, so probability >i is <=exp(−ci). If it is <=i, all marks <=t lie in the first i positions. Each block independently has trunk minimum <=t with probability 1−(1−t)^{L−1}>=c min(L i/M,1), by 1−x<=exp(−x) and the elementary lower bound 1−exp(−u)>=c min(u,1). Expected count among k blocks >=c min(i/L,k), using V=kL²≈M. Multiplicative Chernoff then gives probability <=exp(−c min(i/L,k)) of less than half this expectation. In the good case those activated blocks contribute at least (L−2)² core chords each to P_i. Therefore
    P_i >= c min(L i,M)  simultaneously for all i>=i0          (6.2)
except probability M^−10 for sufficiently large A0 (union over at most M integer i, with k>>log M). Constants can be chosen absolute. Both old and resampled permutations are marginally uniform; take their joint good event of probability >=1−2M^−10. This does not require their independence. On the complement absolute change <=log(2M), so its summed squared contribution over M branches is negligible O(M^−9 log² M).

For affected indices i<i0, the positive log increase is at most log(2M/J). Thus their cumulative positive contribution to X is bounded by
 U_early= (i0/M) log(2M/J) 1_{J<=i0}.
Using P(J=j)<=2/M gives E U_early²<= C i0³ log² M/M³ for each e. Summing M branches gives O(i0³ log² M/M²)=O(L³ log^5 M/M²)=o(1/M), since M≈L^4. No delicate estimate at very first prefixes needed.

### 6.2. Individual chord influence bound on indices i>=i0
For the positive part of the remaining increase use log(P_i^lo/P_i^hi)<=A_i/P_i^hi when positive (negative terms may be dropped) and (6.2). Fix a chord c whose fundamental path contains e and has p=p_c>=3 branches (all non-tree edges in simple bipartite grid have paths odd length at least three). Let R be the earliest rank in beta of its other p−1 path branches. Since beta uniform, their positions form a uniformly random (p−1)-subset of {1,...,M−1}; R is independent of J. Its moments satisfy E R^q <= C_q (M/p)^q for fixed q>0. Indeed, without replacement the probability that all p−1 positions miss the first r−1 positions is at most (1−(r−1)/(M−1))^{p−1} <=exp(−(p−1)(r−1)/(M−1)); integrate/sum this exponential tail and use M/p>=1. A chord gain at affected index i requires i<R, because the late prefix is the first i labels of beta. Therefore its contribution is bounded by a constant times
 W_{e,c}= (1/M) sum_{i=J}^{R−1} 1/min(Li,M),
empty sum if J>=R (we enlarge to all indices here). No independence across chord paths needed.

Since 1/min(Li,M)<=1/(Li)+1/M, this quantity is at most
 (1/(ML)) sum_{i=J}^{R−1}1/i + (R/M²)1_{J<R}.
For fixed R=r, using J independent and point masses <=2/M,
 E[(sum_{i=J}^{r−1}1/i)^2 1_{J<r}|R=r]
 <= (2/M) sum_{j=1}^{r−1}(1+log(r/j))² <= Cr/M.
The last bound follows by integrating the monotone decreasing square-log function on x=j/r in (0,1] (its integral is finite). Likewise E[R² 1_{J<R}]<= (2/M) E R³. Using the moment bounds gives the crucial uniform estimate
       ||W_{e,c}||_2 <= (C/M)[1/(L sqrt p)+1/p^{3/2}].       (6.3)
This estimate depends neither on whole-tree geometry nor on the chord overlap. On good event positive late-index change of X is bounded by a fixed constant times the sum of W_{e,c} over chord paths containing e. 

We bound the square-sum over e of the L² norms of these per-edge sums using Minkowski's inequality, first over chords, then over three classes below. For clarity if F_e is a family of random variables indexed by e, use aggregate norm (sum_e ||F_e||_2²)^{1/2}; triangle inequality is simply Minkowski on the disjoint union of the respective product probability spaces. No independence of chord gain events is needed.

### 6.3. Core long chords
For core chords p between L−1 and 5L, (6.3) <=C/(M L^{3/2}). Let a_e count core chord paths containing a tree branch e. Each such path stays in one block, so a_e<= (L−2)²<=L² and sum_e a_e=sum_core p_c=O(M L). Hence sum_e a_e²<=L² sum_e a_e=O(M L³). It follows that
 sum_e ||sum_{core c containing e} W_{e,c}||_2²
 <= C/(M² L³) sum_e a_e² = O(1/M).
This includes trunk and spine branches, which may lie in a positive fraction of their block's core paths; the estimate handles these strong correlations.

### 6.4. Other long chords
Let S_long denote noncore chords with p_c>=L/2, count s_long=O(M/L). For these, (6.3)<=C/(M L sqrt p_c). Cauchy–Schwarz over at most s_long chords at each e gives
 sum_e (sum_{c∈S_long:e∈P_c} p_c^−1/2)^2
 <= s_long sum_e sum_{c∈S_long:e∈P_c} p_c^−1
 = s_long².
Indeed each chord contributes over exactly p_c branches. Thus aggregate squared L² contribution <= C s_long²/(M² L²)=O(L^−4)=O(1/M), because M=L^4−1. No assumption on the lengths or overlaps of interblock chord paths, which can be large; this inequality is the reason for the chosen block-number scale.

### 6.5. Short noncore chords
Partition the remaining chords p_c<L/2 by dyadic lengths r<=p_c<2r, r=2^j. For one group S_r count s_r, (6.3)<=C/(M r^{3/2}). Fix a branch e. Any chord of length <2r whose tree path contains e has an endpoint within lattice graph distance <=2r of an endpoint of e; in Z² only O(r²) vertices, each incident to at most four grid edges. Thus the number a_e(r) of such chord paths through e is O(r²), regardless of block structure. Also sum_e a_e(r)=sum_{c∈S_r}p_c<=2r s_r. Consequently sum_e a_e(r)²<=C r³ s_r, and the aggregate squared L² contribution of this dyadic group is <=C s_r/M². There are O(log L) groups and sum_r s_r=O(M/L) (all short chords are noncore). Sum their aggregate norms by Minkowski and Cauchy–Schwarz:
 (sum_e ||sum_{short c containing e} W_{e,c}||_2²)^{1/2}
 <= (C/M) sum_r sqrt(s_r)
 <= C sqrt(log L/(M L)) = o(M^−1/2).

### 6.6. Conclusion of upper bound
For each e, |X−X^{(e)}| is bounded by its deterministic negative-shift bound plus the positive contribution; on good event the latter is dominated by early-index bound and the sum of W above, on bad event simply use log(2M). Apply aggregate Minkowski to all terms. Negative shift, core long and other long contributions are O(M^−1/2) in aggregate norm; early, bad and short contributions o(M^−1/2). Thus sum_e E[(X−X^{(e)})²]=O(1/M). Efron–Stein proves Var(X)<=C/M, completing (2.1). The argument is on the uniform branch permutation in the actual source, not on independent chord discovery times.

## 7. Literal disproof with finite variance limit

By (2.1), compactness of [c,C] yields a subsequence of integers L_j→infinity with n_j² Var(X(T_{L_j}))→v in [c,C]. Each T_{L_j} is a tree of the actual square grid of side n_j=L_j², and all source hypotheses hold with f(x)=1+x, e fbar=4 and true Q=1/4. By source footnote1 this infinite side subset is admissible, and variance normalization uses actual grid side n_j, not subfamily index j. Conjecture11.3 then predicts Q=e^{v/2}/4>1/4, contradiction. No appeal to divergent variance or nonexistent limit. No numerical value or uniqueness of v claimed; any convergent subsequence of scaled variances gives a counterexample. No CLT assertion is needed or made.

## 8. Reproducibility and prior
Independent finite construction check enumerated grid and explicit quotient comb for L=3,4,5,6,7 (V=81,256,625,1296,2401). In each case global tree edge count V−1 and connectedness checked by DFS; every one of total k(L−2)² core chord paths verified to contain its full assigned trunk. Core path-length min/max pairs respectively (7,7),(9,11),(11,15),(13,19),(15,23), all within asserted [L−1,5L]. Noncore counts 55,161,351,649,1079 match exact 4L³−6L²+1. These finite checks are corroboration only, not used in the proof.

Primary source arXiv v3 HTML Definition9.1 and §§6,11 direct, final journal source DOI and Eq via ScienceDirect direct https://www.sciencedirect.com/science/article/pii/S0195669825002185 . MathDB exact conjecture https://mathdb.com/p/361673/the-asymptotic-jensen-gap-formula-for-neighbor-independent-s lists zero solutions in the live view, not a guarantee of unsolved status. Conventional exact searches for Tapp Conjecture11.3/Jensen-gap/variance/neighbor-independent spanning-tree families returned source and MathDB entry, no exact counterexample. Earlier source-ID gate for Q11.1 (WRS live exact ID zero, adjacent unrelated double spiral) is insufficient by itself for this separate conjecture; direct broad specialist gate requested from Prior lane. Explicit Tapp source cut inequality and existing Hall-triangular block theorem antecedent credited in Section3; standard Chernoff, Efron–Stein, orthogonal conditional expectation all classical.

Claim boundaries: full negative answer to the literal variance formula in source Conjecture11.3, with actual bounded convergent neighbor-independent square-grid family and finite positive variance limit along admissible infinite side subsequence. Does not refute source's established lower bound Theorem6.5, which is sharp for this example. Does not claim full asymptotic passing-time CLT, typical variance formula for centipede/fractal, explicit global maximal grid probability, automatic finiteness of variance limit for all families, or numerical computation of v.


[Energy audit](Audit-Conjecture11-3-Energy.md) · [Geometry audit](Audit-Conjecture11-3-Geometry.md).
