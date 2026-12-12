# A245212 at \(v_2=36\): exact fixed \(p=83\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 109 fixed negative-mixed ordered supports with smallest prime \(83\), excluding \((83,89,241)\), admits positive exponents giving a solution \(2^{36}83^bq^cr^d\) of \(H(n)+\sigma(n)=2U(n)\). The omitted support was proved in the [separate two-support pilot](a245212-v2-thirtysix-fixed-p83-p89-pilots.md). Together these exclude all 110 fixed smallest-prime-83 supports in the \(A=37\) partition. The [p83/p89 arithmetic preflight](a245212-v2-thirtysix-fixed-p83-p89-preflight.md) establishes that the smallest-prime-83 strip has no positive-mixed or negative-near pairs. No \(p=89\) or smaller-first-prime, resonant, or other nonfixed scope is tested here.

## Scope and complete window ownership

The only terminal selector is p83-remainder. \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The checker regenerates the raw support with the strict mixed and all-infinite inequalities; it verifies conditioned small vertices, exact nominal last caps and native gaps. The ordered raw list is compared with the exact immutable preflight support order. When \(q=89\), it **excludes \(r=241\) in the prime candidate list before any exact \(r\)-specific gap, vertex, local exponent, window or terminal calculation**. The embedded frozen bounds likewise omit this support. There is no synthetic pilot row and the pilot digest is not regenerated.

Each of the 109 recalculated bounds rows must equal its frozen preflight row, with first slices, H-only cuts, pair caps, second windows, prospective slots, coefficient and power sizes checked as work proceeds. Assign an exponent tuple to the first of the three axes failing its certified cap; prior axes are at their cap or higher. Use the same first-failing-axis rule within the remaining pair. This raises the final axis's floor when it precedes the fixed second axis. The unique inferred last exponent must then meet that final floor. This construction gives disjoint windows and exhausts all possible solutions by the preflight proof.

For each nonempty second window, the source asserts its total slot/gate width and emits a stream record into its support's window hash. That record holds the first axis and exponent, the second original axis and base with its minimum and exclusive cap, the last original axis and base with its raised floor, the two bit ceilings and the differences of seven gate counters in order: one-zero, opposite-sign, too-small, owner, bit, nondivisibility, and nonzero residual. This independent stream pins actual window ownership in addition to the ray digest (which pins values of terminal coefficients and the gate outcomes).

## Exact terminal checks

The [preceding terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md) supplies the last-prime identity. After fixing two exponents let \(H',S',D'\) denote the exact remaining integer prefix. At last prime \(v\), put \(w=v-1\), \(Z=wS'-H'\) and \(\Theta=A D'w-vH'\). The two coefficients cannot simultaneously vanish at a solution; any such unexpected state stops the program. Exactly one zero or opposite signs preclude equality. With nonzero same signs the last shifted exponent \(B\) necessarily equals \(\lfloor vZ/(w\Theta)\rfloor\), since the difference of that ratio from a true solution's \(B\) is \(B/(v^B-1)\in(0,1)\). Require \(B\ge2\), the exact owner floor, \(B-1<\ell(|Z|)\), and then \(Y\mid Z\) with \(Y=v^{B-1}\). A candidate passing all these gates is checked using both signed residuals:
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\quad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta.
\]
The checker asserts \(\mathrm{scaled}=w^2\mathrm{direct}\), not merely agreement of equality flags. Any mismatch or verified witness halts. Neither equality form was reached in the present exact scope.

## Results and exact cover

| Scope | Supports | First slots | H-only cuts | Second windows | Prospective/entered slots | Owner floor | Bit obstruction | Exact nondivisibility |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| This exact remainder | 109 | 4,041 | 60 | 5,931 | 93,310 | 933 | 9,275 | 83,102 |
| Earlier separate pilot | 1 | 24 | 0 | 4 | 22 | 0 | 22 | 0 |
| **Disjoint fixed \(p=83\) union** | **110** | **4,065** | **60** | **5,935** | **93,332** | **933** | **9,297** | **83,102** |

There were zero exits in the other categories, including zero equality candidates and zero witnesses. Eight remainder supports already have zero slots by arithmetic: the pairs \((q,r)=(89,251),(97,197),(97,199),(103,179),(103,181),(107,167),(109,163),(113,157)\). The maxima measured in the remainder were coefficient bit length 1,293, last trial ordinary exponent 1,178, and last trial power 8,048 bits. The largest actual exponent materialized anywhere is 1,178. All are below the frozen forecast and the strict 20,000 actual exponent cap.

The detailed selector receipt records every one of the 109 rows, exact gate counts and both per-support ray and window hashes. The ordered selector digest pins all this information. Integer arithmetic is exact; measurements are explicitly not part of any digest. The displayed union adds the previous pilot's independently obtained counts without re-executing it.

## Replay and byte-locked receipts

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p83_remainder.js 83-remainder

The source rejects all other selectors. It uses a 44-second internal wall guard, 150 MiB process peak RSS guard and strict actual power exponents \(<20000\). The suggested command adds the 45-second timeout and 64 MiB old heap limit. The final asserted standalone run took 1.112 s with peak RSS 57,840 KiB.

- Source SHA-256, final newline included: 79310a4ec316862ae6c054370107e58390fa9c00ffd44ac6e12d08970fab09c1.
- Ordered support digest of decimal \(p,q,r\) lines: 29741eac9d5d817a69c0913a667f452359b7a346a390efe7c8b19282552ed96d.
- Ordered terminal receipt digest: 37e6bfd0ebc3e84df1436f221655dff84b76cf212a3b8302f192e9094ff427da.
- The deterministic one-line JSON receipt omits RSS and timing, includes a final newline and is 76,501 bytes. Its SHA-256 is 9e033c2c1a37498f6d57c1427c782f43ce28c575c978e3dddb4e6f0115c04f4a. Concatenate fragments in order **without** a separator. Part 1 is 40,000 bytes, no final newline, SHA-256 a1b28e31ccf1ca0610057f0592265d28ae3603b57958bb23d871d16ef1c3a4dd; part 2 is 36,501 bytes with the final newline, SHA-256 1e910b75bdaf0b2654522316746f04cb26f8ff2448d0ea671f3e2c325c92dac5.

The exact source and canonical NDJSON are shipped as numbered byte sections. Reassemble them in this directory before replay:

```sh
cat verify_v2_thirtysix_fixed_p83_remainder.js.part* > verify_v2_thirtysix_fixed_p83_remainder.js
cat a245212-v2-thirtysix-fixed-p83-remainder-receipt.ndjson.part* > a245212-v2-thirtysix-fixed-p83-remainder-receipt.ndjson
printf '%s\n' '79310a4ec316862ae6c054370107e58390fa9c00ffd44ac6e12d08970fab09c1  verify_v2_thirtysix_fixed_p83_remainder.js' '9e033c2c1a37498f6d57c1427c782f43ce28c575c978e3dddb4e6f0115c04f4a  a245212-v2-thirtysix-fixed-p83-remainder-receipt.ndjson' | sha256sum -c -
```
