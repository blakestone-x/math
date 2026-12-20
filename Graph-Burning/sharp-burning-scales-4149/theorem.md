# Sharp orders for liminal reveal width and the path-forest burning cutoff

**Theorem 1 (path forests).** For integers \(q\ge2\) and \(m\ge1\), every \(q\)-component path forest of order at most \(m^2\) whose components each have at least \(10^6q\) vertices is \(m\)-burnable. Thus the Tan–Teh shortest-component cutoff is \(L_q=\Theta(q)\), using their published lower bound \(L_q\ge (12-o(1))q\).

**Theorem 2 (persistent liminal burning).** For paths \(P_n\) and cycles \(C_n\), write \(t=\lceil\sqrt n\rceil\). With either convention as to whether newly revealed burned vertices can count against the Saboteur's slots, the least reveal width \(k^*\) that attains the unrestricted burning time is \(\Theta(\sqrt n)\) for both families, over all orders. An upper bound for both is \(20000t\). As \(t\to\infty\), the lower bounds are
\[
 k^*(P_n)\ge 2t-2\sqrt{3t}-O(1),\qquad
 k^*(C_n)\ge 2t-4\sqrt t-O(1).
\]
These are not exact widths or a claim about the leading upper constant.

## 1. A partition lemma for consecutive odd lengths

Suppose \(q\ge2\), \(L=10^6q\), and \(q\) integer bin sizes at least \(L\) sum to \(m^2\). We partition the lengths \(2u-1\), \(1\le u\le m\), to match the bin sizes exactly. For \(q=1\) any bin whose size equals the total takes every length, with no lower size requirement.

**Initialization.** While the unused set is the complete prefix through \(s>100000q\), put length \(2s-1\) in a largest residual bin. Its residual size after that move is at least \(s^2/q-2s+1\ge L\), since this quadratic increases above \(100000q\), where its value already exceeds \(L\). Thus all residual bins still have size at least \(L\). Now the maximum unused index is at most \(100000q\le L\). If initially \(m\le L\), this initialization is optional.

**Greedy phase.** Process the residual bins in any order, deferring the final bin to conservation. For the current bin let \(g\) be its unfilled size and \(j\) the greatest unused index. Whenever \(g>3j\), put the largest tile in the current bin. At the first time \(g\le3j\), also \(g\ge j\): either \(g\) is the original residual size of this bin and hence at least \(L\), or the last largest-tile move from maximum \(J\) left at least \(J+2\) vertices. Another unstarted bin has size at least \(L\), so unused mass is at least \(L\) and at most \(j^2\). In particular \(j\ge1000\).

We will finish this bin with at most three unused tiles whose indices are at least \(j/16\), called exceptional moves. The proof is inductive on completed bins. Let \(h\) be the number of missing indices in \([1,j]\). No index in that interval was used by an earlier largest-tile move, since the greatest unused index only decreases. Each missing index was therefore used at an earlier exceptional finish with then-current maximum \(J\le16j\). Look back to the first instant when the maximum was at most \(16j\). At that instant the unused mass was at most \(256j^2\). Each bin subsequently completed, except possibly the one already in progress at that instant, used at least \(L\) of that mass. Therefore
\[
 h\le \min(3q,768j^2/L+3)\le 0.048j+3\le0.051j.
\]
The middle inequality uses \(\min(A,B+3)\le \sqrt{AB}+3\) for nonnegative \(A,B\). This counts only previous finishes and does not assume that the current bin can be finished.

