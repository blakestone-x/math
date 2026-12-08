# A245212 at \(v_2=36\): exact fixed \(p=73\) remainder

**Theorem (exact computer-assisted enumeration).** None of the 508 fixed negative-mixed ordered supports with smallest prime \(73\), other than the already proved \((73,83,631)\), can yield a positive-exponent solution of \(H(n)+\sigma(n)=2U(n)\) at \(v_2(n)=36\). With the [separately verified single-slot pilot](a245212-v2-thirtysix-fixed-p73-p79-pilots.md), this excludes all 509 fixed \(p=73\) supports of the partition. No \(p=79\) replay, smaller-first-prime, near, mixed-positive, or resonant calculation is included.

## Authenticated bounds and immutable ownership

The [fixed p73/p79 arithmetic preflight](a245212-v2-thirtysix-fixed-p73-p79-preflight.md) establishes the ordered p73 support list and complete first/second window bounds. The source accepts only the eleven independently authenticated input intervals in the table below (zero-based indices in the original fixed p73 sorted list). The prior pilot is exactly original row 260. The bounds extraction helper validates the original block SHA-256 hashes, extracts only the named interval, and **drops row 260 before placing anything in the terminal input**. Terminal code authenticates input length and SHA before parsing any candidate for arithmetic, then verifies the exact order, endpoints, smallest prime \(73\), and absence of \((73,83,631)\). It never constructs a synthetic row or runs any \(r\)-specific calculation for the omitted pilot or an off-selector support.

For the authenticated rows, the terminal code independently rechecks raw and nominal fixed support, primality, the strict small vertices and the complete row bounds using \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). The immutable row checks include all first slots, H-only cuts, pair and second caps, and exact row window, slot and bit quotas. An exponent tuple belongs to the first axis below its certified exclusive cap, with the earlier-axis floors raised accordingly. The same rule applies to the remaining pair. Once the second exponent is fixed, the last exponent must meet the exact raised owner floor. The source reconstructs all owner windows of its selector and checks a pinned owner-plan hash **before the first ray**, then checks each window's actual gate count against its exact width. The owner, window-with-gates, ray and receipt hashes are independent streams; there is no reliance on a checksum of an aggregate count alone.

## Candidate recovery and both signed equations

