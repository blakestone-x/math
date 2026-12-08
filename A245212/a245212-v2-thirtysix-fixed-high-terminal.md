# A245212 at \(v_2=36\): exact fixed terminal check for \(p=101,103\)

**Theorem (exact computer-assisted enumeration).** No \(2^{36}p^bq^cr^d\) with positive exponents on the ten fixed negative-mixed ordered supports with first prime \(p=101\) or \(103\) satisfies \(H(n)+\sigma(n)=2U(n)\). There are seven \(p=101\) and three \(p=103\) supports. This addresses only these two sections of the \(A=37\) fixed partition, not arbitrary \(p=101,103\) cases outside it, other smallest primes, or any number of odd primes other than three. No \(p=97\) or other support was terminal-checked here.

The immutable [high-prime arithmetic preflight](a245212-v2-thirtysix-fixed-high.md) proves all first and second windows and their workload/bit bounds. The terminal continuation changes no preflight criterion. It regenerates and asserts the exact ordered support lists and all ten literal preflight rows, checking each prospective first slice, H-only cut, nonempty second window, ray budget, coefficient/power bit ceiling and exclusive cap against its immutable bound before evaluation. It stops on a mismatch, an out-of-scope selector, a resource guard or a verified witness. No overlap with the separately established \(p=107\) pilot is included in the receipt.

## Window ownership and terminal gates

Assign an exponent tuple to the least of the three axis indices whose exponent is below its first cap; every earlier index must meet its cap. The preflight raises those earlier-axis floors accordingly. After this first axis is fixed, use the same least-index rule for the two remaining axes and their second caps. The second-axis loop instantiates only its approved interval. Its final axis must meet the already raised minimum and, if indexed before the second axis, the earlier second cap. The final ownership requirement applies to the inferred last exponent before any terminal power. Thus each actual potential solution has a unique owner. Prospective ray counts before the owner check may include discarded rays, as intended.

