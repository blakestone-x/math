# A245212: seven nonfixed `v₂=36` prime pairs with least odd prime 59

There are no solutions of the form `2^36 59^b q^c r^d` with positive exponents, primes `59<q<r`, and `q∈{61,67,71,73,79,83,89}`. This is a proof by exact reduction and finite enumeration. It does not exclude the positive-near pair `(59,97)` or the fixed three-prime supports.

The [fixed-support dispatch](../a245212-v2-thirtysix-fixed-p59-preflight.md) classifies the seven pairs as ordinary positive. Apply the [ordinary-positive bounds](../a245212-v2-thirtysix-p71-q73-preflight.md) with the indicated pair and first admissible last prime. The two-tail obstruction leaves disjoint prefixes: fix the exponent of 59 from 1 up to one less than its cap; otherwise fix the exponent of q from 1 up to one less than its cap, with the exponent of 59 at least its cap. Before recovery, `positive-preflight.js` certifies each finite parity, exponent, and height envelope by integer arithmetic.

| q | Two-tail caps | Prefixes | Slots |
|---:|---:|---:|---:|
| 61 | 5,4 | 7 | 2,796 |
| 67 | 6,6 | 10 | 3,881 |
| 71 | 7,8 | 13 | 5,653 |
| 73 | 8,8 | 14 | 7,175 |
| 79 | 11,12 | 21 | 12,910 |
| 83 | 15,16 | 29 | 23,223 |
| 89 | 30,25 | 53 | 84,788 |
| All | | 147 | 140,426 |

In each slot use the [last-base recovery and signed residual](../p71-q73-terminal/README.md). For the fixed first two prime powers grouped into local coefficients H, S and W, put D=d+1, g=D(W−H)−S and N=dH+S. Positive solutions have g>0 and their only possible last base is ceil(N/g). With w=r−1, Z=wS−H and θ=wW−rH the signed residual is (r^(d+1)−1)Z−wDr^dθ; it is w² times the original defining divisor-sum residual. Multiplicity, prime order, and small proper prime divisors are exact rejection gates.

The terminal pass rejected 120,185 slots by a proper divisor, 18,785 by necessary divisibility of Z by r^d, 1,161 by a nonpositive gap, and 293 by ordered-prime lower bounds. Two reached exact equality: for `2^36·59²·67²⁶·353` the original signed residual was `-1050420227449019428550714026966064124720999074325533798308172430`; for `2^36·59⁸·73·109` it was `-8097787819265353499908981703`. Neither is zero. The independent Python audit reconstructs H, S, and W from direct weighted divisor sums and matches the full ray digest in each of the 147 disjoint prefixes.

## Replay

From this directory, use Node.js and Python 3:

```sh
set -eu
for q in 61 67 71 73 79 83 89; do
  node --max-old-space-size=64 positive-preflight.js "$q" > "check-bounds-$q.json"
  cmp "check-bounds-$q.json" "q$q-bounds.ndjson"
done
for id in 61 67 71 73 79 83 89-1 89-2; do
  node --max-old-space-size=64 positive-terminal.js "$id" > "check-run-$id.json"
  cmp "check-run-$id.json" "run-$id.ndjson"
done
python3 audit.py
```
