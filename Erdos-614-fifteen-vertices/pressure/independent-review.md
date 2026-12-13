# Independent review of twelve-cycle failures and subgraph pressure

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking error in the [three proposed theorems](../Erdos-614-fifteen-vertices/pressure/README.md). The lower bound is for the fraction of twelve-cycles containing a nongood arc. That event does not require two designated neighbors to coincide. The bound tends to zero, and the subgraph extraction needed for a fixed linear saving remains unproved. The project interval stays at $[2/5,11/20]$.

I compared the cited inputs with [linear-error](../Erdos-614-fifteen-vertices/linear-error/proof.tex), [clipped-scores](../Erdos-614-fifteen-vertices/clipped-scores/proof.tex), [arc-frontier](../Erdos-614-fifteen-vertices/arc-frontier/proof.tex) and [twelve-cycles](../Erdos-614-fifteen-vertices/twelve-cycles/proof.tex). I used their estimates for split graphs, the score minorant and the local lifting theorem. Forbidden-subgraph tests in the split argument are on the original labels. The construction in the last theorem is itself admissible.

## Directed marks and the error exponents

- Uniform completion has absolute error $O(nd^{13/2})$ on a denominator asymptotic to $nd^7$. Omitting arcs on nonclean cycles costs only $O(J/P_4)=O(1/d)$ in the arc proportion. The first-arc test and a union over twelve positions therefore put $\eta$ between $q-O(d^{-1/2})$ and $12q+O(d^{-1/2})$.
- For $\eta\le6/t$, the bounds on $Q$ and $F$ give $S+F=O(B/t)$ and $\sum m^2=2B+O(B/t)$. On the middle range $1/2\le m/t\le100$ the sum of completion costs is bounded by $F/t+100\sqrt{SF/t}$. On the upper range it is at most $F/t+\sqrt{2F\sum m^2}/t$. Both are $O(B/t^{3/2})$. Replacing the first bound too early by a constant times $F$ could affect the leading coefficient. The complete-chart errors total $O(B/t^2)$.
- For $m<t^{2/3}$ the negative score cost and the omitted second moment divided by $t$ are each $O(St^{-1/3})$. There are $O(B/t^{5/3})$ other charts. The low-outdegree deletion there costs at most that count times $2t^{1/3}+1$, plus the square root of twice that count times $F$. This gives $O(B/t^{4/3})$ in both steps. The surviving directed first trims number at least $2B/(\rho t)-O(B/t^{4/3})$. The reversed branch gives the other trim, and trim uniqueness keeps the two marked families disjoint.
- For a separation of 1, 2 or 3, the second positive mark has a known three-edge prefix immediately before the fourth step. Its outgoing scores cost at least $t^{1/3}$ per possible extension, giving $O(d/t^{1/3})$ choices. With the first arc and the other two steps this gives $O(Bd^3/t^{4/3})$ seven-paths. The extra five-path completions are bounded by the full nonnegative excess pairing, whose relative error $O(d^{-1/2})$ is smaller than $O(t^{-4/3})$. Reversal handles a negative first mark.
- Off this exceptional event two successive cyclic gaps cannot both be short. At least half the gaps cost four steps and the rest cost at least one, allowing at most four marks. The expected number of marks is $24|\mathcal M|/P_4+O(d^{-1/2})$ and is at most $4\eta+O(t^{-4/3})$. Thus the leading constant is $12/\rho=141/25$. The case $\eta>6/t$ is immediate. Since $t^{-1}=d^{-1/3}+O(d^{-2/3})$, the final error is $O(d^{-4/9})$.

## Every subgraph and the conditional saving

The stationary three-walk estimate uses the mean degree $snd/N$ on all split vertices, including isolates. Removing backtracks costs $O(nd^2)$. In the prepending step the total error is bounded by a constant times $d^3(N+\sqrt{N\sum(D_x-d)^2})=O(B/\sqrt d)$ even if the subgraph is chosen adversarially. The missing free arcs cost at most $Q$.

The arrow switch through the other heavy pair sends the old prefixes to a full new tail using two edges and three edges respectively. Switching twice gives the original arrow. Reversal exchanges the incoming and outgoing totals over fully retained branches. Consequently
\[
 \sum k^2\le 2F+\sum k+\sum l(m-1),\qquad
 4C_2(L\mid H)\ge\sum\binom l2-F.
\]
For $q=o(1)$, divide by $\sum m^2\sim2B$ and put $X=\sum mk/\sum m^2$, $Y=\sum ml/\sum m^2$. The upper bound on tail incidences gives $s^3\le2X-X^2+o(1)$. The inequalities above give $X^2\le Y+o(1)$ and $Y^2\le4C_2(L\mid H)/B+o(1)$. Uniform continuity of the inverse on the closed interval also covers $s$ approaching one. This gives the fourth power in the manuscript, with cycle types computed in the full graph.

