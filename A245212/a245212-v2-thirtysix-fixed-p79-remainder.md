# A245212 at \(v_2=36\): exact fixed \(p=79\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 199 fixed negative-mixed ordered supports with smallest prime \(79\), excluding \((79,103,197)\), admits positive exponents satisfying \(H(n)+\sigma(n)=2U(n)\) at \(v_2(n)=36\). The omitted support was excluded in the [separate p73/p79 pilot](a245212-v2-thirtysix-fixed-)p73-p79-pilots.md), so together these prove the complete fixed \(p=79\) strip (200 supports). No p73 or other first-prime computation is part of this run.

## Authentication, exact cover, and immutable owner windows

The [A37 p73/p79 frozen arithmetic preflight](a245212-v2-thirtysix-fixed-)p73-p79-preflight.md) proved the support partition and each arithmetic bounds row. Its p79 support order is the lexicographic prime-pair order, indexed from zero. The four permitted input files consist exactly of its canonical rows in the previously declared intervals \([0,80),[80,120),[120,160),[160,200)\), with original index 156 physically omitted from the third input. This is \((79,103,197)\); there is no synthetic row for it, and the input ordinal order of the other rows is preserved. The frozen arithmetic inputs have sizes 18,289, 9,239, 9,028 and 9,317 bytes.

Only four named selectors exist. The program first checks the length and SHA-256 of its bounded 26 KB stdin input, then the authenticated order, endpoints, first base \(79\), exclusion of the exact pilot and quotas. It rejects pilot or off-selector data **before any \(r\)-specific calculation**, including a local support check, gap, prime-power, window or terminal calculation. A deliberate mismatched-input structural test rejected the unselected data at exactly that pre-arithmetic gate. On the authenticated rows only, it recomputes primality, exact raw and nominal fixed support conditions and the four strict small vertices, and then compares every immutable bounds row exactly with the reconstructed row. The recomputation uses \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\).

The first axis with exponent below its certified cap owns the tuple; any earlier axis must meet its cap. Use the same least-index assignment for the two remaining axes after choosing the first exponent. That raises the last base's floor when the last axis precedes the chosen second axis. The full first- and second-window proof is in the preflight dependency. The program reconstructs **all** owner windows in its authenticated selector and verifies the pinned owner-plan digest **before the first ray**. For each window the owner record has the first axis and exponent; second original axis/base, minimum and exclusive cap; last original axis/base and raised floor; and the coefficient and power bit ceilings. It later hashes the same windows with their seven gate-count increments, and independently hashes all rays with signed coefficient and gate values. Evaluating a ray is permitted only within an owned window and the exact per-row slot and bit quotas. The exact width of each window is reconciled with its seven gate counts.

## Last-base logic and signed arithmetic

With fixed \(H',S',D'\), let \(v\) be the last prime and \(w=v-1,\ Z=wS'-H'\), \(\Theta=A D'w-v H'\). The [earlier exact terminal proof](a245212-v2-thirtysix-fixed-)high-terminal.md) gives nonvanishing of the two coefficients together at a solution, and the unique possible shifted exponent \(B=\lfloor vZ/(w\Theta)\rfloor\) for nonzero coefficients of the same sign. Before instantiating a power require \(B\ge2\), the exact owner floor, and \(B-1<\ell(|Z|)\) as implied by \(Y=v^{B-1}\mid Z\). Then test exact divisibility. If it passes, both signed residuals are computed:
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta .
\]
The source requires \(\mathrm{scaled}=w^2\mathrm{direct}\), and stops on disagreement or a verified witness. All entered rays in these four selectors fail earlier. Thus both signed equality counts are zero, rather than a claim that they were exercised on a candidate.

## Exact four-selector result

| Selector | Original rows | Supports | Nonempty second windows | Entered slots | Owner floor | Bit obstruction | Exact nondivisibility | Final peak KiB / wall s |
|:---|:---|---:|---:|---:|---:|---:|---:|:---|
| 79-1 | [0,80) | 80 | 3621 | 51492 | 676 | 4971 | 45845 | 56068 / 0.685 |
| 79-2 | [80,120) | 40 | 2145 | 38825 | 365 | 3911 | 34549 | 54756 / 0.535 |
| 79-3 | [120,160) | 39 | 2258 | 37198 | 351 | 3569 | 33278 | 58396 / 0.527 |
| 79-4 | [160,200) | 40 | 2694 | 49032 | 402 | 4758 | 43872 | 55456 / 0.662 |
| **Remainder total** | | **199** | **10,718** | **176,547** | **1,794** | **17,209** | **157,544** | |

