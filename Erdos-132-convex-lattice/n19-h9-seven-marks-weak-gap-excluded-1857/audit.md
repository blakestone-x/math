# Independent audit of the last seven nonmatching words

**Verdict:** PASS. Internal mathematical and computational review of these bytes, not external peer review.

```
6f18fcd027553fd85fdbd5a74da7e22407c58d6fe18e8cbefee4b47689538648  theorem.md
480286e8e6ea02e7f726ae60980895a0a6d83c06f42ef907946329f0e6e14395  masks.py
4109aaccaa7f66e48ff53c6e1cbae8c73d5e7c0f0e97493a18f1661cf014a179  turns.cpp
48c87d7c283336fd94739c227735e7ad75501a7039a46c0b8ef5241a24e6777f  replay.txt
```

I reconstructed the seven readings from ordered triples of disjoint diameter edges on the 1848 words rather than the author's six-subset order. The indices are the open entries of the 1856 receipt. Independent list (index, local mode, BPKFQR):
```
3 1 012346
9 2 235671
10 2 542106
11 2 106542
12 1 560123
17 0 106542
22 0 106542
```

The induced marks and diameters are exact. The diameter-angle hypotheses give the .21 cap in modes 0 and 2 and .28 in mode 1. Actual support pairs from 1848 supply both anchors, possibly including the inactive hull site, and at least eight other sites eligible in the six- or seven-known-rank completion. Modes 0–1 have BK before BF clockwise, K left of BQ, and KR before KB, so the positive rotations and equilateral sign agree. In mode 2 BQ follows BF and QP follows QB clockwise: both rotations have negative sign. Thus Δ has the positive quarter-turn term and ε the negative one. P left of BK and Q left of FR give both sign tests; the squared low expansions agree, including PF low in this mode. Interval rules and completion agree with 1856. A fresh GCC C++20 -O2 undefined-behavior sanitizer replay of both masks and turns reproduced the supplied bytes, with zero open counts.

Together with 1852 on the 15 pure words and 1856 on 34 other nonmatching words, this excludes all 56 projected words of 1848. Thus seven unit hull pairs with the weak gap are impossible. The center corollary uses both 1845 (at least six) and 1847 (exactly six forces seven marks and the weak gap), hence at least seven. Both statements require the nineteen-point, exactly-nine-distance, nine-strict-hull-vertex counterexample setting; this does not exclude the strict gap at seven marks or all nonagons.