For arbitrary $q$, $2F+2S\le Q+40J$ and $M=\sum m^2\le2P_4+40J$. Each surviving pair costs one of at most ten ordered opposite-pair choices per cycle, so $\sum l(l-1)\le20Z$. This yields $\sum k^2\le Q+40J+\sqrt{20MZ}$. Since $Z/P_4=O(1)$ and $J/P_4=O(d^{-1})$, the squared normalized upper bound for $G_L$ is $2q+4\sqrt{10Z/P_4}+O(d^{-1})$. Taking square roots costs at most $O(d^{-1/2})$ even at zero. Inverting $x=q+\sqrt{2q}$ gives $q=1+x-\sqrt{1+2x}$. For the proposed extraction, $x=s_0^3$ gives a saving of one quarter of this inverse in $C_2/B$, then another factor $1/3$ by the earlier linear implication. No uniform extraction follows from these inequalities.

## Finite construction

I checked the hypothesis of [Otto, Corollary 4.11](https://www2.mathematik.tu-darmstadt.de/~otto/papers/localglobal.2024.pdf#page=41) in the preceding template argument. The local map is injective because it lifts along the trace tree and projects back to the identity. A bare homomorphism would not suffice. The lift size $4m+6$ covers twelve vertices.

In a first twelve-cycle in a finite subtree, two fresh paths would already close a ten-cycle, leaving a single fresh path and an old seven-path. The latter must meet both old halves internally. Each meeting lies on a common prefix or suffix because one combined length is at most six. The two halves start and end differently, so maximal such segments come from different halves. The remaining detour closes cycles of lengths $12-2a,12-2b$, forcing $a=b=1$. Its five edges would create an old heavy position adjacent to the new poles, whereas the old heavy position was two steps away. This excludes twelve-cycles in the template.

A mixed cycle in a gluing needs one detour on each side. Each costs at least six edges by the four-edge overlap and girth ten. Equality forces both detours between the endpoints of the whole arc. This would give an old ten-cycle containing the new core arc, impossible because the previous copies used other arcs. Distinct copies can share at most three edges. Thus the five-path multiplicities and the six-path agreement at every four-edge arc transfer without change. The shortest-cycle and remaining-forest criterion from the earlier twelve-cycle paper then excludes a forbidden fifteen-set. For a fixed template each core arc adds a fixed positive number of vertices and a fixed number of edges. The resulting bounded mean degree on growing regular cores keeps these examples outside the dense split regime.

## Independent finite checks

I rebuilt the eight-page manuscript with two pdfLaTeX passes and reproduced the submitted standard-library transcript exactly. Separate code assigned forced signs to all 4,096 supports of the twelve positions, counting both choices on unforced marks. The counts by weight were $1,24,156,248,60$, then zero. I exhausted the 59,049 partial orientations on five branches and all 32 subsets of each, checking internal edges, outgoing totals, total degrees and the low-score set bound.

I also built open chart attachments on four different cores. I enumerated short cycles by rooted simple-path search pruned by shortest distances back to the least vertex. I checked bipartitions, heavy positions, agreement of complements, designated free arcs and exact equality with the original twelve-cycle sets.

| Core | Multiplicity | Core arcs | Extended vertices | Type one | Type two | Preserved twelve-cycles |
|---|---:|---:|---:|---:|---:|---:|
| Heawood graph, each edge replaced by two edges | 3 | 126 | 1673 | 504 | 126 | 28 |
| $K_{3,4}$, each edge replaced by three edges | 4 | 90 | 1921 | 900 | 90 | 18 |
| Cube, each edge replaced by three edges | 3 | 72 | 2120 | 576 | 360 | 6 |
| Parallel paths of lengths 4, 8, 8, 10 with a disjoint twelve-cycle and isolate | 5 | 66 | 1955 | 1188 | 66 | 3 |

The open attachments retain type-one boundary cycles. They test the local and gluing arguments only. The proof of closed templates still relies on the earlier existence theorem. This review is internal and supplies neither external peer review nor formal verification.