The previously certified counts 7,284 first slots and 93 H-only cuts also match. Twelve supports have zero candidate slots already by arithmetic. The greatest actual last coefficient length tested was 1,428 bits, greatest tested last ordinary exponent 1,382, and largest last power length 8,712 bits. No confirmed witness and no other ray-gate outcome occurs. With the previous 18-slot pilot (all bit obstructions), the disjoint p79 union has 200 supports, 176,565 slots, 1,794 owner-floor exits, 17,227 bit exits and 157,544 exact nondivisibility exits. Nothing here reruns or replaces the pilot.

## Compact replay and receipts

Execute only one selector process at a time, substituting each allowed suffix \(j=1,2,3,4\) and its corresponding authenticated input file:

    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p79_remainder.js 79-j < p79-remainder-bounds-j.ndjson

The 45-second/64 MiB old-heap shell limits are accompanied by a 44-second internal wall limit, 150 MiB peak process RSS guard, and strict materialized exponent limit \(<20000\), including multiply-by-base operations. Exact largest materialized exponent by selector: 1,382 / 1,259 / 1,161 / 1,196. Timing/RSS are not hashed.

The script emits a deterministic summary plus per-support compact rows. Strip RSS/timing, remove the rows field from the summary and serialize the summary followed by each compact row as separate LF-terminated JSON lines to reproduce each canonical detailed receipt. A compact row comprises the support; arithmetic bounds, owner, ray, and window/gate hashes; entered slots; seven counters in order one-zero, opposite-sign, too-small, outside-owner, valuation-bit, nondivisibility, nonzero residual; original/scaled comparison counts; confirmed count; and observed largest coefficient bit length, last exponent, and last power bit length. The manifest pins the complete support, owner-plan, ray, gate, window, ordered support receipt, and compact row digests for each selector.

| Selector | Authenticated input SHA-256 | Owner-plan digest | Exact selector receipt digest | Canonical detailed receipt SHA-256 |
|:---|:---|:---|:---|:---|
| 79-1 | 7693a246fe486556251f9f28667cad71834086156ea277510f8fe4637169c15d | 3f360ad87e862d763da5c360cd5433e8153b6ad8aa304426694bf1f200e85a20 | 452b086a36769b670de308b05eed98b1215a5489ddfc2d0f963ae738f3971e23 | ba1233d88025fe4829e9f696401c0ff8bae2943b297a25e08932f0f26e3a9f16 |
| 79-2 | 27c5f44ad4715bcfcf6293af3497e2e7e66f32d1ae279ac7f416b453e85c946e | 94109cef8b382cf434ad0d4c7d1d58071e39dd74e2e4df2427e05f1f346a8a77 | 00d1d43ce2fc81c75ba00917fd6f54e8228f2066748faf5c211eb76b938b4201 | 177e9e6f52793744cfc91da44f1a2600d94556f98d52aecadea1535ce5295744 |
| 79-3 | 9c43b1e680d8b6ab997b1a9815e05a69a2a8ed44fa5f64a47b41bb3499269e10 | c49e6951542cfb9fc94fb4a411a018b9c48ef37b7442fca68b9f6fa80b19ebab | e5130f9cf8cac06ee1f3c5544d898463ebb4ffa4571fda1c0dfa5d7f3d157705 | 2c767a1adbc14912da1b82278f6afe61565c3557a50cd0572ce0585c07556498 |
| 79-4 | 9cba99fac5c947de58f486ce761ac4656a0fecb9c4641248cbae7d0bde4056b8 | 88480e09a08366abebe37e67b8830149b7b9e0dcfb75dd42f2cee4ee1bbf483b | 597538acac5273e3ea18f8bf0bd5ede3b61f1b2db578a0387e827e73f2d56a98 | 850c9e0962be58546827554871ef3d3fe0ba8cda0ba20108fd0d54d4f99e8eff |

- Source SHA-256 with final newline: ecd8c848df21900cac31da0be817380452ed73bd53dc22179013e160fdc7436f.
- Compact four-line manifest (summaries alone, in selector order, final newline included): 4,332 bytes; SHA-256 af1adca6dfbe6b339cf215c0c8ef2cb06ae9a7a3b93a7a66770562d677a2a75b.
- The first detailed receipt is 26,953 bytes, split at a line boundary into parts of 14,014 and 12,939 bytes; their respective SHA-256 values are c889fd390ce5c481bcc32805d68531f96bf13e8caa3ebe2bf66468cb3edf7ef0 and 71fe9990ff005bcabaa1ff9a7955dcb79c18448d114b9398c5fd729b677163a9. Concatenate these directly. The other detailed receipts have 14,039, 13,780, and 14,125 bytes, respectively; none needs splitting.
