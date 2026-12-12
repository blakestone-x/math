# Rank 22: reduction, exact lower witness, and initial cases

**Scope.** The line-graph adjacency signature at cycle rank 22 is at least 11. The unrestricted upper-bound problem reduces to proving a ten-edge acyclic matching in the simple bridgeless cubic short-seed cases on ordinary orders $12,14,16,18,20,22,24,26,28,30$, with $21-O/2$ marked links. Orders 12 and 14 are completely covered here. The broader upper bound is not proved.

## Arbitrary origins and bridges

Use the [cubic expansion and forest bound](../forest-bounds.tex) as in the [unrestricted rank-20 reduction](../rank20-reduction/README.md). If an expansion bridge has even ranks $a,b$ on both sides, the [separator formula](../separator-signatures.md) gives $f(a)+f(b)=11$, using the known smaller even ranks. Otherwise all expansion bridges have odd ranks on both sides. In the resulting block tree, for a block of rank $p$ with $t$ ports, those branches have total rank $22-p$, so $p+t$ is even. If there is a non-loop-leaf bridge, choose one such bridge. For any block, there is an outgoing branch containing a shore of that bridge, and that branch has rank at least three: the only possible rank-one odd side in a cubic single-edge cut has one vertex with a loop. All other branches have rank at least one. Thus $2\le p+t\le20$.

Complete each nontrivial block at its ports by attaching loop leaves, as in rank 20. The earlier even-rank constructive theorems through rank 20 give $(p+t-2)/2$ matching edges without using the artificial loop vertices. A singleton loop block has $p+t=2$ and contributes zero. A singleton block of rank zero would have $t=3$, contradicting the even parity. With $b$ blocks, their matchings have total $(22+2(b-1)-2b)/2=10$ edges. Their union is a qualifying forest matching because no cycle traverses a bridge.

## The short-seed reduction

When all bridges are loop-leaf ones (including none), the same compression produces a simple connected bridgeless unit graph. Its ordinary and unit counts satisfy $O+2R=42$ and $|V(U)|=21+O/2$. The zero-ordinary case is a 21-cycle, with ten acyclic matched edges on 20 consecutive vertices. For $O\ge32$, the graph has at least 37 vertices, so [Fürst–Rautenbach Theorem 2](https://arxiv.org/pdf/1710.10076) gives ten.

The lower-rank witness for a connected simple bridgeless rank-20 unit graph is the [constructive nine-edge matching theorem](../rank-twenty-exact-max.md), not just its scalar signature. Removing two consecutive units from a chain, whenever this preserves simplicity, drops fictitious rank by two. Take nine matched edges from that theorem. Restoring the chain adds one: replace a matched shortened edge by the two outer edges, or add the middle edge if it was unmatched. The induced forest either has an edge replaced by a path, attaches at most once, or gains an isolated matching edge. The remaining double-bundle types have the same rank-drop-two replacements from the earlier [nonsimple seed reduction](../rank20-reduction/README.md#loop-only-unit-graph-and-local-reductions). The local lifts again add one, independently of the ambient rank. Thus, as before, it remains to test only simple cubic short seeds with at most one unit per link. Capacity $21-O/2\le 3O/2$ rules out ordinary order below 12. Ten matching edges would give $s(L(G))\le22-1-10=11$.

[Ordinary order 12](../rank22-o12/README.md) and [ordinary order 14](../rank22-o14/README.md) are verified by complete exact seed and mask coverage.

## Analytic high-girth and cut cases

At ordinary orders 28 and 30, the [earlier nearest-unit girth-five proofs](../rank20-o24-decorated-girth-five.md) apply with four more vertices and the same number of units (seven or six, respectively). Their unit-distance bound still holds because the disjoint radius-two balls would need $7R$ vertices, more than 35 or 36. The tree switches, exceptional-component exclusions, and isolation counts are identical. The remaining effective order in each case grows by four, so the same matching bound gives one more edge. Thus all decorated girths at least five are covered at orders 28 and 30.

At ordinary orders 24 and 26 with decorated girth at least seven, use the [matching contraction argument](../rank20-matching-contraction-girth.md). Its forest budget becomes $(21+h+t)/4$, where a maximum matching has $h$ edges and leaves $t$ ordinary vertices exposed. At order 26 the unit graph has 34 vertices and eight units; the Tutte–Berge deficiency bound gives $h\ge16$. At order 24 there are 33 vertices and nine units, so $h\ge15$; if $h=15$, the incidence matching bound leaves at most two exposed units and hence $t\ge1$. In both cases $h+t\ge16$ and the quotient is triangle-free, giving at least ten acyclic matching edges.

All two-edge cuts at ordinary orders 28 and 30 are also covered. A shore of order at most eight is covered by the earlier full small-side caps (with at most seven marks) using a gain of one from rank 20. Otherwise both shores have at least ten vertices. Allocate any crossing units as pendant leaves to adjacent shores. The [temporary-path lemma](../rank20-last-two-edge-cuts.md) works with the general bounds $|A|\ge4p$ and $|B|\ge4q-1$: it gives $p+1$ edges from the enlarged $A$, and $q$ in $B$ after the port deletion or port-and-neighbor deletion. The residual portions are connected and too large to be exceptional. For total order 35, residues $(0,3)\pmod4$ use this lemma with $p+q=9$, and residues $(1,2)$ use a deletion of one terminal on the residue-2 side then the separate forest bounds. At total order 36, residues $(0,0)$ or $(1,3)$ use the temporary path, and residues $(2,2)$ use a single terminal deletion. Each deletion leaves at most one selected crossing edge. Each of these cases gives ten matching edges.

## Lower witness

Add a square along one bridge to the ten-module amplifier used at rank 21. The connected simple root has 99 vertices and 120 edges, hence rank 22. Its line graph has inertia $(65,1,54)$ with signature 11. Independent rational congruence and the exact characteristic polynomial give the same counts:
```sh
python3 verify_rank22_witness.py
python3 verify_rank22_witness_charpoly.py
```
Polynomial coefficient SHA-256: a485566d8d3c9cf6381c0abdec2c05a8a8ed90d396010dc053f3385e262ae44c.
