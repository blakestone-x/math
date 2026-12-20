# Two rigorous shifted-capacity regimes for Graph Burning

Ordinary burning with \(t\) isolates can reserve precisely radii \(0,\ldots,t-1\) for those isolates. A cover can give each isolate a single radius and swap any larger isolate radius with a smaller radius used on the nonisolated graph, preserving coverage. Unused smaller radii can serve an isolate directly. Thus only the shifted odd capacities \(2t+1,\ldots,2k-1\) remain. In [the connected maximum-leaf algorithm](../max-leaf-fpt-4182/theorem.md), the marked sources remove a parameter-bounded number of further capacities. This packet treats some shifted regimes, **not** the full unbounded-isolate extension.

## Small gaps relative to the shift: exact reduction

Let \(b\) gap demands \(g_i>0\) face the shifted odd capacities \(2t+1,\ldots,2t+2m-1\) with \(h\) holes, and fix integer \(Q\ge1\). If all \(g_i\le Q(2t+1)\), feasibility depends only on the largest \(\min(bQ,m-h)\) surviving capacities. To see this, start from any feasible assignment and delete excess tiles until no bin retains more than \(Q\). Every surviving capacity is at least \(2t+1\), so any \(Q\) of a bin's assigned tiles suffice. The assignment now uses at most \(bQ\) tiles in total. In increasing order, replace those used tiles by the same number of globally largest surviving tiles. Each replacement is at least as big and distinctness is preserved. The converse is immediate. Equivalently, it suffices to allow arbitrary selections from the top \(\min(m,bQ+h)\) original indices, forbidding the actual holes.

**Graph application.** Under the convention that arbitrarily many isolates contribute zero to maximum leaf number \(\ell\), ordinary Graph Burning is FPT in \(\ell+Q\) on graphs for which every maximal degree-two thread of the nonisolated graph has length at most \(Q(2t+1)\). Decide the cases \(k<t\) and empty nonisolated graph directly. Apply the marked-source geometry, affine interval branches, and core-coverage constraints of [4182](../max-leaf-fpt-4182/theorem.md), giving at most \(b\le3p\) gaps and \(h\le2p+|U|\) marks. All marked radii are constrained to \(t\le r<k\). Each gap satisfies the above bound, so branch on assignments of the top \(\min(k-t,bQ+h)\) original radii \(k-1,k-2,\ldots\) to the gaps or to nonuse. For every assigned radius and marked variable radius impose disequality by branching on one of the two strict integer inequalities. Require that the fixed assigned capacities sum to at least the affine demand in each bin. The branch count and integer program dimension depend only on \(\ell+Q\), and marked-center extraction proves completeness. Any passing solution gives a real cover by gap midpoints, as in 4182. There is no loss when several marks use the same vertex, because only slot radii must be distinct. Binary search obtains the ordinary optimum; the class promise is independent of \(k\).

One may replace the thread-length promise by largest nonisolated component diameter \(D\le C(2t+1)\), allowing \(Q=2C+1\). Indeed from a middle internal vertex of an \(L\)-edge thread the first core visit needs at least \(\lfloor L/2\rfloor\) steps; this also holds on a loop thread, so \(L\le2D+1\). This is not an FPT claim in \(\ell\) alone.

## Arbitrary gaps: a uniform slack guarantee

If \(b\ge1\), write \(W\) for surviving capacity mass minus total demand and let
\[
 C=\max(2t+4b+2h-3,\ 8b+4h-5).
\]
Then \(W\ge(b-1)(C-1)\) suffices for feasibility. This bound holds even if the holes are adversarial.

Until no demand can take the largest available tile without overrun, give that tile to any such demand and subtract it. Every move preserves \(W\). If positive demands remain at the stopping point, at least one tile remains by nonnegative slack. Let \(j\) be the largest surviving index, relative to the shifted list. If \(j\ge2b+h\) and \(t+j\ge4b+2h-1\), then the top \(2b\) surviving tiles exist and every one is at least half the maximum. Indeed the smallest such index is at least \(j-(2b+h-1)\); doubling its capacity and subtracting the maximum gives at least \(2(t+j)-8b-4h+3\ge1\). Each positive residual is smaller than the maximum by the stopping rule. Therefore assigning two of those \(2b\) tiles to each residual suffices. Otherwise \(j\le2b+h-1\) or \(t+j\le4b+2h-2\), so the maximum capacity \(2(t+j)-1\le C\). Fill positive residuals successively with arbitrary available tiles until each is met. Before the final bin at most \(b-1\) overshoots occur, each at most \(C-1\). The reserved total slack covers these overshoots, so there is enough remaining mass at each step and for the final demand.

The leading \(2(b-1)t\) term is asymptotically sharp as a uniform guarantee for fixed \(b,h\). Use \(m=b-1+h\), delete the \(h\) smallest capacities and set every demand to 1. Then only \(b-1\) tiles remain, but \(W=(b-1)(2t+2h+b-1)-b\). Even certifying at least \(b\) surviving tiles does not remove the phenomenon: take \(h=0,m=2b-1\) and all \(b\) demands equal to \(2t+4b-2\), one above the maximum tile. Each bin needs two tiles, but \(W=2t(b-1)-2b+1\).

**Graph application.** For any branch with fixed gap count \(b\ge1\) and number of marks \(h\), the same affine compiler can use this guarantee as a sufficient branch: require residual slack \(k^2-t^2-\sum_{\text{marked }r}(2r+1)-\sum_i g_i\) to meet both affine expressions for \((b-1)(C-1)\). A branch with no gaps is trivially accepted after core coverage. Failure to find a passing high-slack branch does *not* prove an instance infeasible.

## Prior work and checks

[Kobayashi–Otachi](https://doi.org/10.1007/s00453-022-00962-8), Theorem 4.2 and §5, give the core-geometry starting point and ask for FPT in maximum leaf number. [Tan–Teh](https://dmtcs.episciences.org/13943) study the unshifted exact partition of the first odd integers; they do not imply the shifted regimes here. The [deleted-capacity algorithm](../prescribed-prefix-gap-cover-4171/faster-fixed-parameter.md) can treat a bounded number of arbitrary holes but charging \(t\) for the discarded prefix is not FPT in \(\ell\) when isolates count zero. The bounded-ratio exact reduction and the uniform shifted-slack guarantee are distinct; they leave the unbounded-ratio low-slack case open.

Run the companion checker for 12,000 top-window tests against full brute assignment, 5,395 constructive slack checks, and 320 sharpness examples. These are checks, not proof dependencies.


The largest-tile window can be necessary: with no holes take \(m=bQ\) and let \(a=2t+1\ge 2(Q-1)(m-1)+1\). Set every demand to \((Q-1)(a+2m-2)+1\le Qa\). Fewer than \(Q\) tiles cannot meet one demand, and any \(Q\) suffice, forcing all \(bQ\) tiles.

**Independent internal audit.** The automatic top-window proof was reconstructed independently of its proposer, and a separate root referee checked the greedy-slack proof, index guards, obstruction and graph compiler against the written argument. The checker independently replays the stated cases. No external peer review is claimed.
