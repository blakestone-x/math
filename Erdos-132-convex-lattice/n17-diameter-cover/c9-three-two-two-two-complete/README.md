# No diameter nine-cycle of deficit multiplicities 3,2,2,2 with at most eight distances

**Theorem.** A simple diameter C9 in a planar set whose distances number at most eight cannot have four distinct turn deficits with multiplicities `(3,2,2,2)`. No hypothesis on total point count, diameter multiplicity, or the existence of leaves is used.

Normalize the diameter to one and define the deficit as the smaller angle between the two unit spokes. By the [odd-trunk angle lemma](../diameter-odd-trunk-two-deficits.md), the deficits are in `(0,π/3)`, total π, and the star traversal is rim step four. Its successive directed unit edges turn by `−exp(−it)` across a deficit t. The nine vertices are strictly extreme, and no noncycle chord of the trunk is unit (it would give an even diameter cycle).

## 1. Palette and rank-only necessary constraints

Put `ℓ_t=2sin(t/2)`, `S_t=ℓ_t²`. Let M_k be the largest chord length at ordinary convex offset k. By the [strict offset-maxima theorem](../diameter-odd-trunk-offset-maxima.md), `M1<M2<M3<1=M4`. The rim chords furnish four distinct measured old levels `ℓ_t` for the four deficits. The maxima M2 and M3 are actual measured nonunit chord lengths strictly above all those old levels. Including the diameter, the core already has at least seven distinct distances. If it has only seven, pad its nonunit palette with a single dummy level **strictly between M3 and the unit**. Assign this dummy to no incidence. This does not alter comparisons or any of the necessary tests. If eight are present no padding is needed. Thus in all cases the four old ranks are selected from the first five positions among seven nondiameter ranks, giving exactly five available placements. Both M2 and M3 are always real, measured ranks.

Write i for a deficit index in **star** order. The three-unit-edge chord beginning just before angle i has square
```
F(a,b)=3−2cos a−2cos b+2cos(a+b)
      =1−2ℓ_aℓ_b cos((a+b)/2).
```
It uses two consecutive deficits a,b and is at ordinary convex offset three. The four-unit-edge chord from that start has square
```
G(a,b,c)=S_a+S_c+2ℓ_aℓ_c cos(b+(a+c)/2),
```
uses three consecutive deficits, and is at convex offset two. The formulas follow by summing the unit vectors; for G pair the first and last two-edge chords. F is strictly decreasing in either input on `(0,π/3)`. G is strictly increasing in both endpoint angles, strictly decreasing in its middle angle, and exceeds both endpoint squares there. For example, `b+c/2<π/2` implies
```
G_a=2sin a+2ℓ_c cos(b+a+c/2)>2(1−ℓ_c)sin a>0
```
and
```
G−S_c=ℓ_a(ℓ_a+2ℓ_c cos(b+(a+c)/2))>ℓ_a²(1−ℓ_c)>0.
```
The middle derivative is negative because the sine of its positive phase below 2π/3 is positive. Equal F input pairs, or G triples up to exchanging their endpoints, must share their output rank.

Every G chord has a strictly larger convex wing at offset three. For the G triple starting at i, whose star endpoints are i−1 and i+3, the two possible F pairs are at star indices (i+4,i+5) and (i+6,i+7), all indices modulo nine. This follows either by drawing the two convex extensions, or by noting that rim step +1 is star step −2. At least one of these F ranks must be larger than the G rank.

Generate the four-rank angle words with a threefold rank and three double ranks, identifying cyclic rotations and reversals. The checker fixes the smallest rank in the first position and retains the lexicographically least equivalent word. It then enumerates all assignments of ranks to its F and G inputs, using the strict monotone comparisons, strict wing alternatives, and the G endpoint lower bounds. A quick initial F bound is also safe: the second-smallest deficit is less than U/2, since at least six deficits are at least that large and the others are positive. For an F pair drawn from the two smallest ranks, the angle sum is less than U, which implies F exceeds both input squares. The output of this rank stage is exact.

