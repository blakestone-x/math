# Rank 49: upper bound by the odd-rank transfer

For every finite connected simple graph G of cyclomatic number 49, the adjacency signature of its line graph is at most 25. The framework is the [rank-47 odd transfer](rank47-upper-bound.md), now using the constructive unit theorems at ranks 48 and 47.

The arbitrary-root cubic expansion has order 96. A bridge splits the rank into two positive ranks \(a,b\) of opposite parity with \(a+b=49\). The [bridge and rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md), also after contracting splitting trees, gives
\[
s(L(G))\le \lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=25
\]
by the established upper bounds through rank 48.

For the bridge-free representative, apply the [compression and lift](rank47-upper-bound.md#bridge-free-representative) to a simple connected bridgeless degree-two/three unit graph with \(O+2R=96\). An acyclic matching of size 23 gives \(s(L(G))\le49-1-23=25\). If O is zero, take 23 pairs along 46 consecutive vertices of the 48-cycle. If R is zero, the [subcubic vertex bound](https://arxiv.org/abs/1710.10076) gives at least 24 at cubic order 96.

Otherwise shortcut a degree-two vertex whose neighbors are nonadjacent, if one exists. The resulting simple bridgeless child has rank 48 and the [constructive theorem](rank-forty-eight-exact-max.md) gives 23; undoing the shortcut preserves the matching size. If no unit can be shortcut, use the [two local triangle replacements](rank39-upper-bound.md#no-single-unit-is-removable) at a protected doubled bundle. The all-shortcut-blocked case consists of mark-free links or length-one chains each protected by a companion direct link; returning chains yield bridges and the two-ordinary triple bundle has too few protected units. The triangle replacement drops represented rank by two and gains one on restoration, so the [constructive rank-47 theorem](rank47-upper-bound.md#bridge-free-representative) supplies 22 and gives 23 after restoration.
