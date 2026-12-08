# A245212 at exact v₂=36: all fixed supports with least odd prime 59

**Theorem.** None of the 1,284 fixed ordered three-odd-prime supports with least odd prime 59 in the [exact dispatch](../a245212-v2-thirtysix-fixed-p59-preflight.md) yields an A245212 solution with exact 2-adic valuation 36. This does not include the nonfixed near pair (59,97).

The earlier [fixed-support proof](../a245212-v2-thirtysix-fixed-high-terminal.md) supplies the monotone first- and second-axis disjoint partitions and the one-possible-exponent terminal identity. The p=59 coefficient estimates are rechecked in the executable. The exact preflight freezes 1,284 ordered rows; the single-support [pilot](pilot.md) owns original row 340, (59,101,2477), and excludes its three rays. The other **1,283** supports are physically partitioned into **41** blocks with at most 80 supports and 55,000 rays per call. Their exact row bytes, quotas and prospective coefficient and power bounds are verified before use. Each block binds all disjoint owner windows by a digest before evaluating any ray.

The remainder has **80,432** owner windows and **2,033,551** rays. Of these, 15,353 fell below the last owner's minimum exponent, 252,256 failed the necessary valuation bit bound, and 1,765,941 failed exact power divisibility. The final ray, `2^36·59^5·107^3·109`, had the nonzero original residual `-23124481547479465291596825630` and signed scaled residual `-269723952769800483161185374148320`. The separate Python audit recomputes every remainder ray from the literal local weighted divisor sums and checks all per-support ray digests, gate partitions, maximum sizes, and exact residuals. It does not reuse the JavaScript closed forms for the divisor sums.

Together with the [seven ordinary-positive exclusions](../p59-ordinary-positive/README.md), this leaves only (59,97) for least odd prime 59; the full v₂=36 problem is not closed.

## Replay
```sh
set -eu
mkdir -p exact-remainder
for b in $(seq 1 17); do
  timeout -k 1 45 node --max-old-space-size=64 ../verify_v2_thirtysix_fixed_p59_preflight.js 59 block "$b" > "block59-$b.ndjson"
done
python3 freeze-fixed.py
timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p59_pilot.js 59,101,2477 > pilot-fresh.ndjson
python3 -c 'import json; a=json.load(open("pilot-fresh.ndjson")); a.pop("rssKiB"); a.pop("elapsedMs"); print(json.dumps(a,separators=(",",":")))' > pilot-canonical.ndjson
cmp pilot-receipt.ndjson pilot-canonical.ndjson
for j in $(seq 1 41); do
  timeout -k 1 45 node --max-old-space-size=64 verify-fixed.js "59-$j" < "b$j.ndjson" > "exact-remainder/r$j.json"
  timeout -k 1 45 node --max-old-space-size=64 export-owners.js "59-$j" < "b$j.ndjson" > "w$j.ndjson"
done
python3 collect-fixed.py > receipts-fresh.ndjson
cmp canonical-fixed-receipts.ndjson receipts-fresh.ndjson
python3 audit-fixed.py 1 41 > audit-fresh.ndjson
cmp independent-fixed-audit.ndjson audit-fresh.ndjson
```
