# Candidate-free q271 negative-near remainder plan, exact \(v_2=36\)

**Arithmetic model scope.** This section concerns only the negative-near family with ordered odd prime support \((43,271,r)\) at exact \(v_2(n)=36\) and exactly three distinct odd prime bases. The preflight (review batch 419) establishes the ordered support range \(271<r\le 5827\) using \(D_0=6(271)-1554=72,\ N_0=1554(270)=419580\) and the exact strict bound \(D_0r<N_0\). It gives 707 ordered prime supports indexed from zero. Exclude the already independently certified prior support \((43,271,5351)\) at absolute ordinal 649 (review batch 424; 4 windows, 50 tested slots). The new packet union covers every one of the other 706 ordinal positions; the excluded pilot never reaches selected-support arithmetic, model planning, or terminal arithmetic in the new worker. This note certifies **candidate-free ownership and upper bounds only**. The arithmetic-model stage did not decode any terminal slot. An independently audited exact replay of its smallest packet is added below. No other \(q\), first prime, or positive-mixed family is in scope.

## Ordered anchors and owner plan

The original candidate-free source is `fixed-preflight.js` SHA `4df0368be33e24d36c16683fcd3045d0b3ec9091c9c18397cfbf53dd435bbe0b`; its exact compact negative271 manifest has SHA `68c919080e0f1394eb6cb2ef03fb809a385f9b45a6ab0bfa5c79be8782c849cd`. Reproduce the nine canonical arithmetic blocks from it. Each new manifest is bound to the original block bytes, exact ordinal extent, and ordered source row digest. The model recomputes the authorized exact raw/nominal support, axis floors, symbolic high-floor and H-only reductions, top/pair/harmonic caps and original whole-window retirement; all resulting row bytes must match the frozen arithmetic bounds. For each support the smallest indexed failing top axis owns the first slice, and the smallest indexed failing pair axis owns the second window; complementary floors on earlier indices and half-open integer intervals give disjoint windows. The last floor is recorded as part of its owner tuple. No new possible exponents are introduced beyond the original arithmetic cover. Each ordered owner digest commits to the original ordinal, prime tuple and every retained `[firstIndex,e,secondIndex,u,fLo,fHi,lastIndex,v,lastFloor,ZBits,lastPowerBits]` row. The anchor digest separately commits to the precise identities and arithmetic bound rows. The worker regenerates and compares the full selected packet and owner digest **before** any future exact loop.

Split each authenticated original block separately, in increasing order, after physically omitting ordinal 649. Greedily append the next support unless this would exceed 80 supports, 3,000 windows, or 55,000 prospective slots; if it would exceed a bound, close the current packet, then append to the next packet. A packet's `[lo,hi)` original-ordinal interval together with its sole permitted skip `[649]` identifies its exact support set; all original block boundaries are preserved. All 57 packets are nonempty in prospective slots, although 57 individual supports have zero slots and remain analytic without any terminal call.

| Original block | Ordinals | Supports | Packets | Windows | Slots | Model SHA-256 |
|--:|:--|--:|--:|--:|--:|:--|
| 1 | [0,80) | 80 | 1 | 2,877 | 20,546 | `a1cc4e82d9bc68dc0d0c562b69abdb775409ba60e35465e52ac693dcb3dbef2d` |
| 2 | [80,160) | 80 | 2 | 5,616 | 66,277 | `2ae488bf680646d79b6b7f2c381e8ffd24696b9c71b6deacb94e562767d42b77` |
| 3 | [160,240) | 80 | 4 | 8,686 | 157,337 | `8073e657edeca7e77a8ff671f9e8d9ea443f1966b4e7cbc0b0c91dd9bb22745b` |
| 4 | [240,320) | 80 | 6 | 11,994 | 311,707 | `aef8d2c1883294f215755578ca232ab72e3f115ed28769260532b809121a4714` |
| 5 | [320,400) | 80 | 10 | 11,971 | 495,327 | `c6d90bd656c98ce44cbbe83e81e37e5d820026ec4b2a28d60281e29a00fb332e` |
| 6 | [400,480) | 80 | 15 | 9,111 | 722,038 | `216bbeb40c6ba98a04aab43cb85196961f988723111749b64922a17637a52e70` |
| 7 | [480,560) | 80 | 12 | 4,516 | 576,535 | `5651c3c161be38a8fcbb71cf6e9df5ad25d1877ac549fbec917a9af20cda444c` |
| 8 | [560,640) | 80 | 6 | 2,788 | 271,582 | `f2486f8a725416ca0904e564557ae0296a12810272646613d79bad4cdd02df48` |
| 9 | [640,707) except 649 | 66 | 1 | 91 | 2,824 | `753fdd435e0b67911c763bb1287baac5566f6088df30179c6159b408575d7de4` |
| **Union** | \([0,707)\setminus\{649\}\) | **706** | **57** | **57,650** | **2,624,173** | `932efd8f636456817bdf73c0ec424bd887dcfed93bf471b4602ceba3fe54c9b3` |

