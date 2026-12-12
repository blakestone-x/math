# A245212 at \(v_2=36\): exact fixed \(p=67\) remainder

**Theorem (exact computer-assisted enumeration).** There is no positive-exponent solution on any of the 1,032 remaining fixed negative-mixed ordered supports with smallest prime \(67\) in the \(A=37\) partition. Together with the separately proved [single pilot](a245212-v2-thirtysix-fixed-p67-pilot.md) this excludes all 1,033 fixed supports with smallest prime \(67\). The ordinary positive and positive-near branches are not tested here, and neither are other first primes.

### Source of the support, omitted pilot and owner geometry

The [p67 fixed arithmetic preflight](a245212-v2-thirtysix-fixed-p67-preflight.md) proves the complete original support order and all prefix window bounds. This exact run uses the independently prepared 31-row selector definition with SHA-256 a67086f6eadc867e37475cd388b7adb7115eaa3ce648cc1cde941483f0996df8. Its separate bounds extractor validates the original 13 canonical preflight block hashes and exact per-selector input SHA-256 before emitting normalized rows. Original ordinal **448** is the previously proved triple \((67,83,3347)\); it is physically omitted from the selector input before any \(r\)-specific support arithmetic. There is no synthetic or zero placeholder row.

The terminal runner accepts only selectors 67-1 through 67-31. It authenticates bounded input length, SHA-256, support order, endpoints and the pilot exclusion before planning. On those rows only, it independently rechecks raw and nominal support inequalities and the four strict small vertices, and reproduces the entire immutable row using \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The source enforces frozen first slices, H-only cuts, pair caps, second caps, exact window quotas and bit bounds.

First assign each exponent tuple to the first axis below its certified exclusive cap; earlier-axis floors are increased accordingly. Then assign the remaining pair to its first below-cap axis. The last base must meet the raised owner floor when it precedes the selected second axis. This establishes disjoint window coverage. Each selector verifies the **entire pinned owner-plan digest before any terminal arithmetic**. Every window later reconciles its actual gate counters against its exact width and contributes a separately pinned window hash.

### Terminal equation and exact signed candidate test

Let \(H',S',D'\) be the exact fixed-prime prefix after the first two exponents. At last base \(v\), let \(w=v-1,\ Z=wS'-H'\), and \(\Theta=A D'w-vH'\). As proved in the [prior high fixed terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md), simultaneous zero coefficients are impossible at a solution, one-zero/opposite-sign cases cannot pass, and the only admissible shifted exponent is \(B=\lfloor vZ/(w\Theta)\rfloor\). Require the owner floor, \(B\ge2\), and \(B-1<\ell(|Z|)\), necessary for \(Y=v^{B-1}\mid Z\). Test that divisibility exactly.

Any survivor is evaluated via both independent signed residual formulas,
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta.
\]
Require \(\mathrm{scaled}=w^2\mathrm{direct}\) and halt on a discrepancy or a verified witness. The sole dual test was \((p^b,q^c,r^d)=(67^3,83^2,89)\), in selector 1. It failed both forms:

    direct = -29991232546902537651836
    scaled = -232252104843213251575817984

The original value was independently reconstructed by explicit weighted local power sums, confirming nonzero and the factor \(88^2\). The ordered exponent tuple and exact integers are preserved in the raw stdout and compact manifest.

### Exact guard results by selector

