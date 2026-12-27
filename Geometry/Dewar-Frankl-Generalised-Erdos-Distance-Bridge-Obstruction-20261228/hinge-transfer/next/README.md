# Three bridges in a path and two bridges with arbitrary attachments

**Branching follow-up.** [Three arms at one center and branching trees of bridges](../star/README.md) treats the other three-bridge shape under additional conditions. The [entry argument](../star/entry.md) links these estimates to the parallel work on subdivisions.

**27 December 2026 · Conditional research drafts for independent review**

**Follow-up for longer paths.** [Four or more bridges in series](longer.md) proposes the lower bound $\gg_{G,\epsilon} n^{v-1}/L^{2(k-1)/3+\epsilon}$ for every fixed $\epsilon>0$ when the contracted tree is a path with $k\ge4$ edges. This uses a rescaled version of the early reduction. For $k=4$ it leaves an arbitrarily small fixed loss in the logarithmic exponent. The two sharp rows below and their inverse consequences have a different scope.

For a connected simple graph $G$ on $v$ vertices, let $\mathcal D_G(P)$ be the set of labeled edge-length lists from injective drawings of its vertices on $P$, an arbitrary set of $n$ distinct points in the Euclidean plane. Delete every bridge of $G$, then contract each remaining component to a vertex and restore the bridges. This gives a tree. Put $L=\log(2n)$.

## Proposed bounds

| Shape of this tree | Lower bound on the number of records |
|---|---|
| Path of two edges | $\gg_G n^{v-1}/L$ |
| Path of three edges | $\gg_G n^{v-1}/L^{3/2}$ |

The [square-grid construction](../../Every-Fixed-Graph-Exact-Square-Grid-Law.md) gives the matching worst-case orders. In either row, an upper bound by a fixed multiple of the displayed scale would force a positive fraction of the points into a bounded-parameter box as in Price's Definition 1.2. In particular they would have bounded additive doubling. The constants may depend on the graph and the fixed multiple.

The second row includes the four-vertex path, two cycles joined by a bridge with a leaf attached to each cycle, and cases where consecutive bridges meet at just one of the two intervening components. The attached blocks may be flexible. The three-edge star has a branching tree and is outside both rows. **The argument does not establish the universal graph formula or the unrestricted strong pinned Erdős problem.** Counting length lists from a union over many drawings need not give a single pin with many radii.

## Dependencies and reading order

These statements depend on intermediate arguments of [Liam Price, *A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)), with changes set out here and in the [hinge notes](../README.md). Price's source is an AI-generated preprint. Its headline assertion about the number of distances alone would not justify these claims. We have not independently established all the inputs. The geometry additionally uses the [dense drawing draft](../../beyond-bridgeless/dense.pdf) and the weak pinned theorem cited there. This is an internal research checkpoint, without external review or a priority claim.

1. **[The three-edge path before the sieve](pathcompression.md).** The restricted comparison bound on a dense segment family forces length energy at least of order $n^3L^{1/10}$ under the small path hypothesis. Smaller thresholds are needed in the field and height arguments.
2. **[The three-edge path after compression](pathmarks.md).** A positive semidefinite comparison on segments charges auxiliary labels only within matching groups. A change of Hölder exponent from $5/4$ to $13/10$ in one summation recovers the rectangle estimate. The iteration gives the proposed sharp order for the path itself.
3. **[Two restricted vertices](coredomains.md) and [alternating walks](alternating.md).** When a bridgeless graph separates successive bridges we insert its drawings into a walk. The cost of comparing their records is bounded independently of how small the terminal pool is, down to any fixed inverse power of $L$ in relative size. Section 6 of the walk note gives a failed shortcut using abstract labels.
4. **[Two bridges](transfer.md).** This is a second route to the result in the [parallel two-bridge draft](../../separated-bridges/two-bridges.md). We trim to a rectangle, allow a small loss in its density exponent and use a nonstationary walk. The proof only needs multiplicity $O(n/s)$ in a common pool of $s$ possible terminal positions. Both routes share substantial inputs.
5. **[Three bridges with two intervening components](three.md).** A period now contains two potentially different connectors. Overlapping consecutive copies on one arm preserves one full marginal entropy. We treat a shared attachment as a special step and bound the sieve weight on long lines separately.
6. **[Further inverse consequences](inverse.md).** With additional inputs from the [parallel work on prescribed roots](../../separated-bridges/core-root.md) and [arithmetic localization](../../separated-bridges/inverse-upgrade.md), the consequences extend beyond the large subset. This step is separate from the two lower bounds.