If \(g\) is odd, choose a still-unused odd tile of length \(a\in[j/8,j/4]\). Before excluding holes there are at least \(j/16-1\) choices, all with index at least \(j/16\) and at most \(j\), so this is possible. If \(g\) is even set \(a=0\) and take no tile yet. The remaining even length \(R=g-a\) lies in \([3j/4,3j]\). To represent it by two odd lengths, set \(S=R/2+1\) and \(c=\lceil j/16\rceil\). Look for distinct indices \(u,v\in[c,j]\) with \(u+v=S\). Before discarding the diagonal, there are \(\min(S-2c+1,2j-S+1)\) ordered choices. This is at least \(j/4-2\), using \(3j/8+1\le S\le3j/2+1\) and \(c\le j/16+1\). Discard at most one diagonal and divide by two: at least \(j/8-2\) unordered choices remain. Because each index has at most one partner, these pairs are disjoint. Holes and the optional tile \(a\) destroy at most \(h+1<j/8-2\) pairs. An intact pair completes the bin, maintaining the claimed invariant.

The final bin receives all remaining tiles by conservation. The recorded initialization moves, if any, together with these placements give the required partition.

**Application to forests.** For total order \(m^2\), use the component lengths as bins. Lay each bin's sequence of tiles consecutively along its path, and ignite the midpoint of tile \(2u-1\) in round \(m-u+1\). Its final radius \(u-1\) covers precisely its tile, and disjoint final balls ensure that the intended centers have not already burned. For a smaller total, use Tan and Teh's padding reduction: extend one component to reach \(m^2\); then contract its added tail to its original endpoint. Consecutive vertices map to consecutive or identical vertices. At every round the actual burned set can contain the images of all vertices already burned in the extended forest: follow the projected source unless it is already burned, in which case any legal source suffices. Thus the projected process also finishes by \(m\).

## 2. Online upper bound

The Saboteur reveals up to \(k\) fresh vertices each round, taking all eligible vertices if fewer than \(k\) remain. The allowed source must be revealed and unburned, if there is such a vertex. Propagation precedes each round's source choice, and revealed vertices stay revealed. We allow both the rule where only unburned vertices can fill slots and the rule where previously unrevealed burned vertices can also fill them. In either, after round \(i\)'s reveal there are at most \(\max(n-ik,0)\) vertices that are both unburned and unrevealed. Indeed, if all previous reveals used full slots, those slots account for \(ik\) distinct vertices, while a short reveal has already exhausted unrevealed unburned vertices. This also covers a rule that insists on revealing all remaining unrevealed unburned vertices when there are fewer than \(k\).

Use width \(n\) if \(t<20000\), so that \(k^*\le20000t\) there. Otherwise let
\[
 N=t^2,\quad r=\lfloor t/10000\rfloor,\quad T=1000t,\quad k=\lceil N/r\rceil.
\]
In this range \(r\ge2\), \(10000t\le k\le20000t\), and \(k\le n\) since \(k\le\lceil N/2\rceil\) and \(n\ge N-2t+2\).

Work on a virtual \(N\)-vertex path obtained by appending dummies to one endpoint, or an \(N\)-vertex cycle obtained by subdividing an edge of the real cycle. In the cycle take any revealed first source, and choose the subdivided edge outside its real final radius-\((t-1)\) arc; such an edge exists because \(n\ge N-2t+2\) and \(t\ge20000\). The first tile leaves a gap of \(N-2t+1\ge T\). The virtual graph has a contraction to the real one fixing all real vertices, with adjacent vertices mapping to adjacent or equal vertices.

For each early round \(i<r\), except that first cycle choice, place the next largest odd tile in a virtual gap, leaving at least \(T\) vertices to each side. After \(i-1\) choices there are at most \(i\) gaps and at most \(2t(i-1)\) occupied virtual vertices. In a gap of length \(g\), the number of eligible midpoint positions for a tile of length \(\ell\) is \(\max(0,g-2T-\ell+1)\), so each gap costs at most \(2T+2t\) exclusions. Also exclude the fewer than \(2t\) dummy vertices and at most \(i^2-1\) real vertices burned by propagation before choice \(i\); the latter count is bounded by the sum of radii-ball sizes from the first \(i-1\) real sources. The total is at most \(i(2T+7t)\), since \(i\le t\). This is less than \(ik\) and also less than \(n\), using \(r(2T+7t)\le0.2007N<n\). The cumulative reveal bound now gives an eligible real revealed midpoint at every early choice.

