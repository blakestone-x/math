# All heavy eight-side marks in the two-edge-cut transfer

The [older eight-side result](../rank20-heavy-eight-side/README.md) covers all eight- and nine-mark profiles, and the [earlier cap seven](../rank-eighteen-port-refinement.md#two-edge-cuts) covers every lower mark count. This supplement completes the two remaining possibilities: ten or eleven of the eleven internal links marked once.

Use the same 68 rooted deletions from the pinned 16-type cubic bridgeless order-eight catalogue. Keep both outside port choices arbitrary, leaving any units on cut links in the exterior. With s internal units, replacing the order-eight module by a path with $s+2$ internal units lowers fictitious rank by two and preserves simplicity and bridgelessness as in the earlier theorem. The local matching profile must lift all feasible outside states with one extra matching edge, using only a subset of the previously occupied ports and introducing no new connection. Its verified comparisons pass for all 748 exact-ten and 68 exact-eleven assignments, with independent literal DSU profiles on all and 272 additional exact endpoint checks. Thus the portable eight-side transfer covers any marking distribution.

```sh
set -eu
g++ -O3 -std=c++20 verify.cpp -o verify
python3 check.py
```
