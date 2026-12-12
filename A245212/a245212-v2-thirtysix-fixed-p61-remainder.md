# A245212 at \(v_2=36\): exact fixed \(p=61\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 981 remaining fixed negative-mixed ordered supports with smallest prime \(61\) in the \(A=37\) partition admits positive exponents satisfying \(H(n)+\sigma(n)=2U(n)\) at \(v_2(n)=36\). Combined with the separately proved [single support \((61,101,1013)\)](a245212-v2-thirtysix-fixed-p61-pilot.md), this closes all 982 fixed \(p=61\) supports. It does **not** exclude or evaluate the five ordinary-positive or one positive-near pair at \(p=61\).

## Frozen scope, omitted pilot and disjoint ownership

The [fixed p61 arithmetic preflight](a245212-v2-thirtysix-fixed-p61-preflight.md) authenticates the canonical list of 982 original supports and all bounds rows. The independently frozen 27-selector input list has SHA-256 796630932c1ba3fb9b6c7cd9571bf124f22c60af4f3b94e0d3545ca6c3f49f82. The extractor verifies the original 13 arithmetic block hashes and the exact input hash for the requested original half-open interval. It drops row **416**, the earlier pilot \((61,101,1013)\), from the input entirely; there is no synthetic or zero placeholder. The exact terminal source authenticates scoped raw bytes before parsing for local arithmetic, checks order and excluded pilot, and cannot do any \(r\)-specific arithmetic on the pilot or off-selector input.

With \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\), the terminal checker then rechecks exact primality, raw/nominal fixed conditions, the four strict small vertices and each authenticated bounds row. Assign each tuple to the first axis below its certified exclusive cap and raise earlier floors to the corresponding caps. In the residual pair use the same least-index owner rule; if the last base precedes the chosen second one, raise the last floor by the earlier pair cap. This makes all windows disjoint and exhaustive as in the preflight proof. The exact owner-plan digest is asserted before the first terminal ray in a selector. Every owned window's width is checked against its gate counts, and ray, window and gate streams have independent digests.

## Terminal recovery and signed equations

For fixed owner prefix values \(H',S',D'\) and last base \(v\), let \(w=v-1,\ Z=wS'-H'\) and \(\Theta=A D'w-vH'\). The [fixed terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md) handles the nonvanishing and sign conditions, yielding the unique possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\) in the nonzero same-sign case. Enforce \(B\ge2\), the exact last owner floor, and \(B-1<\ell(|Z|)\) as necessary for \(Y=v^{B-1}\mid Z\). Then check divisibility exactly. If this passes, evaluate both signed residuals
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta .
\]
The stronger exact consistency relation \(\mathrm{scaled}=w^2\mathrm{direct}\) is asserted, and both signed values would be logged. A mismatch or actual exact witness stops the process. No ray in the 27 selectors reached either equality comparison.

## Exact remainder receipts

