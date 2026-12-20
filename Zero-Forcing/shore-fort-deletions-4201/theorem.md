# Small forts from deleting nonleaves of a maximum-cut shore

Let \(G\) be an \(n\)-vertex graph of minimum degree at least five. Then the ordinary and arbitrary one-actor-suppressed Boyer path comparisons hold in every rank if **some smaller shore of some maximum cut has at most \(0.136n\) internal leaves**. More generally the explicit profile inequality below suffices without any bound on isolate–leaf collision degrees or on total degree excess. The full conjecture remains open.

## Direct fort deletion

For a fixed maximum cut \(A\sqcup B\) with \(|B|\le |A|\), divide the whole of \(B\) into \(I,L,D\) of internal degree \(0,1,\ge2\); let \(S=I\cup D\), \(s=|S|\). Every vertex has at least three crossing neighbors. For each \(a\in A\), choose three crossing neighbors, using as many from \(L\) as possible. For each \(v\in D\), choose two distinct neighbors in \(B\), again preferring \(L\). On \(S\) form a simple graph \(J\) by adding all pairs of candidate positions in each crossing triple and the edge from \(v\) to each of its two chosen internal witnesses if it lies in \(S\). If \(R\) is independent in \(J\), \(B\setminus R\), when nonempty, is a fort: every vertex of \(A\) sees at least two surviving members of its triple, every member of \(R\cap I\) sees no neighbors in the fort, and every member of \(R\cap D\) sees both its internal witnesses. No condition is required of vertices inside the fort.

Consequently the following explicit inequality suffices when \(|B|>.468n\):
\[
 \frac{s^2}{s+2E}\ge |B|-.468n,\qquad
 E=\sum_{a\in A}\binom{(3-|N(a)\cap L|)_+}{2}
   +\sum_{v\in D}(2-|N(v)\cap L|)_+.
\]
Indeed \(e(J)\le E\) and the random-permutation proof of the Caro–Wei bound makes an independent set by taking each vertex preceding all its neighbors, giving size at least \(\sum_{v\in S}(1+\deg_J(v))^{-1}\ge s^2/(s+2E)\). One can retain precisely \(\lceil |B|-.468n\rceil\) elements of the independent set, leaving a positive fort because \(n\ge6\). If \(|B|\le .468n\), take \(R=\varnothing\) and use \(B\). By [4155](../uniform-degree-five-468-band-4155/theorem.md), the ranks through \(.468n\) already satisfy the ordinary and rooted comparisons; higher ranks follow by fort avoidance, just as in [4193](../crossing-cover-reduction-4193/theorem.md). Specifically, for \(k>.468n\) through \(\lfloor n/2\rfloor\) the fort gives at least \(\binom{n-k}{k}\) failures, the stronger endpoint-suppressed benchmark; above \(\lfloor n/2\rfloor\) this benchmark is zero.

## Coarse numerical consequence

Suppose a comparison fails. By [4193](../crossing-cover-reduction-4193/theorem.md) a maximum crossing matching has \(m>.468n\) and more than \(.068n\) matched \(B\)-isolates, so certainly \(i=|I|>.068n\). At least \(|L|-(|B|-m)\) members of \(L\) are matched, with distinct mates in \(A\). Each such mate has a neighbor in \(L\), so its triple contributes at most one edge rather than three. Consequently \(E\le3|A|-2(|L|-|B|+m)+2|D|\), valid even when the parenthesized lower bound is negative. Set \(\beta=|B|/n,\lambda=|L|/n\). Since \(|D|=|B|-|L|-i\), this yields
\[
 \frac{s+2E}{n} < 3.856+3\beta-9\lambda .
\]
For \(.468\le \beta\le .5\) and \(0\le\lambda\le .136\), the denominator on the right is positive, and
\[
 (\beta-\lambda)^2-(\beta-.468)(3.856+3\beta-9\lambda)>0.
\]
The partial derivatives are \(-4\beta+7\lambda-2.452\) and \(7\beta+2\lambda-4.212\), both strictly negative throughout this rectangle. The minimum is therefore at \((.5,.136)\), where the difference is \(.132496-.132224=.000272>0\). Thus the explicit fort inequality applies, a contradiction. In particular, every smaller shore of every maximum cut of any counterexample has **more than \(0.136n\) total internal leaves**, in addition to the earlier conditions on matched isolates and hazardous endpoints.

