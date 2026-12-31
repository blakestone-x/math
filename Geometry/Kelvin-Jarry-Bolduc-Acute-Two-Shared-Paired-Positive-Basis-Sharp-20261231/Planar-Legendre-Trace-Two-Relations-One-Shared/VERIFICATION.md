# Verification

## Exact replay (standard libraries; no packages needed)

```sh
python -B trig-checker.py
python -B trace-checker.py
node independent-checker.js
```

Author and independent replay of the two Python programs exited zero with the same counts. A separately written BigInt rational JavaScript program independently reproduces both exact trees.

| z | C | Nodes | Leaves | Depth |
|---|---|---:|---:|---:|
| 2/5 | 21/10 | 89 | 45 | 8 |
| 1/2 | 1 | 93 | 47 | 8 |
| 3/5 | 1/2 | 53 | 27 | 7 |
| 7/10 | 1/5 | 155 | 78 | 9 |
| 4/5 | 1/12 | 33 | 17 | 6 |
| 9/10 | 1/60 | 35 | 18 | 7 |
| Total | | 458 | 232 | |

The scalar trace program reports `{'nodes': 451, 'leaves': 226, 'depth': 16, 'counts': {4: 224, 3: 1, 2: 1}, 'status': 'PASS'}`. All branches are exact rational interval decisions; there are no floating acceptance tests. The trig forest identity is 458 = 2·232 − 6; the trace tree identity is 451 = 2·226 − 1. All boxes are covered by closed rational midpoint subdivisions and unresolved depth/budget triggers failure.

Independent JavaScript expected output:
```json
{"trig":[[89,45,8],[93,47,8],[53,27,7],[155,78,9],[33,17,6],[35,18,7]],"trace":[451,226,16,[0,0,1,1,224]]}
```

Two nonauthor analytical reviews reconstructed the planar cone-law and Legendre inequalities, all exact interval bounds, and the arbitrary-tilt weighted one-shared transfer. Independent exact replay reproduced the tables, with a separate BigInt implementation confirming the counts. This is independent internal review, not formal proof-assistant verification or external peer review.

Scope explicitly limited to normalized Gale e=2,r=0 and e=2,r=1, all multiplicities. No complete size 2n−5 or all-size conjecture claim.
