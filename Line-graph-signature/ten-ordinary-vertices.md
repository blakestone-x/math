# Ten ordinary vertices in bridgeless cubic expansions

The [double-pair obstruction](double-pair-obstruction.md) applies to a bridgeless cubic expansion \(C\) of the branch kernel of a finite, connected, simple root graph \(G\). An ordinary vertex of \(C\) is one outside all double pairs. The [eight-ordinary-vertex certificate](eight-ordinary-vertices.md) covered the counts \(0,2,4,6,8\). This note extends that scope to **at most ten ordinary vertices**:
\[
 s(L(G))\le7\quad(c(G)=14),\qquad
 s(L(G))\le8\quad(c(G)=15).
\]
The scope includes arbitrary subdivisions and attached trees. It does not give unrestricted bounds at either rank.

## Rank 14: exhaustive exact witness check

With ten ordinary vertices, compress all double pairs to degree-two units and suppress their chains. The resulting seed is a loopless connected bridgeless cubic multigraph on ten vertices. The exhaustive degree-array and bridge tests in [the verifier](verify_ten_ordinary.cpp) give 66 seed types, of which 18 are simple. The checker additionally prunes a raw degree-array construction prefix as follows: if two unprocessed columns have identical entries in every earlier row, then their entries in the current row are nondecreasing. If not, swapping these two as-yet-unprocessed vertex names strictly decreases the upper-triangular encoding, without changing earlier rows. Thus no lexicographically minimum representative of any seed is lost.

For a seed with \(O=10\) ordinary vertices and rank 14 in the restored kernel, there are \(D=14-1-O/2=8\) double units. Distribute these units on the fifteen seed edges, requiring at most one zero-length chain per parallel bundle. Lengths are sorted within each bundle, and seed automorphisms identify equivalent length vectors. Reversing a chain simply reverses the permutation of its unit positions in an equation mask, so it does not affect the family of masks verified. The exact matching search is that in the eight-ordinary-vertex note: keep each surviving internal single link, then select compatible ordinary incidences, checking the forest condition on the induced simple skeleton. For each equation mask \(E\) of size at most five, a successful certificate has loss \(|E|+h\ge6\).

| Rank | Ordinary vertices | Seeds | Chain-length orbits | Masks per orbit | Total tested masks | Unresolved |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 14 | 10 | 66 | 2,108,805 | 219 | 461,828,295 | 0 |

Run `g++ -O3 -std=c++17 verify_ten_ordinary.cpp -o verify_ten_ordinary`, then `./verify_ten_ordinary 10 14`. To split the deterministic seed order over six workers:
```sh
for i in 0 11 22 33 44 55; do
  printf '%s %s\n' "$i" "$((i+10))"
done | xargs -n 2 -P 6 ./verify_ten_ordinary 10 14
```
The `done` rows separately list orbit counts, unresolved counts, and exact mask counts. See the [recorded per-seed output](ten-ordinary-replay.txt); both the rank-14 scan and the rank-13 support scans were independently replayed. There are \(\sum_{j=0}^5\binom 8j=219\) masks per orbit.

## Rank 15: insertion is monotone and every kernel reduces

For a bridgeless cubic kernel write \(B(C)=\min_E\{|E|+h(C-E)\}\). Here \(E\) ranges over subsets of double pairs, \(C-E\) deletes both endpoints of each of them, and \(h\) is the maximum size of a matching of originally single edges whose endpoints induce a forest in the simple skeleton. The established loss criterion is \(B(C)\ge 6\).

Insert a double unit into an originally single edge \(uv\): replace it by \(u-x\), two copies of \(x-y\), and \(y-v\). This does not decrease \(B\). To see this fix a mask \(E\) of the enlarged kernel. If the new pair is outside \(E\), start with an old matching for the same mask. If \(uv\) was matched, replace it by \(ux,yv\); its selected-endpoint forest has just had that edge subdivided. If \(uv\) was not matched, retain the old matching, noting that its induced skeleton loses at most the edge \(uv\). If the new pair is inside \(E\), take the old matching for the other marked pairs and drop \(uv\) if matched. Removing that edge costs at most one match, offset by the newly marked pair. These cases give \(B(\mathrm{new})\ge B(\mathrm{old})\).

At rank 15 and \(O=10\) there are nine double units to distribute. If a chain has length at least two, shorten it by one (it remains positive). Otherwise all positive chain lengths are one. If none of them can be decreased to zero, every positive chain must belong to a parallel bundle already having a zero-length member: a single edge, or a bundle with no zero, could tolerate a new zero. A connected cubic seed of order greater than two has no triple edge, so each such bundle has only one positive chain. Its doubled bundles are vertex-disjoint and there are at most \(O/2=5\) of them. Nine positive chains cannot satisfy that restriction. Thus a shortening is legal in every kernel, and keeps the same seed, ten ordinary vertices, and bridgelessness. It produces a rank-14 kernel of the verified class. Inverting it is the insertion just proved to preserve \(B\ge6\). Thus rank 15 follows **analytically from the rank-14 scan**, not from a claimed direct rank-15 replay.

## Separate support data at rank 13

Although the conjectured rank-13 upper bound only requires loss five, the same code establishes the stronger robust loss-six certificate for bridgeless kernels with \(O=2,4,6,8\) in the following runs. This is not used for the rank-14/15 results above.

| \(O\) | Chain-length orbits | Tested masks | Unresolved |
| ---: | ---: | ---: | ---: |
| 2 | 15 | 15,360 | 0 |
| 4 | 401 | 255,838 | 0 |
| 6 | 7,327 | 2,798,914 | 0 |
| 8 | 89,142 | 19,522,098 | 0 |

Replay with the corresponding order and rank argument `13`. For \(O=0\) the analytic doubled-cycle case of the earlier note gives the same loss six, since it has twelve units. This support result is a constraint on the designated bridgeless classes and does not replace the already known unrestricted rank-13 maximum.
