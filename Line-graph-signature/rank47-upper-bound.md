# Rank 47: upper bound by the odd-rank transfer

For every finite connected simple graph G of cyclomatic number 47, the adjacency signature of its line graph is at most 24. This argument uses the exact rank-46 theorem and the constructive unit bounds at ranks 46 and 45. The local proof is the same odd-rank transfer as in the [rank-45 upper proof](rank45-upper-bound.md), with the input sizes recorded below to avoid inferring constructive witnesses from a scalar bound.

## Separators and bridges

The arbitrary-root cubic expansion of rank 47 has 92 vertices. A bridge separates positive ranks a,b with a+b=47 and opposite parity. The [bridge and rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) also applies after contraction of splitting trees (a bridge inside a splitting tree gives a one-vertex sum with unchanged shore ranks). The established scalar bounds through 46 give
$$s(L(G))\le f(a)+f(b)\le \lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=24.$$
This includes a rank-1 shore opposite a rank-46 shore.

## Bridge-free representative

The [previous bridge-free compression and lift](rank45-upper-bound.md#bridge-free-representative) produces a simple connected bridgeless degree-two/three unit graph U with O+2R=92 and represented rank 47. Its acyclic matching edges lift to qualifying edges in the cubic expansion, so a matching with twenty-two edges yields $s(L(G))\le47-1-22=24$. The lift is structural; the scalar results alone do not imply such a matching.

If O=0, U is a 46-cycle; take twenty-two pairs along 44 successive vertices. If R=0, the [Fürst–Rautenbach vertex bound](https://arxiv.org/abs/1710.10076) gives twenty-three edges in the connected cubic graph of order 92. Otherwise, a degree-two vertex whose neighbors are nonadjacent can be removed by a single simple shortcut. Its bridgeless child has represented rank 46. Use the **constructive** twenty-two-edge bound from the [rank-46 proof](rank-forty-six-exact-max.md); undoing the shortcut never loses a matching edge (take one half of a matched shortcut, omitting the other endpoint).

If no single unit can be shortcut, all suppressed chains have length zero or one, and every positive chain has a companion direct ordinary link. A returning chain would force a bridge, and the two-ordinary triple bundle carries at most two protected units, not the required 45. Thus some doubled bundle has lengths (0,1). Apply the [two local triangle replacements and their lift](rank39-upper-bound.md#no-single-unit-is-removable), one when the outer spoke owners are adjacent and one when they are not. They each lower the represented rank from 47 to 45, preserving simplicity and bridgelessness, and add one on restoration. The [constructive rank-45 result](rank45-upper-bound.md#bridge-free-representative) supplies twenty-one acyclic matching edges in either child. This is therefore twenty-two in the parent.

The bridge and bridge-free arguments cover every finite connected simple graph of cyclomatic number 47.
