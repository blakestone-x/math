# Faster rigorous finite Eulerian-square checks by bounded dyadic coefficient enclosures

This packet complements [the exact-window GMP/BigInt verifier](exact-window-verifier.md). It certifies ordinary Eulerian-square rows using exact integer dyadic enclosures from the beginning, not just during Horner. It does not use or quantify any eventual all-degree cutoff.

Sources: [independent JavaScript/BigInt verifier](verify_square_ball_rows.js), [native GMP/OpenMP implementation](verify_square_ball_rows.cpp), and [exact replay receipt](dyadic-ball-rows-replay.txt). The JavaScript source was executed; the native source passed a compiler syntax/warning check but was not benchmarked here. Suggested local commands:

```
node verify_square_ball_rows.js --check
node verify_square_ball_rows.js 1251 1280 1408
g++ -O3 -fopenmp verify_square_ball_rows.cpp -lgmpxx -lgmp -o verify_square_ball_rows
./verify_square_ball_rows 1251 1280 1408
```

## Exact semantics of an interval

A ball (l,h,e) with integer l≤h denotes the closed real interval [l,h]·2^e. For any signed l,h, replacing them by floor(l/2^k), ceil(h/2^k) and adding k to the exponent enlarges that interval. Arithmetic shifts implement floor, and ceil is its signed negation. To add intervals, align both to the larger scale with those outward roundings, add lower endpoints and upper endpoints, and optionally shorten again. Negation swaps endpoints and changes signs. Multiplication by a positive dyadic scales endpoints exactly. Products of two nonnegative intervals are enclosed by the products of the corresponding lower and upper endpoints. These statements are exact even in cancellation and at signed zero. The mantissa limit P is a target; a final upward rounding can create one extra leading bit and is not truncated inward.

An enclosure can certify a positive or negative sign only if both endpoints are strictly on that side of zero. If it contains zero, the sample result is UNKNOWN and can be ignored. There is no implication that the tested polynomial has a zero there.

## Building the square without full integer coefficients

Starting with A(0,0)=1, use the standard nonnegative Eulerian recurrence
`A(n,k)=k A(n-1,k)+(n-k+1) A(n-1,k-1)`
with absent entries zero. A table entry is an outward dyadic enclosure. Coefficients of the degree-(n−1) quotient Q_n=P_n/x are
`a_{j-1}=Σ_{k=j}^n A(n,k)A(k,j).`
Every product is nonnegative. To compute one coefficient enclosure choose a single integer scale
`E_j=max(0,max_{k≥j}(B(n,k)+B(k,j)−P)),`
where any positive upper endpoint h·2^e has strict upper magnitude 2^B with B=e+bitlength(h). For a term whose product upper exponent is at most E_j, the product divided by 2^E_j is in [0,1]. Skip both mantissa products and add the coarse integer interval [0,1] instead. For every other term, multiply lower mantissas and upper mantissas, align exactly to E_j by signed integer floor/ceil, and add these endpoints. At the end multiply by 2^E_j and shorten outward if desired. The skipped contribution is exactly the same integer bracket the directed alignment would have produced for that term's positive mantissa upper bound.

The coefficients therefore require storage of bounded-size dyadic mantissas instead of assuming the full Eulerian table's factorial bit lengths for every operation. There is no need for a relative-width estimate to prove correctness. Increasing P tightens the available enclosure in practice; if insufficient, retry with a larger P or use the existing full-coefficient exact method.

## Exact sign windows under uncertain modes

Check positive lower bounds for all coefficients and certify actual log-concavity by comparing
`(a_k^lower)^2 ≥ a_{k-1}^upper a_{k+1}^upper`
with exact dyadic comparisons. This uses interval bounds only; it does not assume real-rootedness to validate the test. If the test fails the verifier uses interval Horner on the entire row instead of a modal tail bracket.

