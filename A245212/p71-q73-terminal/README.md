# A245212 at exact v₂ = 36: the ordinary-positive pair (71,73) is excluded

There is no solution of `H(n)+σ(n)=2nτ(n)` of the form `n=2^36·71^b·73^c·r^d`, with prime `r>73` and positive exponents. This proof is only for the ordinary-positive pair. The [exact arithmetic reduction](../a245212-v2-thirtysix-p71-q73-preflight.md) divides all possibilities into 94 disjoint prefixes and 333,601 prospective exponent slots. It supplies complete finite bounds, so exhausting those slots excludes unbounded exponents as well.

For a fixed exponent slot let `Hp`, `Sp` be the H and sigma prefix factors including the dyadic factors, and let `Wp` be the normalized target prefix. Write `D=d+1`, `g=D(Wp−Hp)−Sp`, and `N=d·Hp+Sp`. Equality requires `g>0` and the unique last base `r=ceil(N/g)`, by the last-base recovery proof in the preflight. We reject below-order and above-certified-cap values, then exact proper small-prime divisors. For the remaining candidates put `w=r−1` and `Z=w·Sp−Hp`. The equality implies `r^d | Z`: multiplying the divisor identity by `w²` gives the signed residual `(r·r^d−1)Z−wD·r^d·(w·Wp−r·Hp)`. If a candidate passes divisibility, the checker computes both signed exact residual forms and asserts the scaling identity before deciding whether equality holds. No candidate reached that final test. No probabilistic primality test is used; the necessary gates already suffice.

| Gate | Rejected slots |
|---|---:|
| Nonpositive gap | 458 |
| Last base below 79 | 37 |
| Proper small divisor | 291,011 |
| Exact last-power divisibility obstruction | 42,095 |
| **Total** | **333,601** |

The two smallest pilot rows (60 and 106 slots) and seven disjoint remainder selectors are checked separately. The final independent Python audit reconstructs each local divisor sum by direct summation instead of the JavaScript closed forms, uses exact ceiling and divisibility arithmetic, and reproduces all 94 exact ray digests.

## Replay

Copy the [pinned preflight receipt](../a245212-v2-thirtysix-p71-q73-preflight-receipt.ndjson) to `bounds.ndjson` in this directory. The checked-in deterministic outputs need not be overwritten:

```sh
for p in 73,8 73,47; do timeout -k 1 45 node --max-old-space-size=64 pilot.js "$p"; done > pilots-replay.ndjson
cmp pilots-replay.ndjson replay.ndjson
for j in 1 2 3 4 5 6 7; do
  timeout -k 1 45 node --max-old-space-size=64 remainder.js "$j" > "selector-$j-replay.ndjson"
  cmp "selector-$j-replay.ndjson" "independent-batches/$j.ndjson"
done
timeout -k 1 45 python3 audit.py
```

The preflight receipt SHA-256 is `1000943453fb835e90d68a4c89e36c5a1abebd6cb1b74ffa97b379c7bee3dcc2`, and the remainder plan SHA-256 is `df552ee516b489d401a10d3e969787fbc21e04a9f50de5160b726ebbac30ced7`. No selector repeats either pilot row. The last-prime bound of 79 uses that there is no prime strictly between 73 and 79.