| Selector | Original half-open rows | Supports | Windows | Slots | Owner floor | Bit obstruction | Exact nondivisibility |
|:---|:---|---:|---:|---:|---:|---:|---:|
| 61-1 | [0,80) | 80 | 2727 | 19776 | 701 | 1507 | 17568 |
| 61-2 | [80,128) | 48 | 3854 | 54902 | 841 | 5052 | 49009 |
| 61-3 | [128,149) | 21 | 2552 | 52649 | 691 | 5241 | 46717 |
| 61-4 | [149,163) | 14 | 2083 | 51038 | 545 | 4964 | 45529 |
| 61-5 | [163,175) | 12 | 1603 | 52955 | 360 | 5493 | 47102 |
| 61-6 | [175,186) | 11 | 1224 | 52272 | 243 | 5336 | 46693 |
| 61-7 | [186,197) | 11 | 1020 | 53044 | 182 | 6750 | 46112 |
| 61-8 | [197,210) | 13 | 922 | 54177 | 121 | 6906 | 47150 |
| 61-9 | [210,226) | 16 | 917 | 54742 | 42 | 9208 | 45492 |
| 61-10 | [226,306) | 80 | 1324 | 29190 | 222 | 9282 | 19686 |
| 61-11 | [306,368) | 62 | 4155 | 54362 | 895 | 4666 | 48801 |
| 61-12 | [368,384) | 16 | 2186 | 54503 | 414 | 4970 | 49119 |
| 61-13 | [384,396) | 12 | 1279 | 54505 | 207 | 5776 | 48522 |
| 61-14 | [396,466) | 69 | 1940 | 54980 | 340 | 9992 | 44648 |
| 61-15 | [466,513) | 47 | 3574 | 52490 | 743 | 4504 | 47243 |
| 61-16 | [513,527) | 14 | 1896 | 53507 | 371 | 4996 | 48140 |
| 61-17 | [527,543) | 16 | 1053 | 54484 | 115 | 8497 | 45872 |
| 61-18 | [543,623) | 80 | 3734 | 48877 | 780 | 4815 | 43282 |
| 61-19 | [623,637) | 14 | 1385 | 54579 | 233 | 6407 | 47939 |
| 61-20 | [637,710) | 73 | 3569 | 52361 | 682 | 5622 | 46057 |
| 61-21 | [710,764) | 54 | 2471 | 54575 | 505 | 6492 | 47578 |
| 61-22 | [764,786) | 22 | 2265 | 53497 | 391 | 4705 | 48401 |
| 61-23 | [786,839) | 53 | 2574 | 54899 | 415 | 6979 | 47505 |
| 61-24 | [839,885) | 46 | 3051 | 51724 | 490 | 4546 | 46688 |
| 61-25 | [885,929) | 44 | 2744 | 54792 | 424 | 5606 | 48762 |
| 61-26 | [929,966) | 37 | 2543 | 52516 | 386 | 5695 | 46435 |
| 61-27 | [966,982) | 16 | 1153 | 35160 | 189 | 4279 | 30692 |
| **Remainder** | | **981** | **59,798** | **1,366,556** | **11,528** | **158,286** | **1,196,742** |

The remainder has 42,630 first slices and 394 H-only cuts. Every other gate and both signed residual computation counters are zero. The earlier separate pilot adds 1 support, 40 first slices, one window and 3 bit exits, so the complete fixed p61 result is 982 supports, 59,799 windows, 1,366,559 slots: 11,528 owner, 158,289 bit, and 1,196,742 exact nondivisibility exits. It was physically omitted and not rerun here.

The largest observed \(|Z|\) length was 2,519 bits, largest attempted last exponent 2,005, and largest last trial power length 20,393 bits. Maximum exponent actually materialized anywhere, including arithmetic replay, was 2,005. No selector exceeds 54,980 slots. Peak measured RSS is 59,740 KiB and the longest measured internal wall time among the independent final processes is 1.372 s. The 20,393 figure is a **bit size** and does not exceed the strict exponent guard.

## Replay

Generate the 13 exact original block files if necessary:

    for b in $(seq 1 13); do
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p61_preflight.js 61 block "$b" > "block61-$b.ndjson"
    done

Then run the matched selector and its authenticated bounds, one process at a time:

    python3 build_v2_thirtysix_fixed_p61_remainder_bounds.py "$j" . > "bounds61-$j.ndjson"
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p61_remainder.js "61-$j" < "bounds61-$j.ndjson"

Only \(j=1,\ldots,27\) are permitted. The source also enforces 44 seconds internally, 150 MiB peak process RSS and strict exponents \(<20000\) before actual materialization, including multiply-by-base. The extraction helper was separately checked on all 27 selectors against the original preflight block hashes. Every successful full stdout capture was persisted in a distinct file before parsing, then independently reread to reconcile order, 981 unique supports, no pilot, exact window/slot counts, exact gate totals and both empty signed-comparison fields. The compact manifest removes only measured timing/RSS and the detailed per-support rows; it retains each selector's ordered input, support, owner-plan, gate, ray, window, full receipt and compact-row digests, and exact signed residual row field.

- Terminal source SHA-256 with final newline: 0c0e81e44a151fe3f1659527523fbc22182481b9a563272789270c174cb61e30.
- Authenticated bounds helper SHA-256 with final newline: 6a45949d5fdf3035fef361f3192e2930f54fd8a82d6cd549395de8f46ba00e83.
- Compact 27-line manifest (29,753 bytes, final newline): SHA-256 7629b9c5ecaa496716262ae097eb26bdb7d039003eaff4e82e6ea495fe6e83bc.

No nonfixed, lower-prime or other terminal scope was run.

Independent fresh replay reproduced all 27 exact summaries after re-extracting the bounded support rows from the original verified arithmetic preflight.