Observed maxima are 80 supports, 2,967 windows, and 54,726 slots in a packet. Across the exact union there are 46,943 first slices, 278 H-only retirements, 3,107 symbolic high-floor replacements, and 837 whole-window analytic retirements accounting for 71,362 slots that were never added to the prospective tally. The largest symbolic axis floor is 1,616,692 and is not materialized. The independent integer packet audit checks the complete ordered union, every original-block count minus its exact prescribed pilot deduction, and the packet limits, with direct canonical anchor grouping tested separately on original block 9. It accepts original blocks 1–8 too for optional direct regeneration.

## Sharper no-power forecast

Keep the original retirement/count logic unchanged. For a retained window the frozen bit ceiling is \(U\) with \(|Z|<2^U\), where \(Z=(v-1)Q-P\) is the last-ray coefficient, \(v\) is the last known odd prime, and \(P,Q\) are the fixed \(H,\sigma\) products. At a solution with last exponent \(d\ge 1\), the last-ray identity requires \(v^d\mid Z\ne0\). Consequently if \(k=\lfloor\log_2 v\rfloor=\ell(v)-1\), then
\[
 kd<\ell(|Z|)\le U,\qquad d\le \left\lfloor\frac{U-1}{k}\right\rfloor .
\]
Indeed \(v\) is odd and \(v>2^k\), and \(|Z|\) is a nonzero multiple of \(v^d\) only if \(|Z|\ge v^d\). This proof uses no \(v^d\) and no \(\log\) calculation in the implementation. A future retained \(v^d\) therefore has bit length at most \((k+1)\lfloor(U-1)/k\rfloor\) and the actual local \(v^{d+1}\) needs at most another \(k+1\) bits. All such per-window forecasts are computed in the model using only \(v,U\). The observed maxima are \(U=6977\), retained \(d=742\), last-power bits \(7608\), and local inclusive last-power bits \(7620\), versus the original looser bound of \(83712\) last-power bits. The original bit/window counts are preserved; the stronger test is a future exact gate, not a pruning count attributed to this model.

If both last coefficients vanish, \(\Theta=(v-1)W-vP=0\) implies \(v\mid W\). Here \(W=2n_{\rm prefix}\tau(n_{\rm prefix})\); none of the known prime bases is \(v\), and \(v\ge43>37=\tau(2^{36})\), so \(v\) divides a shifted fixed odd exponent. That exponent is at least \(v-1\), which gives \(P/Q>v-1\) from \(H(u^e)/\sigma(u^e)>e\) and the other \(H/\sigma\) ratios at least one. Thus \(Z<0\); the two coefficients cannot both be zero. The staged worker also fails closed if it encounters such a state.

The future signed residual identities are those in the four-support pilot: with \(w=v-1,\ B=d+1,\ Y=v^d\), equality requires \((vY-1)Z=wBY\Theta\), so the sole possible \(B\) is the integer floor of \(vZ/(w\Theta)\) when the coefficients are nonzero with the same sign. After owner and bit checks the worker now applies the sharper integer gate and a cheap necessary proper prime divisibility check \(Z\bmod v=0\) before constructing any last power. Survivors of exact \(v^d\) divisibility must be compared in both signed original and scaled forms, and every exact equality/witness stops the packet. The worker hashes each support's complete ray order, its exact owner-window gate stream, and the complete packet per-support receipt array. Any future publication should independently audit any logged signed residuals; none exist in this arithmetic-only stage.

## Replay

