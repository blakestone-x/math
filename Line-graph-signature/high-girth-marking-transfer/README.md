# Eliminating the mark-density gap for a simple high-girth cubic core

**Theorem (conditional only on the previous even rank).** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six, and let U be obtained by once subdividing an arbitrary subset of its links. Let r=1+O/2+R be even, where O is the ordinary order and R is the number of marks. Assume every simple connected bridgeless unit graph of represented rank r−2 has a constructive acyclic matching of at least r/2−2 edges, allowing directly adjacent degree-two units in those child graphs. Then U has an acyclic matching of at least r/2−1 edges, with **no restriction on R/O**. This closes the subdivision-density gap in this ordinary-girth class. It does not assert that the lower-girth, nonsimple-core, or other structural reductions required for a full conjecture induction are closed.

## A stronger mixed transfer

Suppose xy is an **unmarked** ordinary edge that lies in no ordinary two-edge cut, and that x has a marked other link. If both its other links are marked, use the [published mixed transfer](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/rank60-mixed-transfer.md#mixed-local-transfer). We extend it to the case that x's other links consist of exactly one marked link and one unmarked link.

Let a−u−x be the marked path (u is its unit), and let x−b be the remaining unmarked link. In U delete xy. Shorten the x-module a−u−x−b to the edge a−b. In the remaining y-module c−y−d suppress y to the edge c−d; c and/or d can be old units. Schematically:

```
 with xy deleted              child

 a -- u -- x -- b              a -------- b
 c ------- y -- d              c -------- d
```

The ordinary neighbors a,b of x and the two other ordinary owners on the y side are all distinct because a shared neighbor would make an ordinary triangle. Both modules, including their outer ordinary owners, are disjoint. The shortcut a−b is not already present: an old ordinary link a−b would make a triangle through x. If c,d are both ordinaries, a pre-existing c−d similarly makes a triangle through y; if both are units, no two old units are adjacent in the once-subdivided input; if exactly one is a unit, its other ordinary owner is not the other neighbor of y by simplicity of K. The new shortcuts are distinct by the disjointness just proved. K−xy is connected and bridgeless since xy was in no two-edge cut. Suppressing the degree-two path vertices preserves these properties. Two degree-three ordinaries and one old unit are lost, leaving counts (O−2,R−1); the represented rank drops by two. Two adjacent old units may occur in the child and are allowed by the rank input.

**Lift while y is still absent.** If the child matching uses a−b, replace it by a−u and x−b. Otherwise add u−x. If both a,b are selected the old induced shortcut is simply replaced by the entire selected path; if not the new pair has at most one attachment. This is acyclic and gains one edge, and x is always selected.

**Then restore y and xy.** If the child matching does not use c−d, omit y. This removes a possible induced shortcut without adding any selected adjacency through y. Otherwise c−d is an actual edge of the present induced forest. Delete it temporarily. Its endpoints lie in different components; choose one not in x's component, omit the other (it was matched only by c−d), and match the chosen endpoint to y. The new selected node y has only the two selected incidences to x and to the chosen endpoint, in different components of the temporarily cut forest. Hence no cycle is added. The y restoration preserves the pair count and the total lift gains one, as claimed.

## Which marks survive both local transfers?

Use the stronger mixed transfer above and the [published adjacent-mark transfer](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/rank50-o42-o44.md) for a marked edge outside every ordinary two-cut that meets another marked edge. Suppose neither applies. Call an ordinary edge a *cut link* if it belongs to some ordinary two-edge cut; give an ordinary vertex cut-degree q equal to the number of its incident cut links.

* A marked cut link must have q=3 at both endpoints. If such an endpoint had a noncut link, that link would give the adjacent-mark transfer if marked, or the stronger mixed transfer if unmarked.
* A marked noncut link must have q=2 at both endpoints, and be the only mark at each end. The adjacent-mark transfer excludes a second mark there. The stronger mixed transfer excludes any other noncut (unmarked) link at that endpoint. Thus its two endpoints each have exactly one noncut incidence, the marked link itself.

If K has no two-cuts, this classification forces R=0. This includes an ordinary 3-edge-connected seed with any positive marking count: there is always one of the two rank drops. In what follows suppose that at least one two-cut exists.

## Canonical cactus and local sizes

Use the cactus of [Mehlhorn–Neumann–Schmidt, *Certifying 3-edge-connectivity*, Lemma 11 and Section 10](https://arxiv.org/pdf/1211.6553#page=16). Its nonempty blobs are the equivalence classes of **ordinary vertices joined by three edge-disjoint paths in K**; the paths need not stay inside the class. It is not the decomposition into ordinary components produced by deleting all cut links. A blob need not induce a connected graph. The cactus is obtained by contracting these classes and discarding internal links, and each cactus edge corresponds to one original cut link. Its cycles include digons, and every edge belongs to exactly one cycle. Two edges on a common cactus cycle make a two-cut in K, since deleting them disconnects the cactus and the preimages of the resulting two sides are nonempty.

Make the incidence tree T with a node for each cactus blob and each cactus cycle, with incidence when a blob lies on the cycle. It is a tree because the blocks of a cactus here are its cycles, connected along articulation blobs; it can also be obtained by replacing each cycle of a cactus built by successive single-attachment cycles by an incidence star. A cycle node has degree equal to its length (two for a digon); there are no cycle leaves. A blob node of degree d has ordinary boundary 2d, two incidences from each participating cycle, even for a disconnected induced blob. Thus each ordinary blob order n_B is even, nonzero and at least two.

Two cut links at the same ordinary vertex cannot belong to one cactus cycle. Such a pair would be a two-cut, but deleting the common vertex leaves K connected (a bridgeless cubic graph has no cut vertex), and keeping its third edge would connect it back. Thus an all-cut ordinary with q=3 belongs to a blob of degree at least three in T.

The preceding classification now has two disjoint types:
* Type A is a marked cactus edge joining all-cut ordinaries, so its two blob nodes are both branch blobs (degree at least three).
* Type P is an internal marked noncut link whose two q=2 endpoints form an isolated edge component of the induced ordinary blob. Indeed their only internal ordinary incidences are to one another, since all cut links cross canonical blobs. Each such marked pair spends four ordinary cut incidences and occupies two distinct ordinaries. If a blob of degree d contains P_B such pairs, then `4P_B≤2d` and `n_B≥2P_B`. These inequalities do not use connectedness of the induced blob.

A leaf blob of T is a two-shore. It has no type A incidence (no all-cut vertex) and cannot contain type P (only two cut incidences), so every ordinary link incident with it is unmarked. It induces a connected subgraph because any proper ordinary component needs at least two outside edges, and its cut budget is only two. It contains a cycle, since a nonempty cubic forest shore on n vertices and k components has cut n+2k≥3. Hence its order is at least fourteen by the [ordinary girth-six two-shore bound](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible).

A degree-two blob has ordinary boundary four. If it contains a P mark, that isolated edge consumes all four cut incidences, so it is the entire blob: any other ordinary component would have no link to the rest of connected K. Thus such a marked blob has order two and one mark. Every degree-two blob with order greater than two has order at least twelve: if acyclic its induced forest formula would force order at most two, so a cyclic ordinary component has cut at most four (component cuts sum to four), and the [ordinary cyclic cut minima](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/rank38-high-orders/README.md#scope-and-prior-inputs) require order at least twelve. No connectedness is assumed for the blob. Two order-two degree-two blobs cannot neighbor one another across a digon, as each has one internal edge and the two original digon edges must have distinct endpoints within each blob by the two-cut observation. The four links would make an ordinary four-cycle.

### Self-contained short-shore check

For a connected shore \(J\) with order \(n\), size \(m\) and ordinary cut budget \(b=3n-2m\), put \(\delta(v)=3-\deg_J(v)\). If \(J\) has girth at least six, the two depth-two nonbacktracking trees into \(J\) from the endpoints of an edge, without crossing that edge, are disjoint and have no repeated vertex. The full cubic trees have 14 slots. Each endpoint defect loses at most three slots, and each first-neighbor defect at most one. Summing this bound over the rooted edges gives
\[
 m(14-n)\le\sum_v 5\deg_J(v)\delta(v)\le10b:
\]
the endpoint weights sum to \(3\deg_J(v)\delta(v)\), and \(v\) appears as a first neighbor for at most \(2\deg_J(v)\) rooted edges. The second inequality uses \(\deg_J(v)\le2\) whenever its defect is positive. If the shore is cyclic, \(m\ge n\), and the even orders below 14 with \(b=2\), or below 12 with \(b=4\), violate this inequality. To see the finite check, a cyclic shore has \(n\ge6\). The pairs \((n,b)\) to check are \((6,2),(8,2),(10,2),(12,2),(6,4),(8,4),(10,4)\).

A disconnected four-shore has two connected two-shores because every component needs at least two boundary edges, so each of those is cyclic (a nonempty tree shore has \(b=n+2\ge3\)). Thus the same lower bound applies in the disconnected case. For the optional radius-three argument, the two leaf-blob ports are distinct: if both were at one vertex, its sole internal link would be a bridge of \(K\).

## Suppressed incidence tree budget

For the main argument take weight w=6 and leaf minimum 14=3w−4. The same calculation below applies at w=8 with leaf minimum 20, established afterwards. Suppress all degree-two nodes of T to form a tree T_s with L leaf blobs, B_b branch blobs and B_c branch cycle nodes. A skeleton edge stands for an entire path of T. All degree-two blobs of T are partitioned among these paths; all other ordinary vertices belong to leaf or branch blobs.

Each skeleton path has contribution at most w−2 from its degree-two blobs, measured as w times the number of their P marks minus their total ordinary order. Along such a path consecutive degree-two blobs are separated by a degree-two cycle node, hence by a digon. Consequently the number of order-two blobs is at most one more than the number of larger blobs on that path. Each order-two blob contributes at most w−2, and each larger blob contributes at most −12 (it cannot contain P), giving the claimed bound. This includes paths with no degree-two blobs.

Charge the A marks as follows. A type A mark on a digon is part of a direct branch-blob to branch-blob skeleton path consisting of its two blob endpoints and the degree-two cycle node. Charge w for each such marked ordinary link there, up to 2w in total. For a long cactus cycle (length ℓ≥3), charge w/2 to each endpoint incidence of a type A mark, on the corresponding direct branch-blob to branch-cycle skeleton edge. At most two such incidences are charged on any one skeleton edge, so at most w. The two halves charge exactly w for each mark. In both cases an A charge can occur only on a path with **no degree-two blob**, so there is no degree-two contribution to add there.

For each skeleton edge let W_e be its degree-two blob contribution plus its A charges. The total W_e therefore counts wR_A and w times all P marks in degree-two blobs, minus all ordinary vertices in degree-two blobs. Leaf edges have no A charge and W_e≤w−2. Every skeleton edge joining internal nodes has W_e≤2w, with the tighter bound W_e≤w if a branch cycle is an endpoint. Two branch-cycle nodes have no charge between them, so that case is also covered.

If there are **no branch blobs**, there are no A marks or internal branch-blob P marks. The skeleton has L+B_c−1 edges, including the path case B_c=0,L=2 (one edge) and the pure long cycle of blobs (one branch-cycle node with only leaf children). In all of these cases every edge costs at most w−2, so the degree-sum bound B_c≤L−2 gives
`O−wR ≥ (3w−4)L−(w−2)(L+B_c−1) ≥ wL+3w−6 ≥ 5w−6.`

Otherwise root T_s at a branch blob. Edges to child leaves cost at most w−2, to child branch blobs at most 2w, and to child branch cycles at most w. A degree-three branch blob with one P mark has only two of its six cut incidences left, hence has no all-cut ordinary and no incident A charge. Its parent edge costs at most w−2, which refunds w+2 from the 2w budget on that edge. Let z count those special nonroot branch blobs. Accounting for ordinary order and P marks in the branch blobs and the original leaves gives
`
O−wR ≥ (3w−4)L−[(w−2)L+2w(B_b−1)+w B_c−(w+2)z] + Σ_B(n_B−wP_B)
      = (6w−4) + Σ_B[(2w−2)d_B−(6w−4)+n_B−wP_B]
                  + Σ_C[(2w−2)ℓ_C−(5w−4)] + (w+2)z.
`
The second line uses the tree identity L=2+Σ_B(d_B−2)+Σ_C(ℓ_C−2), with sums over branch nodes. There is no double counting of A: each digon mark is charged once and each long-cycle mark exactly by its two half charges.

A branch blob of degree d≥4 has n_B−wP_B≥−(w−2)d/2; its entire node term is therefore at least (3w/2−1)d−(6w−4)≥0. At degree three the node term is n_B−wP_B−2. If unmarked internally it is nonnegative. If P_B=1 then n_B≥4: n_B is even, and the isolated marked pair alone would only have cut four. The term is at least 2−w, absorbed by the refund w+2 unless it is the root. A branch-cycle term is nonnegative because ℓ_C≥3 and w≥6. Thus the whole bound is at least 5w−2 even if the root is special. This proof incorporates disconnected blobs; only their cut incidence counts, isolated marked components, and degree parity were used.

With w=6, every nontrivial cactus residual therefore satisfies `O−6R≥24` (≥28 when a branch blob exists). The separate no-two-cut case has R=0. The [quarter-band theorem](../quarter-band-literal-bound/README.md) applies because `4R<r+44` is equivalent to `O>6R−90`. A bare hexagon or positive marked excess is handled by the earlier transfers, and the present rank input is exactly the constructive input needed there. This proves the high-girth-core theorem for all R.

## Optional stronger residual, independent of the quarter-band improvement

If there is a bare ordinary hexagon, use its [published transfer](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/rank46-o46-o48/README.md#transfers-and-reached-normalization) first. Otherwise every leaf blob, all of whose links are unmarked, has internal girth at least seven. Its two boundary terminals are distinct ordinary vertices of internal degree two, and all its other ordinary vertices have internal degree three. Its order is already at least fourteen, so choose a root at distance at least two within the leaf from both terminals (their closed radius-one neighborhoods have total size at most six). Rooted nonbacktracking paths out to depth three visit distinct vertices by girth seven. A cubic tree would give 1+3+6+12=22 vertices; the only possible deficits before depth three are the two terminals at depth two, each costing one child. Hence the leaf order is at least twenty, as required for the same budget at w=8. That proves `O−8R≥34` for nontrivial cactus residuals (≥38 when a branch blob exists). Even the [older fifth-rank high-order bound](https://github.com/blakestone-x/math/blob/cec9757bbff0b764803c2bd242eec516ecab44bf/Line-graph-signature/linear-high-order-bound/README.md) therefore suffices after this preliminary bare-hexagon transfer, since `5R<r+56` is equivalent to `O>8R−114`.

No marking enumeration or ambient graph census is used.
