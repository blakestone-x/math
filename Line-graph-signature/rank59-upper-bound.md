# Rank 59: upper bound by the odd-rank transfer

The line-graph adjacency signature at cyclomatic number 59 is at most 30. The [rank-57 odd transfer](rank57-upper-bound.md) applies with the constructive results at ranks 58 and 57.

The arbitrary-root cubic expansion has order 116. For a bridge, its two positive shore ranks \(a,b\) have opposite parity and sum to 59. The [rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) gives \(s(L(G))\le\lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=30\), including bridges in contracted splitting trees.

The bridge-free unit representative has \(O+2R=116\). A 28-pair acyclic matching gives \(59-1-28=30\) after lifting. If O is zero, take 28 pairs along 56 consecutive vertices of \(C_{58}\). If R is zero, the [subcubic vertex bound](https://arxiv.org/abs/1710.10076) gives at least 29. If a unit can be shortcut without parallel edges, apply the [rank-58 constructive theorem](rank-fifty-eight-exact-max.md) to the simple bridgeless child; undoing the shortcut never loses a pair. Otherwise the [protected-bundle triangle transfers](rank39-upper-bound.md#no-single-unit-is-removable) drop two ranks and add one on restoration, using [rank 57](rank57-upper-bound.md) for 27 pairs.
