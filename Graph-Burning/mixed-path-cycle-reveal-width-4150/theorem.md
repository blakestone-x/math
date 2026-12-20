# Path components, not cycle components, set the persistent reveal cost

## Theorem

Let \(G\) be a finite simple graph of maximum degree at most two, on \(n\) vertices. Put \(t=\lceil\sqrt n\rceil\), let \(q\) be its number of components, and let \(p\) count its path components. Suppose every component has at least \(2000t\) vertices. In persistent liminal burning, under either reveal-slot convention in [4149](../sharp-burning-scales-4149/theorem.md),
\[
 b(G)=t,\qquad k^*(G)=\Theta((p+1)t)
\]
with absolute constants. In particular arbitrarily many long cycle components do not change the square-root order of the required width. In contrast, each path component contributes to the order of the width. For square order and \(p\ge1\), the lower bound strengthens to \(k^*(G)\ge 2p(t-1)+1\). This does not assert the leading constant for either class.

## Upper bound

Write \(N=t^2\). We have \(q\le t/2000\) by summing the minimum component sizes. Enlarge \(G\) to a virtual \(N\)-vertex graph by appending the \(N-n<2t\) dummy vertices to one path's endpoint, or by subdividing an edge of one cycle if there is no path. The contraction to \(G\) fixes all real vertices and maps neighbors to neighbors or equal vertices. In a virtual tiling, a tile of length \(2u-1\) means a consecutive interval (possibly crossing the indexing seam on a cycle); its midpoint is the source in round \(t-u+1\).

For \(t<20000\) or \(p>t/10000\), width \(n\le 20000(p+1)t\) is enough: the partition lemma of 4149 applies with \(q\) component sizes since \(10^6q\le500t\), and the resulting tiling projects to a valid schedule in \(t\) rounds. Assume henceforth \(t\ge20000\) and \(p\le t/10000\). Put
\[
 r=\lfloor t/10000\rfloor,\qquad T=1500t,\qquad
 k=\min(n,\max(\lceil N/r\rceil,10000(p+1)t)).
\]
Then \(k\le20000(p+1)t\). If \(k=n\) the same argument as above applies, so take \(k<n\).

In each early round \(i<r\), place the next largest tile. On a path or a cycle in which some tile was already placed, require at least \(T\) unoccupied vertices on each side within the current gap. On an untouched cycle every real midpoint is permissible subject to the ordinary burning and reveal rules: placing the tile anywhere leaves one gap of size at least \(2000t-(2t-1)\ge T\). Before early round \(i\), the number of guarded gaps is at most \(p+i-1\): each previous move increases that count by at most one, including the first tile on an untouched cycle.

The occupied area is at most \(2t(i-1)\); in a guarded gap the geometric restrictions eliminate at most \(2T+2t=3002t\) possible midpoints; we also exclude at most \(2t\) dummies and at most \(i^2-1\) actually burned real vertices before selection. The latter follows by summing the source-ball sizes on the real maximum-degree-two graph. Thus at most \(3002pt+3007it\) real midpoint positions are unusable. This is less than \(ik\), since \(k\ge10000(p+1)t\) and \(i\ge1\); it is less than \(n\), by \(p,i\le t/10000\) and \(n\ge t^2-2t+2\). As in 4149, after reveal \(i\) at most \(\max(n-ik,0)\) real vertices are both unrevealed and unburned. Therefore an eligible real midpoint is available at each early step.

At reveal \(r\) every real unburned vertex has been revealed. Regard each remaining gap and each untouched cycle as a bin. Their count is at most \(q+r-1\), their sizes are at least \(T\), and they sum to the length of the complete prefix of remaining tiles. Since \(q+r\le(1/2000+1/10000)t\), we have \(T\ge10^6(q+r)\). Apply the partition lemma of 4149 (or conservation if one bin), and tile the gaps linearly and the untouched cycles cyclically. Follow the projected centers in order, using any legal real source if the projected midpoint already burns. Containment of projected virtual fire follows by induction: along each virtual edge the real images are identical or adjacent, and each projected prescribed source is either already served or now lit. Consequently the real graph finishes by round \(t\). Conversely \(h\) rounds burn at most \(h^2\) vertices on any graph of maximum degree two, so \(b(G)=t\).

## Lower bounds

**Path components.** Suppose \(p\ge1\), and put \(w=\lfloor t/2\rfloor-4>0\). In every path component take the first and last \(w\) vertices, forming an endpoint set \(B\) of size \(2pw\). The Saboteur can keep the first four reveals inside \(B\) if \(4k+15\le |B|\): before reveal \(i\le4\) at most \((i-1)k\) vertices have been revealed and at most \(i^2-1\le15\) vertices have already burned. This crude bound suffices even under the unburned-only reveal rule. Thus each of the first four sources, if present, is less than \(w\) edges from an endpoint. Relative to the unrestricted capacity \(2(t-i)+1\) of the \(i\)th source, it loses at least \(t-i-w+1\) vertices to endpoint truncation. Absence of a source has an even larger loss. The four losses sum to at least \(4t-4w-6>2t-2\). As the slack \(t^2-n\le2t-2\), the real graph cannot finish in \(t\) rounds. Hence \(k^*(G)>\lfloor(2pw-15)/4\rfloor\); this is of order \((p+1)t\) when \(p\ge1\) and \(t\ge2000\) as forced by the minimum component size in a nonempty graph. At square order it suffices to reveal only within the first and last \(t-1\) vertices of each path at round one, forcing any first source to truncate, which gives the stronger stated bound.

**Only cycle components.** Order the cycles and give each a fixed starting point and clockwise order. At each reveal take the earliest admissible vertices in that order over the whole graph. The union of revealed and burned vertices is a union of completed cycles and one partial arc in the next cycle, with all following cycles empty. Indeed propagation can only enlarge the partial arc by at most two vertices, and any revealed vertices outside the previous union are an initial segment of the remainder in the fixed order. After reveal \(j\) the union has size at most \(jk+2(j-1)\) and contains every source through round \(j\). Its radius-\((t-1)\) enlargement adds at most \(2(t-1)\) vertices, as only the partial arc can grow. If the graph finishes at round \(t\), the last \(t-j\) sources cover at most \((t-j)^2\) vertices. Setting \(d=t^2-n\) therefore yields the same necessary inequality as for a single cycle:
\[
 k\ge 2t-j-2-\frac{d+2t-4}{j}.
\]
Choosing \(j\) nearest \(\sqrt{d+2t-4}\) gives \(k\ge 2t-4\sqrt t-O(1)\) across all orders, proving the cycle-only case.

## Context

The ordinary burning model and both reveal conventions are as in [Bonato et al.](https://doi.org/10.1016/j.disc.2026.115198), [Ambrose et al.](https://arxiv.org/html/2509.20572v2#S3), and 4149. Here the persistent game is extended to disconnected graphs by the same global reveal and source rules. Tan and Teh's [ordinary path-forest paper](https://dmtcs.episciences.org/13943) does not concern this reveal width. The proof applies the exact-bin packing lemma of 4149, with the new distinction between unopened cycles and guarded path gaps; the adversary can charge all path endpoints simultaneously. Targeted searches did not locate a matching component-dependent width theorem. The argument was independently reviewed internally, not externally peer-reviewed.
