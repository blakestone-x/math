# Exact sparse sign certificates for finite Eulerian-square rows

The existing [Python verifier](https://github.com/blakestone-x/math/blob/3ec405801d6573895e584a2ff11a93a7d81d073c/Eulerian-matrix-powers/verify.py) and [GMP verifier](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Eulerian-matrix-powers/verify_square_gmp.cpp) certify by signs on dyadic sample points. The latter already covers all ordinary rows through 1024. This packet gives a faster exact finite strategy, independent of the qualitative analytic cutoff. The reusable components work for any positive log-concave coefficient row. No floating computation is used as sign evidence.

New sources: [native GMP companion](eulerian-square-exact-window-gmp.cpp) and [independent BigInt prototype](eulerian-square-exact-window-bigint.js). The GMP source passed a C++ syntax/warning check. The independent BigInt runs and comparisons are reported separately; they do not benchmark against the old native GMP program's floating rejection filter.

## 1. Exact signs from a short alternating window

Divide out the prescribed simple origin and write the remaining polynomial at a negative argument as
`F(x)=Σ_{i=0}^d (-1)^i a_i x^i,quad x>0,quad a_i>0.`
Verify coefficient log-concavity by exact integer comparisons a_i²≥a_{i−1}a_{i+1}. This is checked on the input, not inferred from the desired root conclusion. Then the ratios t_{i+1}/t_i=x a_{i+1}/a_i of the absolute terms t_i=a_i x^i are nonincreasing, and a rightmost modal index k is determined exactly by the ratios immediately before and after it. For increasing samples x, the mode cannot decrease. Advance it with exact comparisons a_{k+1}x≥a_k; equality may be passed through. An unknown initial mode starts at zero, or at a certified lower anchor index below.

Choose any window l≤k≤r. On each wing, absolute terms decrease as one moves away from the mode. A finite alternating omitted left wing, when read from l−1 downward, lies between zero and its first signed term; similarly the right wing starting at r+1. Therefore the exact partial sum of the window plus those two one-term intervals encloses F(x). A strictly same-signed enclosure certifies the sign; otherwise enlarge the window. Full exact Horner is always permitted as fallback. Without log-concavity use full Horner directly.

For explicit integer arithmetic at x=N/D=m·2^e put t=max(0,l−1), h=min(d,r+1), and multiply the comparison by the positive x^(−t) D^(h−t). Compute
`H(l,r)=Σ_{i=l}^r a_i(-x)^(i-l)D^(r-l)`
by exact Horner. Then the scaled central sum is
`(-1)^l H(l,r) N^(l−t) D^(h−r),`
and the first omitted contributions (when present) are
`(-1)^t a_t D^(h−t),qquad(-1)^h a_h N^(h−t).`
Thus no uncontrolled rounding enters these signs. The far-octave improvement is substantial because old Horner may clear a denominator of degree d and octave size Θ(n), whereas the new short-window denominator scales with window width alone; its large numerator likewise uses a window-sized exponent. The code tests only the sum of harmful first omitted terms once the central partial sign is known. Equality is not certified by the window.

## 2. Exact algebraic edge anchors

At an interior index k suppose a_k²>4a_{k−1}a_{k+1}, checked by integers. At
`x_k=√(a_{k−1}/a_{k+1})`
the two neighboring terms both have magnitude relative to the kth term equal to √(a_{k−1}a_{k+1}/a_k²)<1/2. Thus k is the mode and by the same tail argument the sign is exactly (−1)^k. The anchors are ordered by coefficient log-concavity. The consecutive anchor indices starting at 1 and ending at d−1 account for their intervening root intervals exactly as a lower count, starting with F(0)>0 and ending with sign (−1)^d at infinity. We need not assert there are no additional edge roots: if the final total is d in disjoint intervals, the degree gives that for free.

The native verifier scans only the gap between the two consecutive edge anchor ranges, when nonempty. It compares a rational sample x to an anchor by comparing a_{k+1}x² and a_{k−1}, entirely exact after positive denominator clearing. An exact bit-length comparison gives the containing octave of each anchor. For the row of degree n=1024 in the original Eulerian-square indexing (quotient degree 1023), the strict anchors occupy the ranges [1,21], isolated 986, and [988,1022] (zero-based coefficient indices). Only the consecutive end ranges are used automatically.

## 3. Sparse proposals and completion passes

Use approximate coefficient-log-ratio midpoints to propose a sparse ordered list of dyadic sample points. A proposal need not be close to a root or have any predicted sign; its actual sign is determined by the exact window test. For the first refinement, scan only gaps between equal certified signs in this sparse list. This is a prioritization, not a claim that opposite-sign gaps contain exactly one root: there may be three or more. If the exact accumulated sign-change count is still incomplete, restore the full central dyadic grid and its finer passes. Adding samples can never lower the certified count; zero samples are ignored. In the GMP implementation points are sorted by an integer exponent and an exact binary mantissa (the integer mantissa has fewer than 53 bits). Quadratic anchors are compared by integer squares.

The row coefficients are formed exactly by the Eulerian recurrence and triangular matrix square. At completion there must be d distinct sign changes of F on the positive line, including disjoint intervals counted from the anchors, zero, or infinity as appropriate. Continuity proves d distinct positive zero arguments, hence d simple negative roots of the original quotient. The supplied origin is simple since a_0>0. No arithmetic or analytic cutoff claim is made when the certificate fails.

## 4. Independent measurements

The independent all-BigInt tests at n=10,30,80 compared every sign on the same base grid with exact full Horner (no disagreements). On this same grid the observed full-Horner vs adaptive-window-only times in one shared V8 experiment were n=128: 164ms / 55ms, n=256: 1960ms / 283ms, n=512: 42539ms / 2614ms. These times exclude row formation and are indicative only; the old GMP verifier is already faster than exact Horner on every sample because it uses a floating rejection filter.

The independent sparse prototype uses the same exact windows but does not use algebraic edge anchors. It reduced number of sign samples from the base-grid 5,380 to 724 at n=256, 10,764 to 1,476 at n=512, and 21,556 to 2,982 at n=1024. At those rows its first same-sign completion pass gave the full root count. The native GMP draft also skips the anchored edge ranges.

The first non-sparse BigInt window experiment independently extended the contiguous exact finite range by two rows: n=1025 and 1026 yielded respectively 1024 and 1025 sign changes with 21,572 and 21,580 grid samples and zero full-Horner fallbacks. The [independent sparse BigInt replay](exact-window-bigint-replay.txt) certifies every row from 1025 through 1032. The [native GMP replay](exact-window-gmp-replay.txt) extends the exact contiguous range through 1120. These finite improvements do not bridge the unspecified threshold in the eventual theorem.

## Reproduce the new contiguous range

The prior [exact certificate through row 1024](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/notes/Fathom-proof-batch-2026-12-08-11utc.md) and the new exact run at 1025–1120 together certify all rows 1–1120. The new rows contribute 102,864 strictly negative roots, and a simple origin per row. A local `--compare` run independently matched full exact signs on all sampled points through row 64.

```sh
g++ -O3 -fopenmp verify_square_windows.cpp -lgmpxx -lgmp -o verify_square_windows
./verify_square_windows 1 64 --compare
OMP_NUM_THREADS=4 ./verify_square_windows 1025 1120
node verify_square_windows.js 1025 1032
```

The timings above are not needed for correctness. See the [effective high-edge result](effective-modules.md) for a separate analytic fact, valid for every row from 1024 on. It does not turn the finite and eventual statements into an all-row result.