Let \((H',S',D')=(G H_{\rm first}H_{\rm second},J S_{\rm first}S_{\rm second},t U_{\rm first}U_{\rm second})\) for the fixed first two prime powers. For last prime \(v\), put \(w=v-1,\ Z=wS'-H',\ \Theta=A D' w-vH'\). If \(\Theta=0\), the prime \(v>A\) divides a shifted exponent of a previously fixed prime, since \(v\mid A D'\) and both other primes differ from \(v\). As \(H_i/S_i>B_i-1/(v_i-1)\), this makes \(H'/S'>v-1\), so \(Z\ne0\). The code nevertheless fails closed on unexpected simultaneous zero coefficients. Exactly one zero or coefficients with opposite sign cannot satisfy the exact identity below.

A possible final shifted exponent \(B\ge2\) has \(Y=v^{B-1}\) and obeys
\[
 (vY-1)Z=wBY\Theta.
\]
Its only possible value is \(B=\lfloor vZ/(w\Theta)\rfloor\), because the ratio exceeds \(B\) by \(B/(v^B-1)<1\). Furthermore \(Y\mid Z\), so \(B-1<\operatorname{bitlength}|Z|\), avoiding an unsafe power on a fails-the-bit-bound candidate. In order, a ray can exit at one zero coefficient; opposing signs; inferred \(B<2\); \(B-1\) below its exact owner floor; the divisibility bit test; or direct nondivisibility of \(Z\) by \(Y\). A ray passing those gates compares both the original and scaled equations in full integer arithmetic:
\[
 \begin{aligned}
 \mathrm{direct}&=H' H_v+S' S_v-A D' U_v,\\
 \mathrm{scaled}&=(vY-1)Z-w B Y\Theta.
 \end{aligned}
\]
Here \(U_v=BY\), \(S_v=(vY-1)/w\), \(H_v=(vU_v-S_v)/w\). These formulas give the stronger consistency check \(\mathrm{scaled}=w^2\mathrm{direct}\), which is asserted before deciding equality, not merely comparing their zero/nonzero flags. Zero in both would be a verified witness and halt. In the completed slices all rays were eliminated earlier, so the counters for both equality forms are zero.

The per-support terminal hash uses one comma-separated newline-terminated record per prospective slot in deterministic window order. It records first-axis index/exponent, second residual-axis index/base/exponent, last base, exact \(Z,\Theta\), inferred shifted exponent (0 if not computed), gate name, and the two residuals when compared (blank if not). Selector digests hash the ordered newline-terminated JSON support receipts, each containing its full frozen bounds row, observed statistics and per-support terminal hash.

## Exact receipts

| \((p,q,r)\) | Prospective slots | Owner floor | Bit obstruction | Exact nondivisibility | Per-support terminal SHA-256 |
|:---|---:|---:|---:|---:|:---|
| 101, 103, 107 | 511 | 12 | 37 | 462 | 094a288c1544e6d7b9651a53e6284d384cb135ec86c4e1c5ef820ec285a2b155 |
| 101, 103, 109 | 611 | 13 | 45 | 553 | 1caeaa00eeae87a7872819787af09b77ca67e9bbd649683ffae01d2f0a4de460 |
| 101, 103, 113 | 915 | 18 | 65 | 832 | 631f0d127dea55bfb14310f48210cfadd387ef9cf066c57ffaa54d140a055393 |
| 101, 103, 127 | 0 | 0 | 0 | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| 101, 107, 109 | 963 | 15 | 69 | 879 | 8c110f3fddc93e816b51b1554547ceb8d487d5c14364f2154bc0ec9a3f3ee4ff |
| 101, 107, 113 | 1680 | 25 | 128 | 1527 | 1f25404b794c2ea24b60a43f19b156bdbba80558a12cf70560eebc336b6c083d |
| 101, 109, 113 | 2487 | 27 | 182 | 2278 | 38085017360bacc957e6772bf01ea58846e6a8dd4630ab94077d52aeb8fcb72c |
| 103, 107, 109 | 1304 | 25 | 96 | 1183 | 2b3ded5a75c4b2a50358f0b9e698ff50924049c54c75b7d35ff6543b2e049889 |
| 103, 107, 113 | 2642 | 25 | 195 | 2422 | e930d8e2f9c676c8c06233c76478ee87019b227196344e47e1ad50e5eaf3f4e8 |
| 103, 109, 113 | 3307 | 16 | 338 | 2953 | e8e801017c7eea734be159f160a35272b61b94751073259b20df295d17aac374 |

| First prime | Supports | Slots | Owner floor | Bit obstruction | Exact nondivisibility | Original / scaled comparisons | Witnesses |
|---:|---:|---:|---:|---:|---:|:---|---:|
| 101 | 7 | 7,167 | 110 | 526 | 6,531 | 0 / 0 | 0 |
| 103 | 3 | 7,253 | 66 | 629 | 6,558 | 0 / 0 | 0 |
| **Total** | **10** | **14,420** | **176** | **1,155** | **13,089** | **0 / 0** | **0** |

All other gate counts were zero. In particular, the p101 support with \(q=103,r=127\) has zero second slots by arithmetic, not by a nonempty last-exponent trial. Observed maximum coefficient bit lengths were 673 and 920 for p101 and p103 respectively; largest tested last exponents 536 and 712, with last powers of at most 3,569 and 4,856 bits. No actual exponent operation across either process reached 20,000. The ten support rows' frozen prospective slot counts are matched exactly, rather than treating visits to only some window records as a complete test.

## Replay, deterministic hashes and resource record

Run independently and sequentially:
    
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_high_terminal.js 101
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_high_terminal.js 103

The exact source rejects all other selectors. It imposes a 44-second internal wall check, 150 MiB peak process RSS guard, and strictly below 20,000 exponent checks on materialization (including local \(v^{e+1}\)); the command additionally imposes the 45-second timeout and 64 MiB old-heap cap. Observed wall and peak RSS of the asserted final source were 0.199 s / 46,592 KiB for p101 and 0.166 s / 43,392 KiB for p103. These are measurements, not arithmetic claims.

- Source SHA-256 with final newline: 0e04d3d1afcd1bfdbebacc5a495c2f2dcd4beeb0230e2489905da36d6ec762b7.
- p101 ordered support receipt digest: 56922dd85c434f1136711574e394421de7de6ec4efc3f1b95c129bbd304e0634.
- p103 ordered support receipt digest: d14876510a636230035ff6d675ad125f9b89b4feb27c2c19e0702e031cd3f9b3.
- Canonical two-line receipt (p101 first, p103 second, omitting timing and RSS fields; final newline included): fdb3b86af8e742d652e8f549ff11e0f6517060773ed8c4a4fc75886dbc70450a.

Both selector and per-support digests, exact gate counts and absence of witnesses are asserted by the frozen source.
