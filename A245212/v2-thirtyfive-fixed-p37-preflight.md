# A245212 \(v_2=35\): fixed \(p=37\) arithmetic preflight

The [nominal-prime support partition](nominal-prime-upper-support.md) has exactly **15,903 fixed negative-mixed supports** with smallest prime 37. This is the last open fixed-first-prime selector; the preflight does **not** complete it. The [conditional small-vertex proof](v2-thirtyfive-fixed-p67-preflight.md) checks \((37,1297,1301)\), which bounds the vertices coordinatewise even though the first actual fixed \((q,r)\) pair is \((1753,1759)\). The [analytic axis and ray bounds](v2-thirtyfive-fixed-high-preflight.md) give 617 analytically empty supports, 1,579,500 first slots with 5,266 H-only cuts, 1,988,094 second windows, and **180,451,175 prospective ray slots** across 646 disjoint shards. No terminal-ray loop, paired terminal coefficient, congruence, or prime-power equality was computed.

## Exact high-floor retirement without materializing a high power

Here \(p=37\), \(A=36\), \(t=2^{36}\), \(G=35t+1\), and \(J=t-1\). Put \(P=pqr\) and \(W=(p-1)(q-1)(r-1)\). The fixed-support bound \(r\le\lfloor(N_0-1)/D_0\rfloor\) in the nominal partition, with \(N_0=36(p-1)(q-1)\) and \(D_0=(p-36)q-36(p-1)>0\), gives
\[
 K=35P-36W=N_0-D_0r\ge1.
\]
In the normalized all-infinite vertex \(C=N/D\), use \(N=GP,\ D=tW\), so \(g=N-36D=tK+P\ge t\). At base \(v\), the exact axis lower floor \(F_v\) is found from \(m_v=\lfloor N/((v-1)g)\rfloor\): if \(m_v\ge2\) the only boundary is \(B=m_v\), which passes precisely if \(v^{m_v}[N-(v-1)gm_v]<N\). The bracket is positive odd. Hence if \(m_v\ge\operatorname{bitlength}N\), no power is needed and the floor is \(m_v\); otherwise the actual power is constructed only under the 20,000 cap. The floor satisfies \(F_v\le m_v\) and \(F_v\ge m_v-1\) when \(m_v\ge2\).

