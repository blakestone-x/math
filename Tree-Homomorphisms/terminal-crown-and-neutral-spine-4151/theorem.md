# Branched terminal crowns give a linear even-path domination criterion

Let \(m\ge3\) be odd and \(H\) a tree with \(E\) edges. A module consists of an attachment vertex outside the module, a stem of length \(\ell_c\ge2\) from that attachment to a crown root, and a crown tree of \(w_c\ge0\) edges containing that root. The stem's internal vertices have degree two in \(H\). The crown's only incidence with the rest of \(H\) is the last edge of its own stem. Suppose the chosen modules are pairwise vertex-disjoint except possibly shared outside attachments. Set
\[
 d_c=\min(\ell_c-1,m-1),\quad
 B=\sum_c d_c,\quad \lambda_c=d_c/B,\quad
 \bar w=\sum_c\lambda_c w_c .
\]
If \(B\ge8m\) and \(E\ge16(7+2\bar w)m\), then \(H\) dominates \(P_{m+1}\) in the normalized homomorphism-density order, for every finite nonempty host. In particular for a fixed upper bound \(W\) on each crown size it suffices that \(E\ge16(7+2W)m\). The criterion does not restrict the remaining core, crown shape, stem lengths, or parity. A crown can branch (even at the end of a chain whose true leaf-adjacent arms have length 1).

## Certificate and baseline