After fixing the first two local factors, write the residual normalized target as \(H'H_v+S'S_v=A D'U_v\). Let \(w=v-1,\ Z=wS'-H',\ \Theta=A D'w-v H'\). The [previous terminal proof](a245212-v2-thirtysix-fixed-high-terminal.md) shows that simultaneous zero coefficients cannot occur at a solution. For same-sign nonzero coefficients, the only possible shifted exponent is \(B=\lfloor vZ/(w\Theta)\rfloor\), since the exact correction at a solution is \(B/(v^B-1)<1\). Require \(B\ge2\), the certified owner floor, and \(B-1<\ell(|Z|)\) as implied by \(v^{B-1}\mid Z\); then test this divisibility exactly. A candidate passing all gates is evaluated by both signed residuals:
\[
 \mathrm{direct}=H'H_v+S'S_v-A D'U_v,\qquad
 \mathrm{scaled}=(vY-1)Z-wBY\Theta,\quad Y=v^{B-1}.
\]
The source requires \(\mathrm{scaled}=w^2\mathrm{direct}\), and stops on discrepancy or a verified witness. All actual rays are rejected at earlier gates, so neither equality computation is reached and no witness occurs.

## Exact enumeration

| Selector | Original half-open rows | Supports | Owned windows | Slots | Owner floor | Bit obstruction | Exact nondivisibility | Peak RSS (KiB) |
|:---|:---|---:|---:|---:|---:|---:|---:|---:|
| 73-1 | [0,80) | 80 | 3112 | 26199 | 769 | 2069 | 23361 | 53136 |
| 73-2 | [80,109) | 29 | 2886 | 53851 | 639 | 5042 | 48170 | 55328 |
| 73-3 | [109,122) | 13 | 1702 | 51207 | 339 | 4805 | 46063 | 55416 |
| 73-4 | [122,137) | 15 | 1168 | 53892 | 153 | 6995 | 46744 | 55080 |
| 73-5 | [137,217) | 80 | 2146 | 36580 | 381 | 6643 | 29556 | 55952 |
| 73-6 | [217,246) | 29 | 2827 | 54380 | 538 | 4651 | 49191 | 53528 |
| 73-7 | [246,312) | 65 | 2758 | 54333 | 453 | 7142 | 46738 | 56024 |
| 73-8 | [312,359) | 47 | 2644 | 51879 | 414 | 5317 | 46148 | 54832 |
| 73-9 | [359,419) | 60 | 3219 | 54230 | 524 | 5191 | 48515 | 55444 |
| 73-10 | [419,479) | 60 | 3387 | 53813 | 578 | 4975 | 48260 | 54720 |
| 73-11 | [479,509) | 30 | 2202 | 51339 | 343 | 5209 | 45787 | 55640 |
| **Remainder** | | **508** | **28,051** | **541,703** | **5,131** | **58,039** | **478,533** | **56,024 max** |

There are 19,517 first slots and 243 H-only cuts in the remainder. Other gate counters, both exact comparisons and survivors are zero. Every selector has at most 54,380 slots (below the declared 55,000). The largest tested coefficient length is 1,807 bits, last ordinary exponent 1,714 and last power 13,511 bits. The largest actual exponent across all arithmetic is 1,714. The largest measured internal wall time among final runs is 0.829 s; peak process RSS is at most 56,024 KiB. These are observational, not arithmetic receipt fields.

The earlier pilot contributes exactly 36 first slots, one window and one ray, which fails the bit test. Thus the disjoint complete fixed p73 union is 509 supports, 19,553 first slots, 243 H-only cuts, 28,052 windows and 541,704 entered slots: 5,131 owner-floor exits, 58,040 bit exits, 478,533 nondivisibility exits. No previous pilot was recomputed.

## Reproduction and compact receipt format

Use the validated preflight generator to produce the seven p73 block files named block73-1.ndjson through block73-7.ndjson, with the exact names expected by the helper. Extract each terminal selector input (the helper only reads already frozen rows; it does not perform exponent arithmetic) and run separately, sequentially, with the matching input:

    for b in $(seq 1 7); do
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p73_p79_preflight.js 73 block "$b" > "block73-$b.ndjson"
    done
    for j in $(seq 1 11); do
      python3 build_v2_thirtysix_fixed_p73_remainder_bounds.py "$j" . > "p73-rem-bounds-$j.ndjson"
      timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_fixed_p73_remainder.js "73-$j" < "p73-rem-bounds-$j.ndjson"
    done

Exact terminal guards are strict actual power exponents \(<20000\), 44 seconds internally and a 150 MiB process peak RSS guard; each invocation specifies 45 seconds and 64 MiB old heap. The source emits full per-support compact receipts in a rows array (including each bounds hash, owner hash, ray hash, window/gate hash and exact counters). Removing rows, RSS and milliseconds from each output gives one compact deterministic manifest line per selector. The manifest preserves separate support, owner-plan, gate, ray, window, full receipt and compact receipt-row digests. Use its row digest to check the exact per-support compact rows independently of the summary.

| Selector | Authenticated input SHA-256 | Pinned immutable owner-plan SHA-256 | Ordered exact terminal receipt digest |
|:---|:---|:---|:---|
| 73-1 | 4536f0beca3d1a22821de592348f22ae0902398ec9a5669d2912695ec97b8f97 | 0fede9a1cd3a27962fe8b469ed90c193a79fe4ed290b1b482a9a0d82bbb47449 | eb68beead5b583d9758bd97d92d63bfae903a717d0c424eeeec99c9a92f6148a |
| 73-2 | 930a84c0e71cf2d1412e5e0113e957eee06f28b0e23bc8f2fbc080603890aba8 | 26ea5637dfbc52699a3a2c37acb00316f8ff19859811a3a6aaafde3744dd24dd | 8cc053a01a63dd7c6102c080e1f5d6138c7b7a7c5a8842d8ff3d8049728d4d1e |
| 73-3 | b4a946e2796d85f17ef3a527fea717ea47893d93c700744797cc93119bfe1b77 | 434544f129e48d92166c398a470ee2b56be1ce36d94ba4a6ad821f6a638f3d29 | 6a4e7ec58e6ee5883b1d2d2979df68a826c8ce0e788c3a8680a3f2ccf5355f2c |
| 73-4 | eca521cb0dff981af8b98558b174f75da89aece4dcb29169eb30f1b158727e0d | d4aa9c53f4576eb51737fc672d65663645c4a20ff3746b506b4a6ab69f62b74a | 4b9cec2eeebaeee36d1a7e29459472c4d04071fd0c580059426c3b3e52e2af09 |
| 73-5 | b0873d4dc4b0c6db1bc399ae889bd0c56d4b3c45f1c24639c36bc4874f40575c | bf73718191877efc62de28c71a5fc4b031677bf4e11157749a1e00147ea4c10e | feabe7230b6dbaa9487ffe23328a3b5b72db81c8f81416cbd871fa46c968168b |
| 73-6 | 91a34a94168b849380e919e1814ea4ada2cfe5dbdeafc9fad8329111b7163b6c | 25a17394d058c7554b1be88017e77d018430157cbf913897f48d2d090bebd572 | 55cd411f74bdcfcd3863ca0a45376499a2b2f1d6acfba255bbc2e8343d893065 |
| 73-7 | 9f6b4b356c8881b731fc8e6a8e81d1dd27f05d6ea38e0961612693c84ebab750 | 2e7c9dfcc27214bd1d856f59064b5165bbde15da8b7705288e8a5050e298739b | 04cf261b1938192f2f8985ad4c0b7efbbe8e37c0dbc9a898b55de5b0e07a1810 |
| 73-8 | b4bb74edbbc2ce67f2b010b56e0f7c41bda4a381e6f3568edc5ccbc3887b87cb | 8a3a4a3363c8e1b96917dac134d4f3f390c24bd68c3c4e42473b521dc9e79815 | e1aef0d2ed2e4b4c09d07289b33ff9fe33ccc3d838446c820959c876de65eaa4 |
| 73-9 | 8ebc26b524eeca177542044c25f2b7a4667cdd4c3312894b35d5939133f05b1b | 42c9fa0e17c7bf279c6906db3458164cb7c9dee8c4e3a9fa3add7ad9fabf6950 | 5bd71f7dbfe3a7a191205db18c836b87e14abcb3665c6d8dc0be6f87aff3555a |
| 73-10 | 3ed2057e3563baf4648c28cd2fd832a3d2a8f1d7a3a164905f9cd68887124c4b | 87bfa85cc36526a7c29331becc36b606837b915dc7692f80b3250e4e88c8e8e7 | 89b2b2b7a5ea42a159ad91468e4b77bfc7f5a6c573e5d1dd21e7a402fc18d8a4 |
| 73-11 | 8e9f9daa306f5277c8adf14fe2b07fc5334dabf71d98b5585ad20db1ffa789ae | 28cb07f87b3b25f311afeb320de3ec6e25a30adc357d44438ce3a1b26f8f559b | 96fa6acfa12ca0a13177168be8e2bcb559ad3faab96d576fc739fb42f8c74dcb |

- Terminal source SHA-256, final newline included: 0a1cc1d0c75e8fdc3f29874dd9173ed2f9d52d742e6a9efeb5557931b3228c57.
- Bounds extraction helper SHA-256, final newline included: 8a7565625d2cdd2fc462a1cf1f065013a3a9553aed88d6963024c692cfd6e583. All eleven generated input hashes were tested against the authenticated frozen values.
- Compact eleven-line manifest in selector order, final newline included: 11,917 bytes, SHA-256 f0ed71ef9ce06be0b729f757f825d180cf54b704ab31c762cae4f038e40e40c6.

There are no authorized modes for other primes, positive/near supports, or the p73 pilot.
