# (59,97), A=37: grouped quotient recovery and thirteen exact prefixes

This is a partial result for the positive-near fixed pair (59,97), with third prime r≥101: no solution has the 59-exponent 2 through 14 inclusive. It does not rerun the previously closed exponent 1 and does not address any exponent above 14. Use the frozen arithmetic-only preflight, source SHA 41c873f96bf7a5464a08ae51125d1331075ba71bb1b7d557a9c6b648df4fb272, for the exact finite exponent cover and the proof Z≠0 at any prime solution, including the exceptional target-divisibility branch. All thirteen selected prefix rows agree exactly with immutable preflight block 1.

## Exact, maximal owner intervals

Fix the first two exponents (e,f) and write P=G H(u^e)H(v^f), Q=J σ(u^e)σ(v^f), W'=37·2^37 U(u^e)U(v^f), η=W'−P>0. The last exponent is d=D−1, with D in its frozen inclusive integer interval. Put g(D)=ηD−Q>0 and N(D)=P(D−1)+Q. At a solution the local equation gives N/r≤g<N/(r−1), so r=ceil(N/g). This identifies at most one integer candidate per slot.

At the first unassigned slot D0 let r=ceil(N0/g0), a=r g0−N0≥0, b=g0−a>0, and s=P−rη. At offset j≥0 the candidate r stays the same iff a−js≥0 and b+j(s+η)>0. If s>0, its admissible offsets are j≤floor(a/s). If s+η<0, they are j≤floor((b−1)/(−s−η)), with the subtraction by one required by strict integer inequality. These cases are mutually exclusive because η>0. Otherwise both inequalities hold throughout. Intersect with the current owner window, then jump to end+1; the process gives a disjoint exact cover. Endpoints and the first next slot (if any) are checked independently by cross-products. In each nontrivial branch the code compares slack with one step and with the entire remaining width, so singleton and constant-tail cases require no extra boundary division; only an interior run requires it. This remains exact for rapidly changing and very large r and does not predict a universal speedup.

There is also a candidate-free bound on the number of required runs. Let Δ=|Pη−(P+η)Q|. The variation of the monotone ratio between k and h is Δ(h−k)/(g(k)g(h)). On a suffix [k,h] the ceiling takes at most 1+ceil(variation) distinct values. A scalar prefix [l,k) costs at most k−l runs. The unrounded bound F(k)=k−l+1+Δ(h−k)/(g(k)g(h)) has difference F(k+1)−F(k)=1−Δ/[g(k)g(k+1)]. This is nondecreasing. Therefore binary search for the first k<h for which g(k)g(k+1)≥Δ, or k=h if none. Taking the ceiling at this k gives the best upper bound over all such splits, with no candidate recovery or remainders. The bound is checked separately for each column and the whole selector.

## Accounting and narrow exact arithmetic

With Z=(r−1)Q−P and Θ=(r−1)W'−rP, reducing the local equation after multiplication by (r−1)^2 gives r^d | Z. Also Z≡−(P+Q) mod r, independent of D. Thus one modular calculation rejects the whole constant-r run whenever r∤P+Q. A proper small divisor also rejects the whole run. If Z=0 use the preflight nonvanishing argument for a true prime solution rather than assume r∤W'. For nonzero Z, with b_r the binary length of r, necessary d(b_r−1)<bit_length(|Z|) clips the high exponents. Among the rest, repeated exact division of nonzero Z by r computes min(v_r(Z), largest outstanding exponent); primality of the integer candidate is not needed for this divisibility statement. This excludes all d above that truncated valuation before constructing r^d. The residual code independently verifies r^d | Z for any survivor and computes both signed expressions
    P H(r^d)+Q σ(r^d)−W'U(r^d)
    (r·r^d−1)Z−(r−1)D r^d Θ.
Their exact multiplier is (r−1)^2. Both values and the tuple are written before any equality/disagreement abort. A proper divisor is a mathematical rejection; there is no inference of primality merely from not finding one.

## Frozen replay and results

Run each command in its own process (exactly these three selectors):
    timeout -k 1 45 node --max-old-space-size=64 verify_grouped.js plan 1
    timeout -k 1 45 node --max-old-space-size=64 verify_grouped.js exact 1
Replace 1 only with 2 or 3. Both modes reproduce and validate the same pinned owner and prefix row digests. Plan mode exits before candidate recovery. Strict actual materialized exponents <20,000, elapsed guard <44 s inside the outer 45-s cutoff, and internal RSS cap 150 MiB. Source SHA-256 a38f0fefa164cf75481fa03fd301d2d479ade6c2bf73dcfc02676b7b7cc5f449. The synthetic harness extracts only the three pure functions from the SHA-pinned source; its exhaustive oracle verified maximal ownership on 35,189 synthetic runs / 218,480 slots, the minimum variation estimate on 8,144 synthetic domains, and 333,312 signed valuation tests. No mathematical candidate from the actual pair was used in the synthetic harness.

| Selector | e | Columns | Slots | Verified run cap | Actual runs | Proper divisor | Failed mod r | Above exact valuation | Final comparisons |
|---:|:---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2–5 | 110 | 1,698 | 1,599 | 1,571 | 1,350 | 341 | 7 | 0 |
| 2 | 6–9 | 156 | 3,034 | 2,942 | 2,905 | 2,413 | 621 | 0 | 0 |
| 3 | 10–14 | 257 | 6,101 | 5,943 | 5,886 | 4,886 | 1,208 | 7 | 0 |
| **Total** | **2–14** | **523** | **10,833** | **10,484** | **10,362** | **8,649** | **2,170** | **14** | **0** |

All zero-coefficient and valuation-bit gate counts were zero. All 10,833 owner slots are accounted for. Run count was 4.35% below the slot count on these small bounds only. Actual terminal RSS 46,336 / 46,976 / 58,912 KiB, with 35 / 50 / 90 ms reported. Canonical receipts include exact per-prefix counts and run hashes, global run hash, column receipt hash, and zero residuals:

1. 5c971601e61bcff5824117d7a1f185ac9747d5e94651b67bed01704a67a93e56
2. c1df716ab6e84d97387e5aa2799d5f058a19309f60e22628b1b409e9419dc379
3. 291d74f79a12e63e7a74ad756370afbdf4df3223f533f8552752a3a05ff722d3

A second implementation, verify_independent.py, reads the three separate bounds CSVs authenticated with the exact owner hashes. It visits each original slot in scalar order, recovers r with implicit quotient/remainder, proves primality independently by exact trial division through floor(sqrt(r)), and bypasses all grouping, modular and valuation gates. It computes H, σ and nτ(n) from explicit local divisor sums, including at 2^36, and checks the original signed equation. Original residuals are nonzero in all 317 / 491 / 949 prime cases. Replay using "timeout -k 1 45 python3 verify_independent.py N < ownersN.csv". This is an independent stronger comparison on all prime candidates in the same bounded windows, not an expansion of scope.