## Separation from the prior collision criteria

For even \(h\ge6\), make shores of sizes \(5h+1\) and \(5h\) by taking high isolate groups of sizes \(h+1,h\), high leaf groups of sizes \(h,h\), and low groups of size \(3h,3h\). The high leaf group in each shore has internal edges a perfect matching; there are no other internal edges. Place all crossing edges between opposite high isolate groups and between opposite high leaf groups. Give each smaller-shore high isolate exactly one crossing edge to the larger high leaf group, via a bijection. Match the low groups perfectly across, and give each low vertex four additional edges to a fixed set of four opposite high isolates. The low vertices have degree five and the graph has minimum degree five.

The displayed cut is uniquely maximum up to interchange. Within the two high leaf groups, relative to whichever of the two opposite placements moves at most \(h\) vertices, if \(x,y\) move from the two groups then at least \(h(x+y)-2xy\ge h(x+y)/2\) complete-bipartite crossing edges cease crossing. At most \(x+y\) internal edges become crossing; this is strict loss for any nonzero movement. All other edge types crossed in the initial cut and cannot add gains. Thus a maximum cut must preserve opposite placement of the leaf groups with no deviations, and since no internal edge gains, it must also preserve every initially crossing edge. The complete isolate bipartite graph and the one-way leaf/isolate edges make its orientation agree with the leaf groups, and each low vertex is then pinned by its high isolate neighbors.

A crossing matching saturates \(B\), using only opposite same-type high groups and the low matching (one larger-shore high isolate stays unmatched). In every such matching, \(B\)-leaves must take all larger-shore high leaves as mates since they have no other crossing neighbors. Therefore every smaller-shore high isolate has collision degree precisely one in all maximum crossing matchings. Their number \(h\) is greater than \(.05n\), so none of the three [4198](../dense-hazard-activation-4198/theorem.md) sufficient activation regimes applies for this fixed unique smaller shore. With \(m=5h\), removing every leaf leaves \(4h<.40n\), removing every isolate leaves \(h<.40n\), and at least \(h\) pairs are hazardous since the high isolates have degree at least \(h+2>5\). Thus the nonhazardous count is at most \(4h<.41n\); \(m>.468n\). All [4193](../crossing-cover-reduction-4193/theorem.md) conditions fail. The new criterion applies because there are only \(h<.136n\) internal leaves. This is a separation of these proof criteria, not a claim of previously unresolved graphs (some members have simpler forts).

