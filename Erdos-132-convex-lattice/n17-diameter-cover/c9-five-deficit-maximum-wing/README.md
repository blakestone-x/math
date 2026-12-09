# Five-deficit diameter nine-cycles: the maximum-deficit and wing constraints

**Proposition.** Suppose a simple diameter nine-cycle is contained in an at-most-eight-distance planar set and has five distinct turn deficits. Its maximum deficit occurs at most twice. The exact rank word of its nine deficits belongs to a list of 1,392 necessary rank words up to rotation and reversal, of which only twelve have two occurrences of the maximum. This is a reduction, not an exclusion of the high-aperture five-deficit cases.

Normalize the diameter to one. The [offset-maxima result](../diameter-odd-trunk-offset-maxima.md) gives boundary length maximum M1, convex offset-two length maximum M2, and offset-three maximum M3, with `M1<M2<M3<1`. Boundary lengths are exactly the labels `ℓ_a=2sin(a/2)` for the five distinct deficits a. Thus exactly two nonunit distance labels lie above M1, and only M2 can be achieved by a length above M1 at offset two. The earlier [moderate aperture exclusion](../c9-five-deficit-below-pifive.md) and its [boundary case](../c9-five-deficit-pifive-boundary/README.md) already force a maximum deficit strictly greater than π/5; the rank conditions below do not need this further restriction.

## 1. A global four-edge monotonicity

At consecutive star deficits `a,b,c`, the square of the four-edge chord is
```
G(a,b,c)=ℓ_a²+ℓ_c²+2ℓ_aℓ_c cos(b+(a+c)/2).
```
For all physical angles strictly in `(0,π/3)`, it increases strictly in either endpoint and decreases strictly in its middle. In fact
```
∂G/∂a=2sin a+2ℓ_c cos(b+a+c/2)>2(1−ℓ_c)sin a>0,
```
because `b+c/2<π/2`, `ℓ_c<1`, and cosine is decreasing in the needed range. The middle derivative is negative because its sine argument is between zero and 2π/3. Likewise
```
G(a,b,c)−ℓ_c²
  =ℓ_a(ℓ_a+2ℓ_c cos(b+(a+c)/2))
  >ℓ_a²(1−ℓ_c)>0,
```
using `cos(b+(a+c)/2)>−sin(a/2)`. By symmetry G also strictly exceeds the other endpoint square.

Consequently every G triple with the maximum deficit as an endpoint has exactly the value M2². Normalize a rank word by sorting the five values as ranks 1,…,5. For these triples record the pair (middle rank, other endpoint rank), using rank 5 as the other endpoint if both are maximal. Equality of all their G values requires that two such rank pairs always have the same comparison sign in both coordinates: if middle ranks differ, the other endpoint ranks differ in the same direction; and equal middle ranks require equal other endpoint ranks, and conversely. Otherwise the strict opposite monotonicities make the G values distinct.

## 2. The convex-wing check on maximal F pairs

An offset-three squared length is
```
F(a,b)=3−2cos a−2cos b+2cos(a+b),
```
strictly decreasing in each physical angle. Hence a pair of its sorted deficit ranks cannot give M3 if any other occurring sorted pair is coordinatewise no larger with one strict inequality. Call the remaining pairs minimal.

For a maximal-endpoint G chord beginning at deficit index i (its three internal deficits are at i,i+1,i+2), at least one of the two offset-three convex wings has length strictly larger, by the [offset extension lemma](../diameter-odd-trunk-offset-maxima.md#2-the-chord-extension). It must equal M3, and therefore its F pair must be minimal. The two wing pairs use internal deficit indices `(i+4,i+5)` and `(i+6,i+7)` modulo 9. To see this, the G chord's endpoints have star indices i−1 and i+3. A unit advance in the ordinary convex order corresponds to a two-step backward move in the star indices (since `4·(−2)≡1 mod 9`). Extending the endpoint i+3 backward on the convex order gives i+5; its three-edge star chord to i−1 has internal indices i+6,i+7. Extending i−1 forward gives i+6, with internal indices i+4,i+5 from the other endpoint.

## 3. Exact finite rank ledger

Enumerate words of length nine on ranks 1 to 5, using every rank, and retain the lexicographically smallest representative of each cyclic rotation/reversal orbit. Keep them only if all maximum-endpoint triples obey the increasing-pair rule and if each such triple admits a minimal wing pair. The standalone checker produces these counts:

| Gate | Rank words |
|---|---:|
| Canonical five-rank words | 46,400 |
| All maximal-endpoint G comparisons compatible | 7,769 |
| Also all convex wing choices compatible | 1,392 |

The last families by sorted angle multiplicities `(2,2,2,2,1),(3,2,2,1,1),(3,3,1,1,1),(4,2,1,1,1),(5,1,1,1,1)` have respectively 112, 699, 199, 342, and 40 survivors. The maximum rank occurs **once** in 1,380 and **twice** in only twelve. Their exact words are in the receipt. The checker performs no coordinate search and makes no assertion that the surviving words are realized geometrically.

**Replay:** run `node verify.js | diff -u replay.txt -`.
