# Two-prisoner game: exact optimal joint-success law at every budget

**Review status:** Independently internally mathematically audited; original frozen SHA256 `050ddaf1f2cd16718f360433de6dfe412d296792c485bfbfbb0480293dacc956`. No external review or settled priority.

Companion to Lodato–Shekatkar–Wong Conjecture5.1 disproof, 26 December 2026. Primary arXiv:2012.13484v2 §2.1 asks for optimal winning probabilities for given number of prisoners, winners and attempts. Here n=w=2, all N≥2 and all integer budgets a∈[0,N]. This supersedes the earlier half-budget companion; it is the same research program, not an independent conjecture resolution. Conventional primary literature searches for exact two-prisoner empty-box optimum, Gál–Miltersen and Avis–Devroye–Iwama did not locate this exact all-budget result. General prisoner puzzle literature and their strategies are credited; priority remains provisional.

## 1. Exact theorem

For two distinct keys uniformly hidden in N boxes, the maximum probability that both prisoners find their respective key within a attempts over arbitrary lawful noncommunicating prearranged strategies is
\[
 \frac{1}{N(N-1)}
 \begin{cases}
  a^2+\binom a2,&2a\le N,\\
  a(N-1)-\binom{N-a}2,&2a\ge N.
 \end{cases}
\]
The two formulae agree at 2a=N. Strategies may depend adaptively on previously observed box contents, as permitted by source §2.1 footnote1 and §4.4. They may be randomized or deterministic. A single deterministic properly bounded plan attains the optimum SIMULTANEOUSLY for all budgets a, independent of budget.

If a/N→p∈[0,1], the limiting optimal both-win probability is
\[
 J(p)=\begin{cases}
 3p^2/2,&p\le1/2,\\
 p-(1-p)^2/2,&p\ge1/2.
 \end{cases}
\]
In particular at half budget it is 3/8, not random independent 1/4. Since individual marginal success is exactly a/N for no-repeat plans, the entire optimal winner count law is determined by J_N(a): both mass J_N, one mass 2a/N−2J_N, zero mass 1−2a/N+J_N. This is optimization of the probability of two winners and, under fixed maximal individual marginal, the probability of zero winners also increases; it is not optimization of probability at least one winner.

## 2. Deterministic search matrices

Condition on any shared or private external random seeds, independent of assignments, to reduce to deterministic plans. Repeated box queries can be skipped, internally simulating already known contents; the saved opportunities can be used to inspect unexamined boxes. This does not hurt individual or all-win probability. Thus suffices to bound no-repeat plans, completed if necessary until own key found. As before x,y are locations of keys1,2, x≠y; all N(N−1) ordered pairs equally likely. Let S_i denote success set of player i on ordered pairs and F_i its complement.

For a∈[1,N−1], let A and B be the first a boxes in the players' respective empty-history orders, i.e. hypothetical orders until any key observed. Complete these orders arbitrarily to full permutations, with their prefix unchanged. This extension does not change any argument. For fixed y, simulate player 1's policy with only key2 present, and no own key. This produces a complete a-query sequence without repetitions; inserting own key stops exactly when it is encountered, otherwise follows the sequence through a. If y∉A, simulation uses A, so success set x∈A and failure x∉A, x≠y. If y∈A at baseline rank r, simulation necessarily queries first r baseline boxes including y, followed by a−r remaining boxes. Her success set in this row among x≠y thus has size a−1, includes every earlier baseline position, and may remove some later baseline positions replacing them with equal number of outside-A positions. Failure set in row y∈A has size b=N−a and all its x are later than y in the full empty-history order. Player 2 has symmetric column-wise properties with B, x and y interchanged.

Individual total success count is a(N−1) for both players, as can be checked from the row cardinalities above (a rows of size a−1 plus N−a rows of size a). Their failure count is b(N−1). Equivalently, standard deferred decision gives hazard 1/(N−j) at any next unused box conditional on an unsuccessful history of j queries. These counts are independent of the chosen policy.

## 3. Small-budget upper (holds as bound for all a)

Let H=binom(a,2). The preceding row replacement description bounds the total additions of S1 relative to baseline x∈A over all rows by sum_{r=1}^a(a−r)=H. Likewise for S2 relative y∈B. Baseline both-success set C={(x,y):x∈A,y∈B,x≠y} has size a²−|A∩B|≤a². Define G1 as number of S1 additions outside A in rows y∈B; these force exactly G1 removed baseline pairs within C (each addition replaces a baseline success in that row). Define G2 analogously for S2 additions outside B in columns x∈A. Joint successes in C therefore number ≤|C|−max(G1,G2).

Joint successes outside C are partitioned into three categories: x∉A,y∈B, number ≤G1; x∈A,y∉B, number≤G2; x∉A,y∉B, number≤min(H−G1,H−G2)=H−max(G1,G2), since both must be added successes outside the counts G_i. Thus
\[
 |S_1\cap S_2|\le |C|+H+G1+G2-2\max(G1,G2)\le a^2+H.
\]
This proof only uses exact discrete counting and equal per-row or per-column replacement capacities.

## 4. Large-budget upper (when b=N−a≤a)

Put d=|A^c∩B^c| and D=A^c∩B^c. We lower bound |F1\F2|, i.e. ordered pairs where player 1 fails and player 2 succeeds. Since individual failure counts equal, |F1\F2|=|F2\F1|, and consequently joint-success count is a(N−1)−|F1\F2|.