## Passing from the displayed arguments to the graph

Here is the reduction used for both rows. Let $b=2$ or $3$. Order the components along the contracted path. Keep only the attachment vertex in each end component. In each internal component, if the two attachment vertices agree keep just that vertex. Otherwise keep the chain of full blocks on the route in the block-cut tree between the attachment vertices, as in §5 of the two-terminal note. Each nontrivial block is 2-connected since the component is bridgeless. The rest meets the chain only in rooted branches. The resulting graph $J$ consists of the $b$ bridges and the retained vertices and chains. Let $j=|V(J)|$.

Each omitted part can be grouped with the other branches at its root as a connected bridgeless graph $B$ attached at one vertex of $J$. For each such graph on $h$ vertices, by Theorem 1 of the dense drawing draft with small fixed loss, outside an arbitrarily small fixed fraction of root images there are at least $n^{h-1}/2$ retained drawings at that root with bounded multiplicity per record. This follows by averaging the number of discarded drawings. Forbidding up to $v$ additional positions distinct from the root costs $O_G(n^{h-2})$ assignments. Thus $\gg_G n^{h-1}$ local records remain for every such root image and every choice of forbidden positions.

Intersect the good root sets, choosing the losses so this leaves a common set $P_0$ of at least $n/2$ points. For each record of $J$ in $P_0$ fix one placement and extend one omitted part at a time, avoiding all occupied positions except the common root. Different choices of local records give different complete records, since each step uses new labeled edges. Consequently

$$
 |\mathcal D_G(P)|\gg_G n^{v-j}|\mathcal D_J(P_0)|.
$$

For $b=2$ use the [original hinge transfer](../README.md) if the middle attachment is shared, and [the two-bridge argument](transfer.md) otherwise. For $b=3$ use [the path reduction](pathmarks.md) when both internal components reduce to a point, and [the extension](three.md) otherwise. These yield precisely the two displayed exponents. Conversely if the original count is at most a fixed multiple of its scale, the same is true for $J$ on $P_0$ with a changed constant. The inverse conclusion for $J$ therefore applies within $P$.

## Verification and limits

Run `python3 check_series.py` in this directory. The [script](check_series.py) and [recorded output](series-results.txt) use exact integer counts and rational parameter comparisons. Nine examples on eight points compare enumeration with matrix products, including a singleton, a flexible four-cycle, two triangles, and collinear points. The comparison for ordinary labels is an equality on relaxed walks. Local injectivity can only lower the collision count. Separate checks test the weighted comparison and the abstract matching obstruction. The [earlier checks](../verification.md) cover the hinge inputs and the finite mixture calculation.

Separate internal reads checked the terminal-domain rotation estimate, the entropy and singleton transitions, the substitutions in the two compression arguments, and the exceptional matrix and line estimates. They prompted an explicit change to the generation threshold in the relaxed sieve. In §28 the old energy upper bound would save an exponent of $0.12$ against a required $0.1201432$ for the enlarged graph. The proposed new exponent gives $1.8/13>0.1201432$. The arithmetic checks in the script confirm these comparisons.

These checks cannot certify the imported asymptotic arguments. Priorities for independent review include the inherited path and cycle exclusions in the two-terminal lemma, the smaller motion cutoff inside Price's Proposition 4.1, the congruence and two-orientation estimates in §§23–28, and uniformity of the parameter improvement through §§29–32. A failure in the shared inputs could affect both rows. The extra prescribed-root and Goel dependencies apply only to the further inverse conclusions.

A specific obstacle to continuing this argument unchanged is the ordinary path inequality in [§5 of the walk paper](../hinges.pdf). For a dense family its denominator is $q(\sqrt L+L^{2/3}q^{1/3})^{k-1}$. At $k=4$ even $q=1$ gives order $L^2$, matching the proposed denominator. The small-record hypothesis then fails to force a positive power of $L$ in $q$ by this inequality, and the first compression step loses its margin. A branching star separately needs control of three lengths at the same center.

[Project index](../../README.md) · [Hinge proof map](../README.md)

