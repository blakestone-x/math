# Exact optimal joint success for two prisoners with at most half the boxes

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `82a5e05cfd361835d5f67c5476d0fd2024c7106c7e5a36720ad4d6893ab01c9f`. No external review or settled priority.

Companion to the 26 December 2026 Lodato–Shekatkar–Wong Conjecture5.1 proof. Primary arXiv:2012.13484v2 §2.1 asks for optimal strategy for at least w prisoners with a attempts. Here n=w=2 and all N≥2, integer 1≤a≤N/2. This gives the exact unconstrained optimal value in the two-prisoner case, over all adaptive proper plans, not a claim for more prisoners. Prior conventional search on two-prisoner empty-box optimum/Gál–Miltersen found general puzzle literature but no direct precise value theorem; priority provisional.

**Theorem.** For two keys in uniformly distinct positions among N boxes, the maximum chance that both prisoners find their own key by a attempts, over all prearranged noncommunicating strategies (possibly randomized, adaptive, properly bounded), is
\[
 \frac{3a^2-a}{2N(N-1)}\qquad(1\le a\le N/2).
\]
This improves the independent random benchmark (a/N)^2 for every allowed a, and in the limit a/N→p∈(0,1/2] the optimum is 3p²/2. At p=1/2 the optimum is 3/8, as opposed to random 1/4. The same fixed strategy simultaneously realizes the optimum for every a≤N/2.

**Proof upper.** One may condition on any prearranged randomness, since the maximum of a success probability over deterministic plans bounds all mixtures. If any candidate repeats a previously searched box, it can skip repeats, internally simulate the already known observation, and use the saved opportunities to query unexamined boxes; this never hurts either individual success. Thus it suffices to bound no-repeat plans. They may be completed to full searches, so properly bounded.

Let x,y be the respective positions of keys1,2, with x≠y. For P1, consider her deterministic first a boxes along the all-empty history, i.e. the history before seeing either key. These form an ordered set A of size a; define B for P2 likewise. Such hypothetical histories are well-defined up to a≤N−1; in the corner N=2,a=1 no issue. Under the given empty history, if the first a positions are exhausted without either key (possible whenever a≤N−2), nothing about extension matters. Let S1,S2 be the sets of ordered distinct pairs (x,y) for which each succeeds under its actual adaptive policy.

For every fixed y, simulate P1's search with only key2 physically present and assume she has not found own key; follow a distinct-box plan through a queries. If y∉A, her query set is A and own key success iff x∈A. If y∈A at baseline rank r, the search necessarily queries the first r baseline boxes (including y), then may choose any a−r remaining boxes. Hence the actual success set in that row has exactly a−1 positions x≠y, includes every baseline position before y, and differs from baseline A\{y} only by removing some positions after y and adding equally many outside A. This count argument uses insertion of key1: until its actual observation, the single-key simulation agrees with two-key search. Denote the row-wise replacements as removals and additions. Across ALL rows y, the number of additions for P1 is at most
\[
 H=\sum_{r=1}^a(a-r)=a(a-1)/2.
\]
The analogous statement for P2 applies column-wise, with x∈B at a rank and additions outside B.

The baseline joint-success set C={(x,y):x∈A,y∈B,x≠y} has cardinality a²−|A∩B|≤a². Denote by G1 the number of P1 added success pairs outside its baseline, with y∈B. These pairs can only arise from substitutions in rows y∈B; each such substitution removes one baseline pair lying in C. Thus exactly G1 distinct pairs of C are removed from P1's success set. Likewise G2 P2 additions in columns x∈A remove exactly G2 distinct pairs of C. Consequently joint successes remaining in C number at most |C|−max(G1,G2), since either removal is fatal.

For a joint success outside C with x∉A,y∈B, P1 must have an added success within the count G1; there are at most G1 such pairs. The symmetric case x∈A,y∉B contributes at most G2. If x∉A and y∉B, both prisoners must have added successes not counted in G1 or G2, so there are at most min(H−G1,H−G2)=H−max(G1,G2) such ordered pairs. Every pair outside C with x≠y lies in exactly one of these three categories. Summing bounds gives
\[
 |S1\cap S2|\le |C|+H+G1+G2-2\max(G1,G2)\le a^2+H.
\]
This is an exact finite counting proof, not an independence approximation. The argument in fact gives the same upper bound for all a<N, though we only assert sharpness in the stated range.

**Attainment.** Let M=floor(N/2). Choose disjoint ordered blocks A0=(u_1,...,u_M), B0=(v_1,...,v_M) of boxes. P1 scans A0 in order until finding either relevant key. If own, stop. If partner key2, immediately switch to B0 and scan from its beginning. If still unsuccessful after the selected block finishes, continue through all unused boxes. P2 symmetrically scans B0 and switches to A0 on finding key1. All paths are no-repeat. The same fixed rule for any budget a≤M has the baseline all-win pairs x=u_i,y=v_j for i,j≤a, giving a². Both switching also succeeds precisely when x=v_j,y=u_i and i+j≤a; there are H such ordered pairs, disjoint from baseline. No other joint success is needed for equality because the upper bound is a²+H; in fact these are exhaustive. Divide by N(N−1) to obtain theorem. All randomness solely uniform hidden locations. This strategy differs from classical pointer following.

In particular on each relative budget p∈(0,1/2), fixed n=2, individual marginals p_N=a/N exactly as in main note; hence source Eq5.16 absolute probability difference is 4 times the positive excess of joint success over p_N². The optimal plan just constructed gives a stronger explicit lower obstruction: along even N, for a=1,...,N/2, difference tends p²/2 at p fixed, and
\[
 \liminf_{N\to\infty}\epsilon^{2,N}_{S,RS}
 \ge \frac43\int_0^{1/2}\frac{p^2}{2}\,dp=\frac1{36}.
\]
Thus the source sparse disproof is robust, not due to choosing an isolated relative budget. We deliberately leave the exact optimum for a>N/2 (beyond the automatic bound a²+H and marginal bound a/N), and all-team n≥3 optimum open here. The original candidate proof's conjecture classification is unchanged; this is a strengthened sharp optimization companion, not a second independent conjecture resolution.
