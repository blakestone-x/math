# Exact v₂ = 36 and three odd primes: least odd prime at most 47

**Theorem.** Suppose $H(n)+\sigma(n)=2n\tau(n)$, where $H(n)=\sum_{d\mid n}d\tau(d)$, and $v_2(n)=36$ with exactly three distinct odd prime divisors. Then the least odd prime divisor is at most **47**.

The [previous cutoff](../p59-q97-complete/README.md) gave least odd prime at most 53. The [exact least-prime-53 partition](../p53-ordinary-complete/fixed-preflight.md) has 1,260 fixed negative-mixed supports and fourteen ordinary-positive pairs, with no near pairs. The [complete ordinary proof](../p53-ordinary-complete/README.md) already eliminates all fourteen ordinary-positive pairs across 388,402 slots. This packet eliminates every remaining fixed case. Since 47 is the prime immediately preceding 53, the conclusion follows.

The original fixed support at ordinal 488, $(53,131,1361)$, is excluded by an [independently reproduced four-slot pilot](../p53-ordinary-complete/pilot-and-remainder.md). The disjoint fixed remainder has 41 authenticated selectors, 1,259 supports, 83,387 windows and **2,106,146** slots. The guarded [fixed proof](fixed-remainder-proof.md) rederives and pins all 41 owner digests in candidate-free model mode before using the exact axis to recover any exponent. The resulting gates account for all fixed remainder slots:

| Gate | Count |
|:--|--:|
| Recovered exponent outside its disjoint owner window | 16,201 |
| Nonzero coefficient too small for the required prime power | 260,608 |
| Exact nondivisibility by the recovered prime power | 1,829,337 |
| Any other gate or surviving equality comparison | 0 |
| **Fixed remainder** | **2,106,146** |

Root replay freshly executed all 41 model and exact checks and agreed byte for byte with the canonical receipt union, including the packet, owner, gate and ordered ray digests. Together with the pilot and ordinary proof this exhausts 2,494,552 retained slots. This is a least-prime cutoff, not a classification of the cases at 47 or below.

```sh
set -eu
prior=../p53-ordinary-complete
timeout -k 1 45 node --max-old-space-size=64 "$prior/catalog.js" fixed "$prior/fixed-preflight.js" > fixed.catalog
python3 fixed-runner.py --catalog fixed.catalog --manifest "$prior/fixed-selectors.ndjson" \
  --worker fixed-worker.js --mode exact --lo 1 --hi 41 --exact-scope p53-fixed:1-41 \
  --out root-exact > full-replay.ndjson
head -n -1 full-replay.ndjson > replay-union.ndjson
cmp replay-union.ndjson fixed-exact-union.ndjson
```