First, on all rows y∈A^c, player 1 fails exactly when x∈A^c, x≠y. Thus any unordered pair of distinct positions from A^c generates two ordered P1-failure pairs. For their membership in F2, if at least one position is in B, at most one orientation can be a P2 failure:

- If both x,y∈B, when y occurs earlier than x in player 2's empty-history order, player 2 necessarily finds own key y before seeing key1 at x. Thus at most the reverse orientation can fail.
- If exactly one is in B, taking that member as y and the other as x puts the own key y in B while x is outside B, ensuring P2 success without ever seeing key1 first.
- If both are outside B, no such restriction; they lie in D.

Therefore on rows y∈A^c we have at least binom(b,2)−binom(d,2) ordered pairs in F1\F2.

Second, examine the last b members of B according to PLAYER 1's full empty-history permutation order (possible since b≤a), not according to player 2's B ordering. At most |B∩A^c|=b−d of these b positions are outside A, so at least d are within A∩B. For each such y∈A∩B, define r_B(y) as number of B positions strictly later than y in player 1's empty-history order. The last b members of B have r_B(y) distinct in {0,...,b−1}. Player 1 fails in exactly b positions x, all later than y in her order, so at most r_B(y) of her failures have x∈B. At least b−r_B(y) failures thus have x∈B^c, where player 2 certainly succeeds (because own y∈B and other x outside B). For the at least d selected y, quantities b−r_B(y) are distinct positive integers, their sum at least 1+...+d=binom(d+1,2). These rows lie in A, disjoint from first group's rows.

Combining,
\[
 |F1\setminus F2|\ge \binom b2-\binom d2+\binom{d+1}2
 =\binom b2+d\ge\binom b2.
\]
Consequently joint successes ≤a(N−1)−binom(b,2) as asserted. This also shows optimality may require A^c∩B^c empty unless b=0; we make no full strategy classification. The cases a=0 and a=N are trivial.

## 5. One universally attaining plan

Order all boxes numerically 1,...,N. Player 1 searches in increasing order until either relevant key is observed. If the observation is partner key2, immediately reverse direction by scanning boxes in decreasing order starting from N, excluding already visited boxes. Stop at own key. Player 2 searches in decreasing order; when partner key1 is encountered, switches to increasing order from 1, excluding visited boxes. This never repeats and so is properly bounded, no communication and not classical pointer following. No budget enters the rule.

For x<y, each initial scan sees own key before partner, so both succeed precisely when x≤a and y≥N−a+1. For x>y, initial scans encounter partner first if their budgets suffice; if both ultimately succeed, each must switch. Player 1 opens y ascending boxes then N−x+1 descending boxes, total N−(x−y)+1. Player 2 opens N−x+1 descending boxes then y ascending boxes, identical total. There is no overlap between initial and final segments on these inputs x>y; partner first occurs before own, and both segment counts individually at most total. Thus both succeed precisely when x−y≥N−a+1. These cases exhaust distinct pairs, with the second case count binom(a,2) (sum N−k over k=N−a+1,...,N−1).

For 2a≤N the first case count is a² (disjoint initial ranges with x<y). For 2a≥N the two initial ranges intersect in c=2a−N positions. Out of a² raw ordered pairs in their product, those not satisfying x<y consist of the c diagonal pairs and binom(c,2) reversed pairs in the intersection; hence count a²−binom(c+1,2). Adding binom(a,2) and substituting c=2a−N=a−b gives a(N−1)−binom(b,2) by elementary algebra. This attains both upper bounds. The same plan even works for the endpoint budgets a=0,N.

Internal sanity check before freeze: modeled maximum intersection of the two failure matrices for given baseline permutations as bipartite integral max flow (row capacities b or b−1, column capacities b or b−1; edge allowed only when both failure conditions possible). Exhaustive enumeration of every relative permutation for N=3,...,8 and every increasing majority budget a yielded the exact count b(N−1)−binom(b,2) for maximal intersection. This numerical check is supplementary only; the proof above is independent.

## 6. Stronger original sparse distance obstruction

For this universally optimal proper strategy and n=2, the exact both-win excess Δ_N(a)=J_N(a)−(a/N)^2 is nonnegative, since it is at least random joint success (strict at all interior a). Individual marginals exact, so the l1 difference of three winner probabilities from Bin(2,a/N) is 4Δ_N. Uniform convergence J_N(a)→J(a/N) follows from explicit quadratic formula with O(1/N) error. Therefore the exact source normalized metric has the full limit
\[
 \lim_{N\to\infty}\epsilon_{S,RS}^{2,N}
 =\frac43\int_0^1[J(p)-p^2]\,dp
 =\frac43\left(\int_0^{1/2}\frac{p^2}{2}\,dp+
    \int_{1/2}^1\left[p-\frac{(1-p)^2}{2}-p^2\right]dp\right)
 =\frac19.
\]
The two integrals equal 1/48 and 1/16 respectively. This is a fixed strategy family (opposite full orders and switch direction), not varying the search plan with the budget.

The original Conj5.1 sparse Eq5.20 is therefore false by a substantial fixed metric separation. The dense normalization issue and corrected average-TV counterexamples for growing sparse teams remain as established in the main note. No claim to optimize all possible winner objectives, all normalized-distance extrema, or the n≥3 game. This is an exact additional answer to source's general optimal-winner question for n=w=2, fully all N and budgets, and supersedes the earlier half-budget scope.
