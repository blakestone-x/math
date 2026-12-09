# Rank 41: upper bound by the odd-rank transfer

For every finite connected simple graph G of cyclomatic number 41, the adjacency signature of its line graph is at most 21. This argument uses the exact even-rank 40 result and the constructive unit bounds at ranks 40 and 39. The local proof is the same odd-rank transfer as in the [rank-39 upper proof](rank39-upper-bound.md), with the input sizes recorded below to avoid inferring constructive witnesses from a scalar bound.

## Separators and bridges

The arbitrary-root cubic expansion of rank 41 has 80 vertices. A bridge separates positive ranks a,b with a+b=41 and opposite parity. The [bridge and rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) also applies after contraction of splitting trees (a bridge inside a splitting tree gives a one-vertex sum with unchanged shore ranks). The established scalar bounds through 40 give
$$s(L(G))\le f(a)+f(b)\le \lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=21.$$
This includes a rank-1 shore opposite a rank-40 shore.

## Bridge-free representative

The [previous bridge-free compression and lift](rank39-upper-bound.md#bridge-free-compression-and-its-target) produce a simple connected bridgeless degree-two/three unit graph U with O+2R=80 and represented rank 41. Its acyclic matching edges lift to qualifying edges in the cubic expansion, so a matching with nineteen edges yields $s(L(G))\le41-1-19=21$. The lift is structural; the scalar results alone do not imply such a matching.

If O=0, U is a 40-cycle; take nineteen pairs along 38 successive vertices. If R=0, the [Fürst–Rautenbach vertex bound](https://arxiv.org/abs/1710.10076) gives twenty edges in the connected cubic graph of order 80. Otherwise, a degree-two vertex whose neighbors are nonadjacent can be removed by a single simple shortcut. Its bridgeless child has represented rank 40. Use the **constructive** nineteen-edge bound from the [rank-40 proof](rank-forty-exact-max.md); undoing the shortcut never loses a matching edge (take one half of a matched shortcut, omitting the other endpoint).

If no single unit can be shortcut, all suppressed chains have length zero or one, and every positive chain has a companion direct ordinary link. A returning chain would force a bridge, and the two-ordinary triple bundle carries at most two protected units, not the required 39. Thus some doubled bundle has lengths (0,1). Apply the [two local triangle replacements and their lift](rank39-upper-bound.md#no-single-unit-is-removable), one when the outer spoke owners are adjacent and one when they are not. They each lower the represented rank from 41 to 39, preserving simplicity and bridgelessness, and add one on restoration. The [constructive rank-39 result](rank39-upper-bound.md#bridge-free-compression-and-its-target) supplies eighteen acyclic matching edges in either child. This is therefore nineteen in the parent.

The bridge and bridge-free arguments cover every finite connected simple graph of cyclomatic number 41.
