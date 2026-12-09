# Rank 61: constructive upper bound by odd-rank transfer

The line-graph adjacency signature at cyclomatic number 61 is at most 31. Apply the [rank-59 odd transfer](rank59-upper-bound.md) with the constructive ranks 60 and 59.

The arbitrary-root cubic expansion has order 120. For a bridge, the shore ranks \(a,b\) have opposite parity and sum to 61, so the [rooted separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) gives signature at most \(\lfloor(a+1)/2\rfloor+\lfloor(b+1)/2\rfloor=31\).

The bridge-free unit representative has \(O+2R=120\). A 29-pair acyclic matching gives \(61-1-29=31\) after lifting. If \(O=0\), take 29 pairs along 58 consecutive vertices of \(C_{60}\). If \(R=0\), the [subcubic vertex bound](https://arxiv.org/abs/1710.10076) gives at least 30. If a unit can be shortcut without creating parallel edges, the [constructive rank-60 theorem](rank-sixty-exact-max.md) gives 29 pairs in the simple bridgeless child; undoing the shortcut never loses a pair. Otherwise the [protected-bundle triangle transfers](rank39-upper-bound.md#no-single-unit-is-removable) drop two ranks and add one on restoration; the [constructive rank-59 bound](rank59-upper-bound.md) gives 28 child pairs.
