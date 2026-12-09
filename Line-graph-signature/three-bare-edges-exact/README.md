# Exact acyclic matching with any three bare edges

**Theorem.** Let $K$ be a finite simple connected bridgeless cubic graph on $O$ vertices. Leave any three edges bare and subdivide every other edge once, forming $U$. The largest acyclic matching of $U$ has exactly $O-2$ edges, where an acyclic matching means that the graph induced by all matched endpoints is a forest. There is no condition on whether the three edges form a cut or on the girth. This strengthens the constructive analysis of these representatives; it does not change the scalar line-graph signature bound.

## An incidence bound for any number of bare edges

This part applies to any simple subcubic original with a set of $s$ bare edges. For a nonempty acyclic matching let $x$ be the number of exposed original vertices, $b$ the number of matched bare edges, and $k$ the number of selected subdivision vertices. Every selected subdivision vertex is matched to an original, so $k+2b=O-x$, and the matching has $m=k+b=O-x-b$ edges.

Before accounting for exposed original vertices, the $k$ selected subdivision vertices contribute $2k$ incidences to original vertices, and the $s$ bare edges contribute $s$ edges. Omitting the $x$ exposed originals removes at most $3x$ of those edges because the original is subcubic. A bare edge with two exposed endpoints is removed only once, so counting incidences gives a valid upper bound on removals. With $c\ge1$ components in the selected forest, its $2k+2b$ vertices therefore give
$$
2k+s-3x\le 2k+2b-c,\qquad s+c\le3x+2b.
$$
For $s=3$, the right side is at most $3(x+b)$, proving $x+b\ge2$ and $m\le O-2$. An empty matching also obeys this upper bound for a simple cubic original.

## Toggling one subdivision

An acyclic matching can lose at most one edge when a once-subdivided edge becomes bare. If its subdivision vertex was matched, drop that matching edge; an original endpoint of the now-bare edge has been exposed, so the bare edge contributes no induced edge. If the subdivision vertex was exposed, the induced forest changes only by a possible single added edge between the original endpoints. If that edge creates a cycle, drop the matching edge incident to one of its endpoints, removing the added edge and the cycle. Otherwise keep the matching.

Conversely, subdividing a bare edge never decreases the acyclic matching number. If it was not a matching edge, retain the old set of matched endpoints, for which the old bare edge is simply removed. If it was matched, match one endpoint to the new subdivision vertex instead and expose the other original. The induced graph becomes a subforest of the previous forest with a pendant attached. Together the two directions show that adding a subdivision raises the acyclic matching number by either zero or one.

## Constructing the lower bound

If some two of the three chosen bare edges do not form a two-edge cut, temporarily subdivide the third. The [two-bare-edge theorem](../odd-two-bare-edge-exact/README.md) gives an acyclic matching of size $O-1$. Returning the third edge to bare loses at most one by the preceding lemma, giving $O-2$ in $U$. If every pair of the three edges is a cut, the [single cut-class theorem](../one-series-class-bare-matching-exact/README.md) gives $O-\lfloor 3/2\rfloor-1=O-2$ directly. This proves the lower bound without invoking rank induction.

The companion exact audit checks all three-bare markings of all simple connected bridgeless cubic graphs at orders 4, 6 and 8 up to isomorphism. It additionally tests a 12-original cyclic chain of three $K_4$-minus-edge modules, where all three bare edges are pairwise cut partners. Neither audit is needed by the all-order proof.