At round \(r\) all real unburned vertices have been revealed. At most \(r\) gaps remain. Their sizes are at least \(T\ge10^6r\); their total is the sum of the first \(t-r+1\) odd lengths. Apply the partition lemma to those gap sizes (or conservation for one gap), with no initial peel needed because \(t-r+1\le T\). Lay the resulting tiles within each gap. The entire virtual tiling finishes in \(t\) rounds. As in the forest argument, projected centers preserve containment of virtual fire; if a projected center is already burned, choose any legal real source instead. Every still-unburned real vertex is now revealed, so this is a legal strategy. No strategy can finish in \(t-1\) rounds, since \(h\) rounds cover at most \(h^2\) vertices on either family.

## 3. All-orders lower bound

Write \(d=t^2-n\), so \(0\le d\le2t-2\). Fix an endpoint order on the path or a starting point and clockwise order on the cycle. Let the Saboteur always reveal the first eligible unrevealed vertices in this order. At each moment the union of revealed and burned vertices is a prefix on the path or a contiguous arc containing the start on the cycle (possibly the entire graph). Propagation can add at most one boundary vertex on the path or two on the cycle. A reveal can add at most \(k\) vertices, and those outside the union come consecutively from its complement in the ordering, since all vertices outside the union are eligible. Burning a new revealed source adds nothing to the union. Thus after reveal \(j\) this union \(A_j\) has size at most \(jk+b(j-1)\), where \(b=1\) on paths and \(b=2\) on cycles. It contains all the first \(j\) sources, including the \(j\)th if chosen.

If a play finishes within \(t\) rounds, sources from the last \(t-j\) rounds can account for at most \((t-j)^2\) vertices. Hence the union of the final balls of the first \(j\) sources covers at least \(j(2t-j)-d\). Those balls lie in the radius-\((t-1)\) enlargement of \(A_j\), of size at most \(|A_j|+b(t-1)\). Therefore a necessary condition is
\[
 k\ge 2t-j-b-\frac{d+b(t-2)}{j}.
\]
For large \(t\), choose an integer \(j\) nearest to \(\sqrt{d+b(t-2)}\), which lies between \(1\) and \(t\). The sum of \(j\) and the last fraction is \(2\sqrt{d+b(t-2)}+O(1)\), uniformly because rounding changes \(j\) by at most one. This proves the two all-orders lower estimates. Skipped sources, if any, only lower the cover capacity.

## Scope and prior work

- [Tan and Teh, *Burnability of double spiders and path forests*, Theorem 1.3](https://arxiv.org/abs/2207.13855) prove existence of the path-forest cutoff. Their [*A note on graph burning of path forests*, Theorem 1.3 and Conjecture 3.1](https://dmtcs.episciences.org/13943) give the asymptotically \(12q\) lower bound and conjecture the \(\mathbf{12q}\) upper bound. The linear-order theorem here does **not** prove that constant.
- [Bonato, Marbach, Marcoux and Mishura](https://doi.org/10.1016/j.disc.2026.115198) introduced persistent liminal burning and studied paths. [Ambrose et al., Section 3](https://arxiv.org/html/2509.20572v2#S3) give a square-path lower-bound strategy. Our all-orders argument extends the prefix/arc method by accounting for nonsquare slack. The results do not concern expiring reveal lists.
- This replaces the logarithmic upper factors in [4142](../liminal-paths-cycles-sqrt-log-4142/theorem.md) and [4145](../path-forest-shortest-component-bound-4145/theorem.md), which remain as alternate quantitative arguments. Targeted literature checks did not locate the same upper orders in independent prior work. The bounded-hole induction, projection, reveal count and lower bound were independently checked internally; no external peer review or formal verification is claimed.
