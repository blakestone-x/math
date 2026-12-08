# A245212: a finite candidate-free partition at least prime 43

The [previous result](../p47-complete/README.md) bounds the least odd prime by 43 when $v_2(n)=36$ and exactly three distinct odd primes divide $n$. This packet develops the next finite case $p=43$ but **does not exclude it**. No terminal candidate or equality is evaluated.

The [fixed and negative-near proof](fixed-preflight.md) partitions all negative-mixed supports with disjoint finite arithmetic windows. The largest allowable second prime is 509; the next prime 521 is ruled out by the strict raw cutoff, which only tightens at larger primes. An independent trial-prime enumeration reproduces all support counts and ordered tuple digests.

| Negative-mixed branch | Prime supports | Prospective slots |
|:---|---:|---:|
| Fixed | 3,684 | 10,907,703 |
| Near $q=263$, $r\le16,964$ | 1,900 | 7,906,684 |
| Near $q=269$, $r\le6,941$ | 833 | 3,205,449 |
| Near $q=271$, $r\le5,827$ | 707 | 2,624,223 |
| **Total** | **7,124** | **24,644,059** |

The [positive-mixed proof](positive-preflight.md) gives 36 ordinary pairs and five near pairs. Strict corner inequalities handle all 29 exceptions to the simpler low-sigma bound. The documented sign/nonvanishing argument permits the target-divisibility opportunities at $q=251,257$ without assuming a missing coprimality condition. The $q=257$ proof is divided into eight disjoint contiguous prefix ranges, covering $[0,1555)$; it tightens the loose initial envelope without requiring the unbounded actual exponents that a literal floor evaluation might suggest.

| Positive-mixed branch | Prospective slots |
|:---|---:|
| 36 ordinary pairs | 637,372 |
| Near $q=233,239,241,251$ | 8,885,322 |
| Near $q=257$ after refined clipping | 433,040,009 |
| **Total** | **442,562,703** |

The eight refined blocks and the other arithmetic receipts bind the replay scopes by their archival digests. A fresh complete independent replay reproduced all fifteen canonical manifest streams byte-for-byte. They certify only the necessary cover. All subsequent exact terminal exclusion work remains open. The previously proved numerical bound is still 43, not 41.

## Replay

```sh
set -eu
python3 independent-census.py > census-fresh.ndjson
cmp independent-census.ndjson census-fresh.ndjson
cat envelope-manifest.part1 envelope-manifest.part2 > envelope-manifest.ndjson
for branch in fixed negative263 negative269 negative271; do
  timeout -k 1 45 node --max-old-space-size=64 fixed-preflight.js "$branch" > "$branch-fresh.ndjson"
done
for branch in ordinary near-small envelope detail257b1 detail257b2 detail257b3 detail257b4 detail257b5 detail257b6 detail257b7 detail257b8; do
  timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js "$branch" > "$branch-fresh.ndjson"
done
```

Compare the canonical JSON with the saved branch manifests after removing only measured `rssKiB` and `elapsedMs`. The two proof notes give exact scope, hashes and guard rationale.
