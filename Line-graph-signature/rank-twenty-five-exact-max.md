# Exact line-graph adjacency signature maximum at cyclomatic number 25

**Theorem.** The maximum line-graph adjacency signature among all finite connected simple graphs of cyclomatic number 25 is **13**. This is the rank-25 case of Paone–Paone Conjecture 5.4.

If the [arbitrary-root cubic expansion](forest-bounds.tex) has a bridge, it splits into positive cycle ranks $a,b$ with $a+b=25$. Their parities differ. The smaller exact results, including [rank 24](rank-twenty-four-exact-max.md), give $f(a)+f(b)=13$. The [bridge separator](separator-signatures.md) therefore proves the upper bound in this case, including synthetic bridges.

Otherwise use the [bridge-free compression](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness) to a connected simple bridgeless unit graph with $1+O/2+R=25$. We need an eleven-edge acyclic matching, which gives $s(L(G))\le25-1-11=13$. If $O=0$, pair 22 consecutive vertices of the 24-cycle. If $R=0$, apply the [Fürst–Rautenbach theorem](https://arxiv.org/pdf/1710.10076) to the connected cubic graph on 48 vertices.

For mixed degrees apply exactly the [rank-23 odd step](rank-twenty-three-exact-max.md#unrestricted-upper-bound). If one degree-two unit can be removed by shortcutting its two links while preserving simplicity, the rank-24 constructive matching input supplies eleven edges. It lifts without loss: keep it if the new direct link was not matched; otherwise match an endpoint to the reinserted unit and release the other endpoint. If no unit can be removed, all returning chains are impossible by bridgelessness, all subdivided chains have exactly one unit, and each has a direct parallel companion. A triple bundle would use the whole graph and at most two units, contrary to the rank equation. A $(0,1)$ doubled bundle has the two [certified local replacements](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness), selected according to adjacency of its exterior endpoints. They lower fictitious rank by two and gain one edge on restoration. The [rank-23 constructive input](rank-twenty-three-exact-max.md) gives ten edges in the replacement. This proves the upper bound.

For attainment use the twelve-module amplifier of the same form as the rank-23 witness. The root has 113 vertices, 137 edges and cycle rank $137-113+1=25$. Exact rational congruence and an independent characteristic-polynomial audit agree that its line-graph inertia is $(75,0,62)$, so its signature is 13.

```sh
python3 verify_rank25_witness.py
python3 verify_rank25_witness_charpoly.py
```

The coefficient stream's SHA-256 is `fde594655efc715b902ce4397d5daf2f084440ad5bae2b08fd1e2432a4bde1f7`.
