# Exact line-graph adjacency signature maximum at cyclomatic number 21

**Theorem.** The maximum adjacency signature of the line graph of a finite connected simple graph of cyclomatic number 21 is **11**, with no limits on graph order, pendant trees, or subdivision lengths. This proves the rank-21 case of Paone–Paone Conjecture 5.4.

## Upper bound

Use the arbitrary-root cubic branch expansion and forest relaxation in [forest-bounds.tex](forest-bounds.tex). If a bridge separates the cubic expansion into ranks $a,b$, they are positive and sum to 21, so they have opposite parity. The [bridge separator](separator-signatures.md) gives the bound $f(a)+f(b)=11$ by the previously proved smaller exact values, including the [rank-20 theorem](rank-twenty-exact-max.md). This applies to both inherited and synthetic bridges, as in the [rank-19 argument](rank-nineteen-exact-max.md#bridge-splits-at-cyclomatic-number-19); pendant trees do not change side ranks.

In the absence of bridges, the cubic expansion is loopless and cannot have a saturated triple bundle, which would be a whole two-vertex component. Suppress every double pair to a degree-two unit. The resulting graph $U$ is connected, simple and bridgeless, by the same [double-pair compression](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness). In particular, parallel links after compression would force either a tiny whole component or a bridge in the expansion. The fictitious unit rank is
$$
 r(U)=|V(U)|-c(U)+2=1+O/2+R=21,
$$
where $O,R$ are the counts of degree-three and degree-two vertices. A nine-edge acyclic matching lifts to a qualifying cubic-expansion matching, giving signature at most $21-1-9=11$.

We use the constructive **nine-edge rank-20 unit theorem**, not its scalar signature. Its domain follows from the [completed rank-20 reduction](rank-twenty-exact-max.md): expanding each degree-two vertex into a double pair produces a bridgeless cubic expansion whose compression is precisely the given simple bridgeless subcubic unit graph, as detailed for rank 18 in the rank-19 proof. The complete rank-20 bridge-free chain and short-seed cases give the matching on this $U$ itself. The [rank-19 unit theorem](rank-nineteen-exact-max.md) similarly gives eight matched edges for the lower-rank unit input below.

- If $O=0$, $U$ is a 20-cycle. Pair 18 consecutive vertices to obtain nine edges with forest endpoints. If $R=0$, $U$ is a connected cubic graph on 40 vertices, so the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) is already sufficient.
- Otherwise suppress unit chains. If one unit can be removed while retaining simplicity, do so. The rank drops from 21 to 20; connectivity and bridgelessness persist because cycles can use the shortened segment. Take the nine-edge rank-20 matching. On reinsertion, keep the matching if the shortened edge is unmatched. If it was matched, replace it by the edge from one old endpoint to the new unit, leaving the other old endpoint unselected. The selected forest only loses the latter vertex and gains a leaf, so nine edges persist.
- If no unit can be removed, all chains have length at most one, and every length-one chain has a length-zero parallel companion. A triple bundle at $O=2$ would carry at most two units, but would require 19 here. At higher orders a triple bundle would be a whole component. Thus there is a $(0,1)$ doubled bundle. Apply the two exact local lifts in the [rank-19 odd-step proof](rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness): if the two exterior endpoints are nonadjacent replace the unit triangle by a single link; if they are adjacent replace the corresponding five-vertex module by a one-unit path. The exterior is connected, and each replacement is simple and bridgeless and drops fictitious rank by two. The smaller rank-19 unit graph has eight acyclic matched edges, and the certified local lift gains one.

This proves the unrestricted upper bound without a new seed enumeration.

## Attainment

The [Paone amplifier construction](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/) with ten modules gives a connected simple root with 95 vertices and 115 edges, so its cycle rank is 21. Its line graph has exact inertia $(63,0,52)$ in positive, zero, negative order. Thus the signature is 11. Both [rational congruence](verify_rank21_witness.py) and a separate [characteristic-polynomial audit](verify_rank21_witness_charpoly.py) reproduce this exactly.

```sh
python3 verify_rank21_witness.py
python3 verify_rank21_witness_charpoly.py
```

The exact polynomial coefficient stream has SHA-256 436c0321c86556636e7bfbcadc4c0e0f19785bb8a832dd3d630e1e552f6f2415.