Use the Kopparty–Rossman certificate of Behague–Crudele–Noel–Simbaqueba, [arXiv:2305.16542v2, Lemma 2.6](https://arxiv.org/html/2305.16542v2), in its edge-load/charge formulation in [4100](../large-trees-even-path-domination-4100/theorem.md). Let each source vertex have charge \(\deg_H(v)-2\). It suffices to give a distribution of homomorphisms from \(H\) to \(P_{m+1}\) whose expected load on every target edge is \(E/m\) and whose expected charge at each interior target vertex is nonnegative, at each target endpoint at least \(-E/m\). This follows from twice the expected vertex load being the expected degree incidence minus the expected charge.

Number target vertices \(0,\dots,m\), edges \(e_j=\{j,j+1\}\). Initially choose \(e_j\) with probability \(Q_j\), to be determined, and independently choose a fair global parity orientation \(o\), assigning each source bipartition class to a target parity. Map all source vertices to the two ends of \(e_j\) accordingly. This gives edge expectation \(E Q_j\) and initial expected charge \(-Q_j\) at each end of \(e_j\), because the two class charges in \(H\) sum to \(-2\). Contributions are then summed over incident launch edges.

The class charges in a crown sum to \(-1\), because its \(w_c+1\) vertices have combined degree \(2w_c+1\) in \(H\). They are integers, hence of the form \(-A_c,A_c-1\), with a unique negative class and \(1\le A_c\le w_c+1\). The upper bound follows since each individual vertex charge is at least \(-1\).

## A crown move

For fixed \(c,o\), choose its sink edge as 0 if the negative class has even target parity, and \(m-1\) otherwise. The path has oppositely paritied endpoints since \(m\) is odd. At a nonsink base edge \(e_j\), take \(j'\) exactly \(d_c\) indices toward the sink, clipping at the sink. To alter this module, recolor the entire crown to the two endpoints of \(e_{j'}\), preserving the orientation. The outside attachment stays at its old endpoint \(x\) of \(e_j\). The crown root must reach its new color \(y\) at one endpoint of \(e_{j'}\). The distance \(D=|x-y|\) is at most \(d_c+1\le\ell_c\), and has the correct parity since \(x,y\) respect the global class parities. Use the monotone path \(x\to y\) on the stem, padding with all its spare even steps by backtracking on \(e_j\) at \(x\) before departure. This is valid also for \(D=0\). No nonzero-charge stem vertex moves, since all stem interiors have original degree two. Crown moves are independent in the sense that their modified vertex sets are disjoint, and shared attachment vertices never move.

The edge-load change column \(\Delta_{c,o,j}\) for this move has \(D\) copies removed at \(e_j\) and one added on each edge of the monotone path, plus \(w_c\) copies transferred from \(e_j\) to \(e_{j'}\). Its coordinate sum is zero. For a fixed receiving coordinate, at most \(2d_c+3\le5d_c\) origins can contribute a positive monotone path copy, since that receiving edge must be within index distance \(d_c+1\) of the origin. Removal from the stem at that coordinate arises from one origin and costs at most \(d_c+1\le2d_c\). For the crown's contribution, every nonsink edge has at most one incoming origin, the sink at most \(d_c\) incoming origins, and any receiving coordinate can lose copies from at most one origin. Therefore the matrix \(\Delta_{c,o}\) with those columns has \(\ell_\infty\)-operator norm at most \((7+2w_c)d_c\).

## The fixed point and placement of charges

For each \(c,o\), the directed arrows \(j\to j'\) have only unary predecessor chains off the sink. For a vector \(Q\), at each nonsink \(j\) let \((K_{c,o}Q)_j\) be the sum of \(Q\) along its predecessor chain, including \(j\) itself. There are at most \(1+(m-1)/d_c\le2m/d_c\) summands. Set
\[
   P=\sum_{c,o}\lambda_c\Delta_{c,o}K_{c,o},\qquad
   Q=\frac1m{\bf1}-P Q/E .
\]
The norm is at most \(4(7+2\bar w)m\); thus the stated bound on \(E\) makes the equation a contraction of norm at most \(1/4\). The unique rational solution has \(\|Q\|_\infty\le 4/(3m)\) and \(Q_j\ge2/(3m)\). The coordinates sum to one by the zero-sum edge change columns.

For a chosen outcome \(j,o\), realize the arrow of crown \(c\) with probability \(2t_{c,o,j}/Q_j\), where \(t_{c,o,j}=\lambda_c(K_{c,o}Q)_j\), and do not move it at the sink. This is a probability because
\[
  0\le t_{c,o,j}\le \lambda_c(2m/d_c)(4/(3m))=\frac8{3B}\le \frac{Q_j}{2}.
\]
The fair initial orientation means this realizes unconditional move probability exactly \(t_{c,o,j}\). The expected edge load after all alterations is \(EQ+PQ=(E/m){\bf1}\).

At each nonsink edge-state the net outgoing mass of a particular \(c,o\) is \(\lambda_c Q_j\); this is exactly the chain-sum identity. At the sink the mass arriving is \(\lambda_c(1-Q_{\mathrm{sink}})\). Equivalently the net charge change for this crown and orientation is obtained by removing \(\lambda_c Q_j\) times its original charge profile from *every* edge-state (including the sink), and adding \(\lambda_c\) times its profile at the sink. This telescoping is an algebraic comparison of expected profiles, not a requirement that any individual crown move multiple times in a sampled map.

Sum the removals over the two orientations: each end of \(e_j\) sees the sum of the two class charges for this crown, exactly \(-1\), so removal increases that end's expected charge by \(\lambda_c Q_j\). Across all crowns \(\sum_c\lambda_c=1\), hence the removals cancel the initial expected charge at every vertex. The sink additions place the negative class on its matching endpoint and the other class (charge \(A_c-1\ge0\)) at the adjacent interior vertex, so interior charges are nonnegative. Each crown sends one orientation's negative charge to each endpoint, making the total there \(-\sum_c\lambda_c A_c\ge-(\bar w+1)\ge-E/m\). This proves the certificate.

## Scope

For large odd \(m\), take a binary core with \(p=\lceil\sqrt m\rceil\) leaves, append a stem of even length \(2\lceil500\sqrt m\rceil\) at each core leaf, and add two new leaves adjacent to each stem's far endpoint. In the source tree every true pendant arm is length 1. Taking all stem-end cherries as crowns gives \(w_c=2\), \(B\sim1000m\), \(E\sim1000m\). The earlier many-leaf test (4105), long-terminal-arm tests (4136), and total reach for genuine pendant chains (4147) do not apply to this family for large \(m\). The general threshold for all trees is still quadratic in the earlier 4105 theorem, and this criterion does not prove a universal linear threshold. Bounded searches for the original conjecture/linear threshold and related terminology found the original authors' qualitative statement, not this crown certificate. No external peer review, priority or formal-check claim.

## Charge-neutral decorated spines

The same theorem holds if stems are allowed to have branches along their interior, with the following modification to the size hypothesis. For each internal stem vertex \(v\), let its bag consist of \(v\) together with all off-stem branches at \(v\). Assume the two sums of ORIGINAL charges on the source bipartition classes of each bag individually are zero. Assume also that each bag has at most \(F\) edges, excluding the stem's own two incident edges. In the disjointness condition include the entire bags as part of the module. If \(B\ge8m\) as before, it now suffices that
\[
 E\ge16\bigl(7(1+F)+2\bar w\bigr)m .
\]
This permits branching at every vertex of a long spine: give each internal vertex one attached two-edge pendant path. Its original charge is \(+1\), the hair leaf (on the same bipartition class) has charge \(-1\), and the other class consists of the intervening degree-two vertex of charge 0. Here \(F=2\).

To prove the extension, in each unmodified module map every bag to the baseline edge. On an altered module, continue to take all stem backtracks first along the baseline edge, then take the monotone stem walk \(x\to y\). For every internal stem vertex occurring during the backtracks, including the vertex where backtracks end if that is an internal position, map its bag bipartitely onto the baseline edge; its assigned color is compatible. For any internal stem vertex occurring strictly after the backtracking part, map its bag bipartitely onto the target edge by which the monotone part arrived there. Its orientation is similarly forced and valid. If \(D=0\), no bag changes; if the backtracking part is empty the attachment itself is not a bag. As a whole the charge profile of every bag remains identically zero (the two class charges are each zero), so the charge calculation above is literally unchanged.

For each origin, a monotone edge receives at most one bag's new edge load, no more than \(F\), because the monotone part visits every edge at most once. At most \(D-1\) bags change, so at most \(FD\) extra copies are removed on the launch edge of any origin. The stem and bags together therefore add at most \(1+F\) per nearby origin on a receiving edge, and remove at most \((1+F)(d_c+1)\) on the launch edge itself. The same row-norm argument gives \(\|\Delta_{c,o}\|\le [7(1+F)+2w_c]d_c\). Transfers still have coordinate sum zero. Substituting this bound into the fixed point proves the modified hypothesis and all other conclusions. For example, decorate every stem in the explicit cherry-ended binary-core family with a two-edge hair at each internal vertex. Then the longest degree-two segment has length at most two, actual pendant chains have usable reach at most two, and the decorated-spine method provides a certificate regardless of the placement of the undecomposed core. For this particular densely decorated example the many-leaf bound may already apply. To make the criterion detect genuinely uncovered examples with no degree-two segment of target-scale length, instead give a single two-edge hair every \(\lceil m^{1/4}\rceil\) internal stem positions. There are \(O(m^{3/4})\) leaves, actual pendant lengths are at most two, and the maximum degree-two segment length is \(O(m^{1/4})\), so the 4105, 4136, 4147 conditions, and the ordinary long-stem test on these stems, do not yield this certificate at linear source size for large \(m\). The decorated condition still applies with \(F=2\), \(B\sim1000m\), \(E\sim1000m\), \(\bar w=2\).
