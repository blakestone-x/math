# Four exact p43 negative-mixed calibrations at \(v_2=36\)

**Theorem (four supports only).** No integer with \(v_2(n)=36\) satisfying the A245212 identity \(H(n)+\sigma(n)=2n\tau(n)\) has odd-prime support exactly one of \((43,283,2887),(43,263,14173),(43,269,6329),(43,271,5351)\). Exponents of the three primes are all positive and otherwise unrestricted. This does not exclude any other p43 support, negative or positive.

## Authenticated cover and assigned terminal rays

Use the [candidate-free fixed/negative-near envelope](../p43-preflight/fixed-preflight.md) from review batch 419, with original source SHA `4df0368be33e24d36c16683fcd3045d0b3ec9091c9c18397cfbf53dd435bbe0b`. The four selected rows are matched against byte-authenticated frozen preflight blocks and their original zero-based ordinals. The exact worker rejects every other support and reads the selected row only after checking the exact block size, SHA, ordered row hash, and row identity. It does not make a terminal candidate for any other row in those blocks. It reconstructs the selected raw/nominal support inequalities, symbolic axis floors, H-only retirement and signed harmonic bounds in isolation, including the high-floor threshold 1,024 carried over from the preflight. Each selected row has zero whole windows retired by the bit cap. The first and second exponents are assigned to the first strict top or harmonic cutoff failure; all lower indices are therefore held to their complementary floors. The third exponent has its exact owner lower bound. The complete owner list must match the post-model digest **before** any second exponent is tried.

| Branch | Block / original ordinal | Block SHA-256 | Owner-list SHA-256 |
|:--|:--|:--|:--|
| fixed | 16 / 1248 | `39e024683ff279e5ff521faac0222e97c787c9d27571468e9c5dec7893554b9d` | `ff17a933e1cff424d9e8728cddd314ba8d66fe66d8aa3a9f82eba88a548acaae` |
| negative263 | 21 / 1611 | `8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9` | `1306bad57386832b07ce55690745e3d1ff127de910f503f7f37dbf69a73c1eec` |
| negative269 | 10 / 766 | `cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf` | `c6fc25a63c8ff3d4b3e7d6509c2c853655cd65e10c0f9e8c6a4b2b85f24f549b` |
| negative271 | 9 / 649 | `51c20efc7ed23c1d91c310c76edec52149ec959ac4305644ad34076ac6503b9c` | `a7b77eec6d16af1172a1ca74e985206802e9e1b3075f9167e294ff4e3f261f35` |

In all windows, the first fixed exponent \(e\) belongs to the largest prime, the second exponent \(f\) to the middle prime, and the last base \(v=43\). The first three scopes have respective \((e,f)\) equal to \((62,288),(66,361),(64,324)\). For \((43,271,5351)\) the four owners have \((e,[f_{\min},f_{\max}))=(61,[301,305)),(62,[300,310)),(63,[299,314)),(64,[298,319))\), widths \(4,10,15,21\). Their last-exponent floors are \(1940,1933,1925,1918\), respectively. The first three last floors are \(1937,2255,2069\). These disjoint windows come from the frozen exact arithmetic row, not from an independently chosen scan.

## Exact ray obstruction and independent verification

The local functions at base \(v\) are
\[
 U_v(d)=(d+1)v^d,\quad S_v(d)=\sum_{j=0}^d v^j,\quad H_v(d)=\sum_{j=0}^d(j+1)v^j=\frac{vU_v(d)-S_v(d)}{v-1}.
\]
Let \(P,Q,W\) be the product of the local \(H_v,S_v,U_v\), respectively, from the two fixed odd powers and the dyadic factor, with \(W\) multiplied by two. The dyadic values are \(H(2^{36})=36\cdot 2^{37}+1,\ \sigma(2^{36})=2^{37}-1,\ 2U_2(36)=37\cdot 2^{37}\). Put \(w=v-1,\ B=d+1,\ Y=v^d,\ Z=wQ-P,\ \Theta=wW-vP\). Directly expanding the two forms gives the signed identity
\[
 w^2\big(PH_v(d)+QS_v(d)-WU_v(d)\big)=(vY-1)Z-wBY\Theta .
\]
If the original residual is zero, then \(Y\mid Z\). On these specific finite windows, direct calculation gave nonzero \(Z,\Theta\) with both negative at every slot. At a solution, therefore,
\[
 \frac{vZ}{w\Theta}=\frac{B}{1-v^{-B}},\qquad
 0<\frac{vZ}{w\Theta}-B=\frac{B}{v^B-1}<1 .
\]
Here \(B\ge2,\ v=43\). Hence \(B\) would be the floor of the signed rational quotient. If its forced \(d=B-1\) is at least the bit length of \(|Z|\), then \(|Z|<2^d\le v^d\), contradicting the necessary divisibility. This test is performed **before** any attempt to form the last prime power.