**Prior art.** [Boyer et al.](https://arxiv.org/abs/1801.08910) pose the conjecture and [German](https://arxiv.org/abs/2605.10836) gives a different split-decomposition reduction. The sparse-fort transfer and low rank band are inherited. In contrast to 4193 and 4198, this argument does not count switch shadows: it seeks a single strictly smaller fort using an independent set in a witness graph defined entirely by crossing and same-shore witnesses. No external priority claim.


## Two-vertex deletions when the internal leaves pair off

A second fort certificate allows arbitrarily many leaves in isolated \(K_2\) components of \(G[B]\). Form eligible deletion blocks as follows. Take singleton blocks for \(I\cup D\), and two-vertex blocks for each isolated internal \(K_2\). The other \(B\)-leaves, whose neighbors lie in \(D\), are permanently retained. Call an internal \(K_2\) **dirty** if some \(a\in A\) has precisely three crossing neighbors and sees both vertices of that \(K_2\). Permanently retain every dirty block also. Write \(s\) for the number of still eligible \(B\) vertices (not the number of blocks).

For each \(a\in A\), impose one of these witness constraints on eligible blocks:
* If \(a\) has at least two permanently retained neighbors, add no edges.
* If it has exactly one permanently retained neighbor, choose two other neighbors in distinct eligible blocks, and forbid deleting both those blocks. Such neighbors exist: with exactly two candidates all three crossing neighbors have been counted, so a candidate pair in one block would be dirty. With more candidates, block size at most two suffices.
* If none is permanently retained, choose three neighbors in distinct blocks and join their blocks pairwise. If there are only two blocks containing all the neighbors, then there must be four crossing neighbors, divided into two full \(K_2\) blocks; a three-neighbor case would make a block dirty. In the four-neighbor case forbid deleting both blocks.
Thus \(a\) retains at least two neighbors after any independent block deletion and each \(a\) contributes at most three constraint edges. For each \(v\in D\), choose any two distinct internal neighbors, and join its singleton block to the eligible block of each witness whenever that witness is not permanently retained. Neighbors in the same two-vertex block need only one edge. This ensures that any deleted \(D\) has at least two retained witnesses. Every deleted \(I\) and every vertex of a deleted isolated \(K_2\) sees zero retained internal neighbors. Independent block deletions again leave a fort if any vertex remains.

Put \(w_j=1\) or \(2\) for block weight. Give each block an independent exponential random clock of rate \(w_j\), selecting blocks preceding all their constraint neighbors. The selected set is independent, and its expected deleted mass is
\[
 \sum_j\frac{w_j^2}{w_j+\sum_{\ell\sim j}w_\ell}
 \ \ge\ \frac{s^2}{s+\sum_{j\ell\in E(J)}(w_j+w_\ell)}
 \ \ge\ \frac{s^2}{s+12|A|+6|D|}.
\]
The middle inequality is Cauchy–Schwarz; the edge cost for an \(A\) witness is at most four, and the edge cost for a \(D\) witness is at most three since its own block is a singleton. This proves a second criterion: if the last expression is at least \(|B|-.468n\), the all-rank comparison holds at all orders \(n\ge6\). Indeed one can retain a subcollection of the selected deletions of total mass between \(\lceil |B|-.468n\rceil\) and \(1+\lceil |B|-.468n\rceil\), by adding blocks until the threshold is met, so that the remaining fort is positive. The conclusion for \(|B|\le.468n\) follows from the shore as before.

**An all-size consequence.** If \(G[B]\) is a matching plus isolates and the number of dirty edges is at most \(.022n\), then the all-rank comparison holds. Here \(|D|=0\) and \(s/n\ge\beta-.044\); it suffices that
\[
 (\beta-.044)^2-(\beta-.468)(11.956-11\beta)\ge0.
\]
The derivative \(24\beta-17.192\) is negative on the band and the value at \(\beta=.5\) is \(.207936-.206592=.001344>0\). In particular this applies when every vertex of \(A\) has at least four crossing neighbors. More generally, if at most \(.02n\) vertices of \(B\) are permanently retained and \(|D|\le .10n\), then \(s/n\ge\beta-.02\) and the upper denominator \(12.58-11\beta\) after substituting this smaller mass gives the sufficient difference \((\beta-.02)^2-(\beta-.468)(12.58-11\beta)\). This decreases on the band (derivative \(24\beta-17.768\)) and at \(\beta=.5\) is \(.2304-.22656=.00384>0\). In both cases the lower bound as a function of \(s\) is increasing, so the substitutions are in the correct direction.

**Separation when leaves are abundant.** In the preceding \(10h+1\) family, instead take \(2h\) high leaves and \(2h\) low vertices per shore, still with \(h+1,h\) high isolates. Use an injection from the \(h\) smaller high isolates into the larger high leaf group for the one-way edges. The same cut proof holds: the high leaf complete bipartite groups now have size \(2h\), and their crossing loss lower bound is \(h(x+y)\) for at most \(2h\) total moves. Every maximum matching still matches all smaller-shore high leaves into exactly the high leaf group opposite, since they have no other crossing neighbors. Both earlier activation and switch-profile criteria fail (in particular the \(h\) high isolates have collision degree exactly one). Every \(a\in A\) has at least four crossing neighbors: lows have five, high isolates have at least \(h\), and high leaves have at least \(2h\). Thus no \(K_2\) is dirty and the block theorem applies, while \(2h>.136(10h+1)\). This again separates stated sufficient tests, not all possible previous proofs.

**Reproduction.** Run the companion checker for randomly varied exact witness graphs and independent deletion sets, the cut-separation profile and all rational threshold inequalities. The theorems do not rely on a graph census.

**Independent internal audit.** The fort implications, weighted deletion bound, exact degree-profile inequalities and separation examples were reconstructed. The minimum-degree hypothesis in both separation examples requires the corrected starting value \(h\ge6\). Replay passed 5,048 singleton and 6,620 grouped fort checks, 445 dirty blocks, and 14 live two-full-block crossing cases. No external peer review.