Since \(G/t<351/10\), \(q,r<5000\), and \(v-1\ge36\),
\[
 m_v\le \frac{(351/10)\,37\,(4999)^2}{36}<10^9,
\]
so the symbolic exponent-floor conversion is exact. If any \(F_v\ge20{,}000\), then \(N/g\ge36\cdot20{,}000\); since every \(w_u=u-1\le4998\), every \(m_u\ge144\) and every \(F_u\ge143\). Such supports are **analytic-only** by the uniform top cutoff \(a_0\le80\), proved as follows. The [top proof's](v2-thirtyfive-fixed-high-preflight.md) monotone constants
\[
 D_1=tW(r-1),\quad D_2=D_1(r-1),\quad D_3=tW^2,\quad
 K_1=\lceil160D_1/36\rceil,\quad K_2=\lceil80D_2K_1/36\rceil
\]
are bounded by substituting \(W=36\cdot4998^2,\ r-1=4998\). The exact integer tests then give \(G\cdot80^2>J\cdot4998\) and \(37^{81}>16D_3K_1K_2\cdot81^3\); the two sides of the latter comparison have 422 and 371 bits. Thus 80 is a valid top bound for all these supports, regardless of a large symbolic floor. Since the analytic cutoff has no first windows when all floors exceed it, the optional weighted harmonic cut cannot reintroduce a first window. The checker asserts \(F_{\min}\ge143\) and zero windows in every large-floor case before calling local exponent code.

There are exactly **202** such large symbolic floor supports, all analytic-only; max floor 1,883,426 at \((q,r)=(2069,3467)\). The guarded ordinary local power and auxiliary pair-certificate materialization maxima observed over the catalog were 8,889 and 350. Auxiliary power loops and ordinary local expressions including \(v^{e+1}\) have a strict 20,000 hard cap; no symbolic exponent at or above 20,000 was materialized.

## Canonical ordered support, blocks, and shards

The exact fixed support list is ordered lexicographically by \((q,r)\), inclusive endpoints \((1753,1759)\) and \((2579,2593)\). Its ordered pair JSON SHA-256 is `9cf97f7b0a1fff7c7e6f8988fa8774f242b66d062a0c2a4c5be0dfd998340716`. The canonical catalog NDJSON is deliberately **regenerated**, one 256-row absolute block at a time (final block truncated). This gives 63 blocks. Within a block, close a shard before the next support if it would exceed 176 supports, 12,000 nonempty windows, or 300,000 prospective slots. Shards never straddle blocks, their half-open rows are checked adjacent without overlap or gaps, and all 646 have nonzero prospective work.

Each support row is
```
[q,r,analyticOnly,firstSlots,HonlyCuts,secondWindows,slotCeiling,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxAxisFloor,maxLocalHbits]
```
The manifest contains the overall and each block's exact support and shard counts, ordered block and row hashes, and these per-shard fields:
```
[start,end,firstPair,lastPair,analyticOnly,firstSlots,HonlyCuts,windows,slots,
 ZbitCap,firstCapExclusive,secondCapExclusive,maxPerSupportSlots,
 containsAnalyticOnly,maxPrime,rowsDigest]
```
The maximum exclusive first and second caps are 280/970. The largest coefficient-bit cap is 6,705 and the largest last-power bit ceiling is 87,165, from \(B-1<\operatorname{bitlength}|Z|\) and the largest prime's bit length in the corresponding shard. This is a bound, not a materialized terminal power.

The frozen manifest fragments `v2-thirtyfive-fixed-p37-manifest.part1`, `.part2`, and `.part3` have 45,000, 45,000, and 21,702 bytes; concatenate them in order without a separator. Only the third includes the final newline. All 63 canonical block-line SHA-256 values and both complete catalog and manifest hashes are pinned in the final source.

## Proposed smallest pilot and allocation models

**Block 8, local shard 8**, absolute interval \([2047,2048)\), is the smallest by prospective slots and contains just \((37,1789,3301)\). It has 127 first slots, zero H-only cuts, 156 nonempty second windows, and 10,353 prospective rays, all in that one support. Its exclusive first/second caps are 68/433 and coefficient/power bit caps 3,113/37,356. Exact shard row digest `4c92a562125b49e446c509067e926cd816b0e683e92256d0126049eff81c1680`. Block 8 absolute rows \([1792,2048)\) have canonical block-line SHA-256 `67044df7096cd068ab2ab9d4cac5d51816e6643934d9fc0b95cb89937a9d9218`.

The four allocation-only models hold the exact planned window/job records and simulate filling the local-power cache on distinct projected second-coordinate keys; they do not evaluate a terminal prefix or ray. The model time forecast is advisory (2.5 seconds plus 20 microseconds/slot), and advisory RSS adds 32 MiB to model peak. The exact terminal gates would still require a separate authorized run with one process, 45 seconds/64 MiB old heap/150 MiB measured RSS and all per-support limits.

| Scope | Windows | Prospective slots | Model wall / peak RSS KiB | Advisory wall / RSS KiB |
|:---|---:|---:|:---|:---|
| Block 8 shard 8, smallest, original model | 156 | 10,353 | 0.110 s / 51,548 | 2.708 s / 84,316 |
| Block 8 shard 8, final digest-asserting model | 156 | 10,353 | 0.114 s / 50,848 | 2.708 s / 83,616 |
| Block 3 shard 8, maximum coefficient/power bits | 1,758 | 281,635 | 0.301 s / 66,240 | 8.133 s / 99,008 |
| Block 1 shard 1, maximum windows | 8,906 | 295,304 | 0.394 s / 68,860 | 8.407 s / 101,628 |
| Block 13 shard 1, maximum slots | 3,776 | 300,000 | 0.375 s / 65,288 | 8.500 s / 98,056 |

The 63 catalog processes were consecutive, with 20-second timeouts, 64 MiB old heap and hard 150 MiB RSS. Maximum in-process wall time was 1.761 s and measured RSS 81,820 KiB; manifest assembly used 66,528 KiB. The 180,451,175 count is the bounded size of an unfinished terminal stage, not a claim of work already done.

## Reproduction

```sh
set -e
: > p37-catalog.ndjson
for b in $(seq 1 63); do
  timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_preflight.js block "$b" >> p37-catalog.ndjson
done
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_preflight.js manifest < p37-catalog.ndjson > v2-thirtyfive-fixed-p37-manifest.json
timeout -k 1 20 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_preflight.js block 8 > v2-thirtyfive-fixed-p37-block8.json
timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_preflight.js model 8 8
```
Canonical SHA-256 values, final newline included:
- Source `3ab11851994321ce70b0ae15cd4d29000e96fb96062b8fb8f5c2b36bb68af790`.
- Regenerated ordered catalog NDJSON `b9741633618fe5e728d7ae4d4c0955178325358008f199dddc8f8338d91b90d0`.
- Concatenated manifest `17f773c235d78f33db711b2b0b0d7d104f0f42bae2becd6c4c42f0f37cf4d97c`.

The final source only adds the already observed canonical digest assertions; its syntax, block 8 digest and smallest allocation model were independently exercised in the final execution. Neither the smallest shard nor any other \(p=37\) shard has run a terminal ray or equality test.

## Independent catalog replay

A fresh, sequential replay reproduced the exact ordered catalog for all 63 blocks and the exact manifest SHA-256 under the documented caps. It also reproduced the pinned block 8 file and the allocation-only model for shard 8. These arrays are generated directly by the committed checker; no data fragments are needed.