| Support | Windows / exact slots | Forced \(d\) or range | Largest \(\ell(|Z|)\) | Independent max \(v_{43}(Z)\) |
|:--|--:|--:|--:|--:|
| (43,283,2887) | 1 / 1 | 1,195,128 | 3,115 | 0 |
| (43,263,14173) | 1 / 1 | 1,703,573 | 3,869 | 0 |
| (43,269,6329) | 1 / 1 | 940,334 | 3,480 | 0 |
| (43,271,5351) | 4 / 50 | 29,853 to 5,008,864 | 3,420 | 1 |
| Total | 7 / 53 | | | |

The independent Python program trial-tests all listed prime bases and evaluates all fixed local divisor sums by direct ascending enumeration rather than the primary worker's quotient formulas. It derives the original signed coefficients and uses an exact positive-denominator `divmod`, then certifies the exact \(v_{43}(Z)\) by repeated division. It reproduces all four complete signed ray digests. Therefore no possible \(43^d\) divides \(Z\) in any slot. No final comparison was reached in either implementation; there are zero terminal residual rows and zero witnesses. The primary worker's guarded direct and scaled comparison formulas would both have been required after the divisibility gate.

## Reproduce

Regenerate each authenticated block from the immutable preflight source; set the mode to `model` first if checking owner-plan regeneration separately, or `exact` for the four terminal receipts. For example:
```bash
set -euo pipefail
timeout -k 1 45 node --max-old-space-size=64 ../p43-preflight/fixed-preflight.js fixed block 16 |
  timeout -k 1 45 node --max-old-space-size=64 worker.js exact 43,283,2887
timeout -k 1 45 node --max-old-space-size=64 ../p43-preflight/fixed-preflight.js negative263 block 21 |
  timeout -k 1 45 node --max-old-space-size=64 worker.js exact 43,263,14173
timeout -k 1 45 node --max-old-space-size=64 ../p43-preflight/fixed-preflight.js negative269 block 10 |
  timeout -k 1 45 node --max-old-space-size=64 worker.js exact 43,269,6329
timeout -k 1 45 node --max-old-space-size=64 ../p43-preflight/fixed-preflight.js negative271 block 9 |
  timeout -k 1 45 node --max-old-space-size=64 worker.js exact 43,271,5351
timeout -k 1 45 python3 audit.py < exact.ndjson
```
The canonical union is the four exact JSON objects in that order, each with its top-level `rssKiB` and `elapsedMs` omitted and with a final LF. The exact terminal processes were run sequentially after regenerating the referenced blocks. Peak terminal RSS was 39,536 KiB and internal measured duration at most 33 ms. Terminal process limits: external 45 seconds, 64 MiB Node old heap, internal 44 seconds and peak 150 MiB; exact own-window/slot/bit caps in every invocation. Highest *actual* constructed prime-power exponent was 449, including model arithmetic inside the exact process. The larger symbolic forced exponents were never materialized. The independent audit completed in approximately 0.06 seconds under the same wall and RSS guards.

| Artifact (suffix) | SHA-256 |
|:--|:--|
| `worker.js` | `04e6808be0104f8ced0ab6d9634690ca6596aa1c4af35be027d6207d2baa9516` |
| `exact.ndjson` | `c9ec056b803f9768aea937761c10655141a1b55d3a551e812ad8cf32f388668d` |
| `audit.py` | `1ca6846149de882265d347b5f0778e4cb780535617b51cc29a46c2dbfce4e9f9` |
| `audit.ndjson` | `e3c1f937654fb8ebd4adaa63c6a4028f7e71c637cf7be105c0b7abd5e8de09f1` |
| `models.ndjson` | `78b24d91e811b76fe120e0b1e7c985ad86113325784cc8ee9afa964a918a7b63` |
| `fixed-raw.ndjson` | `b63b3ab163540f5ea8f377046d10dcc5ebe2be984132cc070700678f722a77e4` |
| `negative263-raw.ndjson` | `e3514ae1595722c0bd9a9b3ff9eb6904194635d5abc099e48082bdc70376cbf2` |
| `negative269-raw.ndjson` | `13e22274f7505fe139761c7e43af30d3c96f607fcb0fb1bbff1b47d5a6a7d44c` |
| `negative271-raw.ndjson` | `c6840411034c8605b9abe7d470792cc0250b05686f2a617cecbddf9ebe51a67d` |

A fresh replay independently regenerated all four input blocks, canonical model and exact receipts, and the complete direct signed-ray audit. All three canonical receipt streams reproduced byte-for-byte.