| Rank gate | Count |
|---|---:|
| Canonical four-rank words | 1,728 |
| Words with an admissible ordinal F/G assignment | 57 |
| Word and old-rank placements | 78 |
| Fully labeled F/G assignments | 4,236 |

## 2. Exact affine angle feasibility

Divide all angleified distances by U, so unit has angle one. There are seven nonunit rank-angle variables, strictly ordered between zero and one. The weighted old deficit sum is three; eliminate the largest old angle with its positive multiplicity. The following additional inequalities are linear and necessary.

1. If `F(a,b)=S_c` and c≤b, then a+b>U, since for a+b≤U the expression `F(a,b)−S_b=1−2cos a+2cos(a+b)>0`. Also b>1/2 radians by `1≤4sin(b/2)sin(a+b/2)<2b`, giving normalized b>21/44; analogously for c≤a.
2. If the sorted F input pair (a,b) strictly surrounds another sorted pair (d,e) and its F output is no larger, it must have larger sum. Indeed `1−F=4(cos z−cos(T/2))cos(T/2)`, where T is the sum and z the half-spread; it increases strictly in T and decreases strictly in z. Comparing outer and inner pairs gives the asserted linear condition.
3. A G chord is the sum of its two two-edge chords, so its length is strictly below ℓ_a+ℓ_c. On the angle window, `(3/π)t≤ℓ_t≤t`. Thus with normalized ranks and G output k, `21·angle_k<22(a+c)`, using π<22/7. If G is no smaller than either consecutive three-edge subchord F(a,b) or F(b,c), then a+b+c>U. For example
```
G(a,b,c)−F(b,c)=1−2cos a+2cos(a+b)−2cos(a+b+c)<0
```
whenever a+b+c≤U.
4. Apply the same length-to-angle estimates to each triangle on the nine reference vertices. If its three normalized angles are x≤y≤z, then `22(x+y)>21z`. Its distances are known rank labels from the unit or the star offsets two, three, and four, corresponding respectively to the old deficit, F, and G.

The affine checker uses SciPy to **propose** rational witnesses, then verifies every status exactly over the rationals. For a feasible chart it checks a rational point satisfying every strict inequality. For an impossible chart it checks a nonzero nonnegative rational weight vector whose combination cancels all variable coefficients and yields a nonpositive constant. Such a combination contradicts the strict positive rows. A failed rational reconstruction throws rather than trusting a numerical status. Exactly 3,898 assignments are rejected, and 338 are retained over 23 words and 32 rank placements.

## 3. Exact outward phase exclusion

The final verifier receives the 338 label profiles from the exact affine checker. Its variables are the three smallest old normalized deficits; solve the fourth from the weighted sum three. For old rank i a safe upper bound is three divided by the total multiplicity of ranks i and larger. Thus each chart has an explicit closed three-dimensional starting box. At a box:
- impose strict old angular order and aperture;
- multiply the successive directed unit-edge rotations and require that their complex vector sum can vanish;
- evaluate all compact F/G squares outward, intersecting all boxes that have the same prescribed label, including their old square if applicable;
- require strict ordering of every pair of **measured** labels and use the diameter-one interval bound. A padded or never-observed label has no required value and is not given a geometric test.

The enclosure uses integer fixed point of denominator 10^27, Machin's identity for π/3 and alternating rational sine/cosine bounds on the relevant ranges. Boxes split with shared endpoints. No ratio premise, support extension, or hard-face omission enters the proof: a depth or work cap throws. All 338 angular profiles are excluded. The replay visits 24,246 boxes, with maximum depth 19 and terminal cut tallies 1,301 angular-order, 2 closure, 10,713 inconsistent distance labels, and 276 strict palette-order conflicts.

## Replay

Run the three stages in order:
```sh
node verify-ranks.js --summary
node verify-ranks.js | python verify-affine.py
node verify-ranks.js | python verify-affine.py --json | node verify-phases.js
```
The Python verifier requires SciPy to propose certificates. All acceptance and rejection criteria in all three stages are checked by exact integer, rational, or outward interval arithmetic. The result covers reflected and nonreflected words together, including any repeated neighboring occurrences of an individual deficit allowed by the `(3,2,2,2)` multiplicities.