After placing the review files in a writable staging directory, run the model branch only:
```bash
set -euo pipefail
for b in $(seq 1 9); do
  timeout -k 1 45 node --max-old-space-size=64 ../p43-preflight/fixed-preflight.js negative271 block "$b" > "original-block$b.ndjson"
  timeout -k 1 45 node --max-old-space-size=64 worker.js model "$b" < "original-block$b.ndjson" > "block$b-manifest.ndjson"
done
cat block{1,2,3,4,5,6,7,8,9}-manifest.ndjson > manifests.ndjson
cat ../p43-preflight/negative271-manifest.ndjson manifests.ndjson original-block9.ndjson |
  timeout -k 1 45 python3 audit-anchors.py
```
To audit the original anchor grouping independently for all nine blocks, replace `original-block9.ndjson` on the final command by `original-block{1,2,3,4,5,6,7,8,9}.ndjson`. Worker logs model time and RSS to stderr so the manifests stay byte-canonical. Nine model runs passed (peak observed child RSS 89,464 KiB, max model elapsed 7128 ms including streaming wait, highest actual model power exponent 1003). The pinned final worker was syntax-checked and its model #9 was also replayed directly against the authenticated block with the exact same manifest bytes. Limits remain external 45 s / 64 MiB Node old heap, internal <44 s / ≤150 MiB RSS, and strict <20,000 for every actual prime power. No exact branch was invoked in the model replay above.

The proposed smallest **future** pilot is `block 9, packet 1`: \([640,707)\) except 649; 66 supports, 57 already analytic, 91 prospective windows, 2,824 slots, maximum \(|Z|\) bits 3713 and stronger last-power/local bounds 4452/4458 bits. Its owner SHA is `faec1ee46a9d4d0960d8eec139b2a41aea0d4e9b81c243497b469249206defba`. The staged terminal CLI would take the authenticated original block then its exact bound manifest on stdin and accept explicitly `exact 9 1`; that command is not part of this replay and was not run. No current mathematical gap in the envelope coverage or the packet assignment was found. Full remainder exclusion requires all 57 packets; the smallest one is discharged in the terminal addendum below.

| Artifact | SHA-256 |
|:--|:--|
| worker.js | `f025e01eb8509e14f2ea8616ee8ce380481cc4d6693a72eaccde5cdf3aedf4ee` |
| manifests.ndjson | `932efd8f636456817bdf73c0ec424bd887dcfed93bf471b4602ceba3fe54c9b3` |
| audit-anchors.py | `17d81242597ad2e8cf384635b75ec6e10270e58d710f39942a2d77f294de4e33` |
| audit-anchors.ndjson | `543f570c929ddcd014db28b32b67e2f2ea42568a5e7959d1ad3333ed105fc6d8` |

## Exact terminal addendum: block 9, packet 1 only

The fresh full model replay reproduced all nine block manifests byte-for-byte. The independent anchor audit then directly reauthenticated all nine original blocks (full-scope audit SHA-256 `557f860a3852df5de784804ca8404d276d61885eb6bc22d3901d9237346d00b1`). That verifies all ordinal exclusions, window counts, and quota boundaries, with zero model-stage terminal tests.

After those checks, **block 9, packet 1** alone was run terminally: 66 supports, of which 57 were already analytic, with **2,824 prospective slots** on nine remaining supports. At each slot the forced last exponent fails the necessary valuation bit bound. There were no original or scaled comparisons beyond that gate, no residual rows and no equality. The canonical exact receipt digest is `7e673497b07f9ede39c3e4817a93b4eb76d7631847d56d3def8306292cad5193`.

The independent Python audit re-evaluates fixed local divisor sums by ascending enumeration for every slot. It verifies the signed coefficients, owner range, forced exponent, and each gate, and reproduces both the per-support signed ray hashes and per-window gate hashes. Its input is the separately exported owner list, anchored by the same exact packet owner digest. The exporter stops just before the terminal loop; it is not used to produce the exact results. The independent audit output has SHA-256 `47f96bb7077fc20c6ee1f921f68c515950f66eac711ea0e8b443dde2ddb654cf`. The other 56 packets were not run in this batch.

For the full-model anchor audit or the single terminal replay:

```sh
set -euo pipefail
cat ../p43-preflight/negative271-manifest.ndjson manifests.ndjson \
    original-block{1,2,3,4,5,6,7,8,9}.ndjson |
  timeout -k 1 45 python3 audit-anchors.py > fresh-all-anchors.ndjson
cmp audit-all-anchors.ndjson fresh-all-anchors.ndjson
cat original-block9.ndjson block9-manifest.ndjson |
  timeout -k 1 45 node --max-old-space-size=64 worker.js exact 9 1 > fresh-exact.ndjson
cmp packet-9-1-exact.ndjson fresh-exact.ndjson
timeout -k 1 45 python3 audit-packet.py packet-9-1-owners.ndjson fresh-exact.ndjson
```