For a positive dyadic x and certified log-concavity, let t_i=a_i x^i. Their adjacent ratios are nonincreasing. To bracket a rightmost mode, advance the lower index L while t_{L+1}≥t_L is certified by the corresponding lower-vs-upper comparison. Advance the upper index R until there is a strict certificate t_{R+1}<t_R, or until the last index. Exact comparisons are used, and an inconclusive individual comparison can widen the bracket rather than assert which term is larger. On increasing x, a rightmost mode is nondecreasing, so one may reuse the previous lower index. Resets before different sorted passes recover the same premise.

For a window containing the entire mode bracket, interval Horner encloses the finite signed sum. Every omitted tail has nonincreasing magnitudes away from the bracket and alternates, so it is between zero and its first signed term. Those first terms are themselves enclosed with outward dyadic products (including powers by repeated squaring). The implementation multiplies by a common positive factor x^(-t) so that the left omitted term and the right omitted term have nonnegative powers after scaling, avoiding reciprocal division. If the rounded finite sum and adverse omitted-tail bound still give a strict sign, that sign is certified. Grow the window or use the whole interval Horner otherwise; a still unresolved sample remains unused.

As in the exact-window code, approximate ratio midpoints merely propose positive dyadic samples and the first gap-completion grid prioritizes intervals whose certified ends have equal signs. A full initial grid also remains available. All sorted sample comparisons are exact comparisons of scaled binary mantissa keys (the mantissas fit in 53 bits), and every counted sign is strict integer-interval evidence. Origin and infinity signs follow from the positive constant term and the true monic quotient. If the exact count reaches n−1, the degree forces n−1 distinct simple negative roots, plus the simple origin. No successful claim is made on an incomplete row.

## Checks and scope

The independent `--check` path computed 4,656 exact Eulerian coefficients and 4,656 exact squared-row coefficients through row 96 and verified every enclosure against them at only 48 mantissa bits. It also checked 1,260 strict sample signs at seven rows through 128 against independent exact-integer Horner. No disagreement.

At P=1408, the large-row replay reported verified log-concavity and strict alternate signs for each complete row in the receipt. Around row 1250 the coarse exponent test skips roughly 43% of the positive products (e.g. 336,298 out of 783,126 at row 1251), and the verified rows use only the first same-sign-gap refinement. Typical shared-runtime measurements in the replay are approximately 1.2–1.6 seconds for forming a squared-row enclosure and 6–8 seconds for the certified sign search. These are JavaScript experimental measurements, not a guaranteed complexity or benchmark against the native GMP programs.

At P=1408 all thirty new rows 1251–1280 complete, with 37,935 new simple negative roots and thirty simple origins. See [the exact replay](dyadic-ball-rows-replay.txt). At n=768 a comparable same-process shared-runtime pilot of both independent JavaScript methods returned 767 negative roots using 2,522 certified sample points each. Exact-coefficient sparse construction/search reported table/row/sign times of 322/11773/1328 ms; dyadic-coefficient sparse construction/search at P=896 reported 1065/356/2428 ms. This measured about 3.5 times lower end-to-end time for this row; all other performance claims remain scoped to the reported prototype and resource conditions. Native compiler flags and implementations affect performance.

Optional fourth numeric argument `refinements` (default 1, allowed 0…5) controls extra grid passes. Insufficient precision or grid coverage is reported as incomplete; retry with larger P or refinements, or use the independent full-coefficient verifier. No estimate or unproven sample sign is counted in any fallback.

## Independent native execution and complete range

The native verifier was compiled with `-Wall -Wextra -O3 -fopenmp` and run with arguments `1251 1280 1408`. Every row was certified, with 37,935 new strictly negative roots and a simple origin in every row. The [exact coefficient and sign cross-check](verify_square_ball_rows.js) reported 4,656 Eulerian coefficient enclosures, 4,656 squared coefficient enclosures and 1,260 signs against integer evaluation. See the [native replay](dyadic-ball-rows-gmp-replay.txt). Together with the [previous contiguous range](exact-window-1250.md), this certifies rows 1–1280; it does not establish the all-degree theorem.
