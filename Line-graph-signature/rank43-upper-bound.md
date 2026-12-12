# Rank 43: upper bound by the odd-rank transfer

For every finite connected simple graph G of cyclomatic number 43, the adjacency signature of its line graph is at most 22. This argument uses the exact even-rank 42 result and the constructive unit bounds at ranks 42 and 41. The local proof is the same odd-rank transfer as in the [rank-41 upper proof](rank41-upper-bound.md), with the input sizes recorded below to avoid inferring constructive witnesses from a scalar bound.

## Separators and bridges

The arbitrary-root cubic expansion of rank 43 has 84 vertices. A bridge separates positive ranks a,b with a+b=43 and opposite parity. The [bridge and rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) also applies after contraction of splitting trees (a bridge inside a splitting tree gives a one-vertex sum with unchanged shore ranks). The established scalar bounds through 42 give
$$s(L(G))\le f(a)+f(b)\le \lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=22.$$
This includes a rank-1 shore opposite a rank-42 shore.

## Bridge-free representative

The [previous bridge-free compression and lift](rank41-upper-bound.md#bridge-free-representative) produce a simple connected bridgeless degree-two/three unit graph U with O+2R=84 and represented rank 43. Its acyclic matching edges lift to qualifying edges in the cubic expansion, so a matching with twenty edges yields $s(L(G))\le43-1-20=22$. The lift is structural; the scalar results alone do not imply such a matching.

If O=0, U is a 42-cycle; take twenty pairs along 40 successive vertices. If R=0, the [Fürst–Rautenbach vertex bound](https://arxiv.org/abs/1710.10076) gives twenty-one edges in the connected cubic graph of order 84. Otherwise, a degree-two vertex whose neighbors are nonadjacent can be removed by a single simple shortcut. Its bridgeless child has represented rank 42. Use the **constructive** twenty-edge bound from the [rank-42 proof](rank-forty-two-exact-max.md); undoing the shortcut never loses a matching edge (take one half of a matched shortcut, omitting the other endpoint).

If no single unit can be shortcut, all suppressed chains have length zero or one, and every positive chain has a companion direct ordinary link. A returning chain would force a bridge, and the two-ordinary triple bundle carries at most two protected units, not the required 41. Thus some doubled bundle has lengths (0,1). Apply the [two local triangle replacements and their lift](rank39-upper-bound.md#no-single-unit-is-removable), one when the outer spoke owners are adjacent and one when they are not. They each lower the represented rank from 43 to 41, preserving simplicity and bridgelessness, and add one on restoration. The [constructive rank-41 result](rank41-upper-bound.md#bridge-free-representative) supplies nineteen acyclic matching edges in either child. This is therefore twenty in the parent.

The bridge and bridge-free arguments cover every finite connected simple graph of cyclomatic number 43.
