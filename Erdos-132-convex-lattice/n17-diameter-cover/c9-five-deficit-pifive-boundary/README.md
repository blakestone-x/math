# A five-deficit diameter nine-cycle cannot have largest turn π/5

**Theorem.** In any planar set with at most eight distances, a simple diameter nine-cycle with five distinct turn deficits has largest deficit strictly greater than π/5. No assumption about the number of points or the diameter multiplicity is needed.

Use the [strict-aperture theorem](../c9-five-deficit-below-pifive.md) for largest deficit below π/5. Here suppose the largest deficit M equals π/5. The earlier [offset-maxima theorem](../diameter-odd-trunk-offset-maxima.md) gives M2<M3<1, where M2 and M3 denote the maximal lengths at convex offsets two and three. The five boundary levels are `S_t=4sin²(t/2)` in squared form, one for each of the five distinct deficits. The convex-offset-three squares are
```
F(a,b)=3−2cos a−2cos b+2cos(a+b).
```
By strict monotonicity in each argument, `F(a,b)≥F(M,M)=S_M`, with equality only when both deficits are M. Thus all nonloop adjacencies of deficit types produce squared values strictly above the five boundary squares, of which there can be at most two (the unit uses the eighth possible label). Because M2<M3, at most one of those upper two levels is usable for any offset-two chord.

## No adjacent maximum deficits

If no two consecutive deficits in the star word are both M, the offset-three tradeoff is exactly the same as in the earlier strict-aperture proof. To check the extension to a weak upper angle bound: its F comparisons remain strict because the maximum pair does not occur; the four-edge square G remains strictly increasing in either endpoint when all angles are at most π/5, since its derivative in the first endpoint is `2sin a+2ℓ_c cos(b+a+c/2)>0`. In the final reverse-order case of that proof, `r=2cos((D+E)/2)>2cos(π/5)` is still strict because D<E≤π/5. The angular total yields D+B+A+C≥2E, which still contradicts the proof's strict reverse inequality. All other strict comparisons in the preceding proof use distinct deficits or the offset maxima and do not require a strict aperture.

## The sole maximum loop

Suppose consecutive maximum deficits occur. Make the simple graph on the five deficit types, joining distinct types exactly when they occur consecutively in the cyclic word. Color its edges by the two possible F values above S_M. For a fixed deficit angle, F is injective in the other angle; each color is therefore a matching. The graph is connected (the word visits all types), has maximum degree two, and cannot be a five-cycle because its colors would have to alternate around an odd cycle. It is a four-edge path. Its four edges must each be traversed at least twice by the closed nine-step deficit walk, and each exactly twice since the walk also has a loop. Thus the loop is unique and at the maximum type. Start from one path endpoint, traverse the path to the other endpoint and back to the first, then insert one duplicate occurrence of the maximum type. In fact this generates every possible closed walk of the stated form: on a path a reversal before reaching the other endpoint would necessitate a third traversal of one already used edge. At an internal maximum type, inserting its loop on the outward or return traversal gives reversed cyclic words, so one choice suffices.

Rank the angles 1 through 5, with rank 5 the maximum angle. The four path edges alternate the two strict F levels. The endpoint-rank pairs for edges of a common color must be incomparable in coordinatewise order, after sorting each pair. Any coordinatewise comparison across different colors forces their order of F levels, so opposite forced comparisons are forbidden. Applying these elementary tests to the sixty rank permutations up to path reversal leaves exactly the following necessary possibilities.

| Path ranks | Two offset-two G triples with rank 5 as an endpoint, smaller then larger |
|---|---|
| `14325` | `(2,5,5), (3,2,5)` |
| `15234` | `(1,5,5), (2,5,5)` |
| `15243` | `(1,5,5), (2,5,5)` |
| `23415` | `(1,5,5), (4,1,5)` |
| `32415` | `(1,5,5), (4,1,5)` |

Here a G triple consists of consecutive turn ranks (endpoint, middle, endpoint), with the endpoints sorted, and the indicated pairs can be read off the contour word described above. The four-edge squares are
```
G(a,b,c)=S_a+S_c+2ℓ_aℓ_c cos(b+(a+c)/2).
```
For every row, the second triple has both endpoints at least as large and the middle no larger, with a strict change. Therefore its G is strictly larger. The two squared values both exceed S_M, because one endpoint is rank 5, both other endpoint and cosine term are positive, and the angle in the cosine is at most 2π/5. This requires two different offset-two levels strictly above S_M, contradicting the available single upper level. The tiny companion checker verifies the five-row rank table only; no metric or coordinate search is used.

**Replay.** `node verify.js | diff -u replay.txt -` verifies the rank enumeration.