| Selector | Original half-open range | Retained supports | Windows | Entered slots | Owner floor | Bit obstruction | Exact nondivisibility | Signed comparison pairs |
|:---|:---|---:|---:|---:|---:|---:|---:|---:|
| 67-1 | [0,80) | 80 | 2391 | 15332 | 663 | 1151 | 13517 | 1 |
| 67-2 | [80,147) | 67 | 4624 | 54520 | 1079 | 5036 | 48405 | 0 |
| 67-3 | [147,180) | 33 | 3239 | 54042 | 784 | 5667 | 47591 | 0 |
| 67-4 | [180,202) | 22 | 2633 | 52737 | 770 | 5815 | 46152 | 0 |
| 67-5 | [202,219) | 17 | 2328 | 52996 | 636 | 5985 | 46375 | 0 |
| 67-6 | [219,232) | 13 | 1985 | 51638 | 436 | 5042 | 46160 | 0 |
| 67-7 | [232,244) | 12 | 1675 | 52567 | 320 | 5202 | 47045 | 0 |
| 67-8 | [244,255) | 11 | 1363 | 51185 | 214 | 5382 | 45589 | 0 |
| 67-9 | [255,266) | 11 | 1204 | 51069 | 191 | 6047 | 44831 | 0 |
| 67-10 | [266,278) | 12 | 1163 | 54406 | 172 | 6117 | 48117 | 0 |
| 67-11 | [278,290) | 12 | 1071 | 52967 | 147 | 6781 | 46039 | 0 |
| 67-12 | [290,302) | 12 | 1010 | 51603 | 136 | 6282 | 45185 | 0 |
| 67-13 | [302,314) | 12 | 958 | 52308 | 117 | 5553 | 46638 | 0 |
| 67-14 | [314,326) | 12 | 920 | 52833 | 107 | 5967 | 46759 | 0 |
| 67-15 | [326,338) | 12 | 880 | 52641 | 86 | 6310 | 46245 | 0 |
| 67-16 | [338,350) | 12 | 828 | 51195 | 65 | 6737 | 44393 | 0 |
| 67-17 | [350,364) | 14 | 885 | 54942 | 46 | 8324 | 46572 | 0 |
| 67-18 | [364,380) | 16 | 921 | 54920 | 11 | 9783 | 45126 | 0 |
| 67-19 | [380,402) | 22 | 1051 | 53806 | 0 | 13271 | 40535 | 0 |
| 67-20 | [402,482) | 79 | 895 | 29402 | 0 | 13859 | 15543 | 0 |
| 67-21 | [482,562) | 80 | 190 | 670 | 66 | 42 | 562 | 0 |
| 67-22 | [562,638) | 76 | 4284 | 53083 | 875 | 4489 | 47719 | 0 |
| 67-23 | [638,653) | 15 | 2013 | 53320 | 313 | 4833 | 48174 | 0 |
| 67-24 | [653,668) | 15 | 1110 | 53107 | 63 | 7147 | 45897 | 0 |
| 67-25 | [668,742) | 74 | 3300 | 53514 | 588 | 6307 | 46619 | 0 |
| 67-26 | [742,799) | 57 | 2824 | 54152 | 534 | 6142 | 47476 | 0 |
| 67-27 | [799,850) | 51 | 2857 | 53773 | 548 | 5350 | 47875 | 0 |
| 67-28 | [850,914) | 64 | 2992 | 54740 | 554 | 6399 | 47787 | 0 |
| 67-29 | [914,961) | 47 | 3158 | 54399 | 529 | 4582 | 49288 | 0 |
| 67-30 | [961,1006) | 45 | 2912 | 52809 | 470 | 5173 | 47166 | 0 |
| 67-31 | [1006,1033) | 27 | 1813 | 41502 | 272 | 4069 | 37161 | 0 |
| **Remainder** | | **1,032** | **59,477** | **1,522,178** | **10,792** | **188,844** | **1,322,541** | **1** |

There are 46,198 first slices and 423 H-only cuts. Every other gate and confirmed witness count is zero. Adding only the previous pilot (50 first slices, 1 window, all four slots fail the bit test) gives full fixed \(p=67\) totals of 1,033 supports, 46,248 first slices, 59,478 windows and 1,522,182 entered slots. Its exact terminal partition is 10,792 owner-floor exits, 188,848 bit exits, 1,322,541 exact nondivisibility exits and one nonzero signed-residual pair. The pilot was not replayed.

Thirty-one raw stdout captures were kept separately and read back to verify exact slot/gate totals, normalized summary, no duplicate or missing support, ordered scope, pilot omission and both signed comparison fields. Selector 1 uses the clean isolated logger-corrected receipt and was not rerun with the other selectors. The exact mathematics of the nonzero residual comparison was unchanged. The raw captures were written before parsing in the subsequent recapture procedure. Peak RSS observed was 61,504 KiB, longest internal time 1.560 s, largest actual arithmetic exponent 3,285, largest observed coefficient 2,791 bits, and largest tested last exponent/power length 2,099/22,047 bits. The latter is a bit length, not an exponent.

### Reproduction

Generate the thirteen verified arithmetic blocks or use the canonical originals:

    for b in $(seq 1 13); do
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p67_preflight.js 67 block "$b" > "block67-$b.ndjson"
    done
    for j in $(seq 1 31); do
      python3 build_v2_thirtysix_fixed_p67_remainder_bounds.py "$j" . > "bounds67-$j.ndjson"
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p67_remainder.js "67-$j" < "bounds67-$j.ndjson"
    done

The helper reproduces and checks all 31 exact authorized input hashes. Run one terminal selector at a time, each independently guarded by 44 seconds internal wall, 150 MiB peak RSS, and actual exponents strictly below 20,000 **before** both direct exponentiation and any multiplication by the base that completes a local power; the shell further applies 45 seconds/64 MiB old heap. The source emits an exact per-selector summary and compact per-support receipt array. The compact canonical manifest removes only that detailed rows array and measured timing/RSS, leaving every per-selector exact owner, boundary input, support, gate, ray, window and full receipt digest and the literal signed-comparison rows.

- Terminal source SHA-256: 0dc83f4dd8fd32e7fc22d711cd01fd51bcfa324a9c1b25e8cca3fac5029a99e5 (23,714 bytes).
- Bounds extraction helper SHA-256: 7ec56bac57aff23a24b9769991020d41c585b14ce85868144ce6687629177.
- Canonical 31-line compact manifest SHA-256: 31395e97073ef252436b2951dd00894f320e487805ab27a8643896e385c4f206 (34,217 bytes). All hashes include final newline.

Concatenate the two numbered manifest sections in order to reconstruct the compact exact NDJSON; its SHA-256 is `31395e97073ef252436b2951dd00894f320e487805ab27a8643896e385c4f206`. Independent replay re-extracted every bounded input interval from the original p67 arithmetic rows and reproduced all 31 exact summaries. The sole nonzero equality candidate was separately recomputed using direct divisor sums, without the scaled shortcut.
