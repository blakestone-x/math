# Rank 32: exact order-18 high-girth class

**Theorem.** Let K be a connected bridgeless simple cubic seed on 18 ordinary vertices with girth at least six. Subdivide once any 22 distinct links. The resulting unit graph has a 15-edge acyclic matching. All five seed isotypes and all 403,650 weight-22 masks are covered by literal exact checks and an independent selected-endpoint audit. This is not a theorem for girth five, other ordinary orders or unrestricted rank 32.

## Seed scope

The authenticated rank-22 high-girth census already gives exactly five cyclically-four ordinary types at girth at least six, IDs 450–454. Its exhaustive BFS enumeration at girth at least five gives 455 connected simple cubic types, with 454 retained by its cyclically-four filter and five of higher girth. Breadth-first edge growth enumerates all permitted links in the established first two tree levels and then introduces the next unused label; the generator compares exact adjacency codes over all breadth-first relabelings to deduplicate. The digests of that earlier source and full census are below. The exact input parser verifies all five catalogue row bytes, then passes only the authorized seed row to each worker. Each row's own literal shortest paths with one link removed prove exact girth six and verify connectedness, bridgelessness and cubic degrees.

No bridgeless girth-at-least-six order-18 seed is lost at the cyclically-four filter. A short shore has distinct terminals for a two-edge cut, since a repeated terminal forces a bridge, and also for a nontrivial three-edge cut after two-cuts are excluded: moving a terminal with two crossing edges would give a two-cut. For a k-port ordinary shore with h vertices and exactly k degree-two terminals (other degrees three), all depth-two nonbacktracking vertices around a root edge are distinct by ordinary girth six. Summing this over its m=(3h−k)/2 edges gives
```
h >= 2 + [sum_v d(v)(d(v)-1)+2 sum_uv(d(u)-1)(d(v)-1)]/m
  >= 10 + (12h−24k)/(3h−k).
```
The first sum equals 6h−4k; the second before its factor two is 4m−4k+e22, where e22 counts edges with two degree-two endpoints. The bound rules out the even h=4,6,8 with k=2 and the nontrivial odd h=3,5,7,9 with k=3. Thus the connected bridgeless high-girth seed scope coincides with the five archived types.

## Exact endpoint proof

Each of 27 seed links may be once-subdivided, giving all binom(27,22)=80,730 masks per seed. The decorated graph has 40 vertices, 49 links, and fictitious unit rank 1+18/2+22=32. For each mask, the verifier builds a matching of 15 links whose full set of 30 endpoints induces a forest. It stores only the exact 64-bit endpoint set in fixed ascending mask order. The complete domain is exhausted directly, without filtering, matching cubes or optimistic bounds.

A second executable rebuilds every decorated adjacency from the authenticated ordinary links and exact weight-mask order. It reconstructs the induced graph on the chosen endpoints, checks edge count after literal connected-component exploration, and verifies a perfect matching of this induced forest by leaf pairing: a leaf's incident edge is its only local matching option, so it can remove both endpoints and iterate. Both algorithms require the complete raw endpoint record count with no extra records. Thus even a successful fallback is independently checked in exactly the same way as a greedy candidate.

| Seed | Fixed weight masks | Exact fallback witnesses | Exact nodes |
|---:|---:|---:|---:|
| 450 (old pilot; read-only) | 80,730 | 1 | 20 |
| 451 | 80,730 | 0 | 0 |
| 452 | 80,730 | 0 | 0 |
| 453 | 80,730 | 1 | 1,058 |
| 454 | 80,730 | 0 | 0 |
| Total | 403,650 | 2 | 1,078 |

All 403,650 cases passed independent literal verification. The new work only owns IDs451–454, 322,920 masks. It authenticates the earlier receipt for 450 without rerunning that seed. At most two workers run (one proof or audit process at a time for each assigned seed), with 180 MiB address-space, 40 CPU seconds, 50 wall seconds and 4 MiB output limits. The proof process additionally stops after its internal 37-second deadline or 2 million exact nodes. No scope was added after a failure, and a resource or witness failure would report incomplete work rather than a counterexample.

## Replay and artifact pins

```sh
python3 -B pilot/run_rank32_o18_high_pilot.py high-seeds.txt fresh-pilot
cmp fresh-pilot/aggregate.txt pilot-aggregate.txt
python3 -B run_rank32_o18_high_other.py high-seeds.txt fresh-pilot/aggregate.txt fresh-other
cmp fresh-other/aggregate.txt continuation-aggregate.txt
```

The final aggregate records each new independent literal audit and the SHA-256 of each exact endpoint and receipt file. A read-only rehash matched all four recorded endpoint archives and receipts. The raw endpoint file of each seed is about 631 KiB and can be regenerated.

| Artifact | SHA-256 |
|---|---|
| prior complete census source | `5cf0efdc5850db41dbb0b64eee24f5b4f90625e2d09bd693d70bd5d73b1091dd` |
| prior complete census output | `8381ee338ef67ee6fdce549b5ebdf13e93fd013c53711a44ecefe34a92230a22` |
| authenticated high-girth row file | `3992909842a771309c3c43a35357a6f05eeb684cc4f8cedfa199ede688826ea0` |
| original ID450 aggregate | `b4edf03fccec7552c2fedbe0373dfcc47debc2ce650c2a847634c5339ba8b58c` |
| continuation checker | `52735ac1e83a73f29dce6441672d579bcc25d9a599a290f4f8ebd07bde7db291` |
| continuation literal auditor | `e4573d9fcdd78304921654b97e0fcf49961de99ba45cb33b678f90c00da46c88` |
| continuation wrapper | `67358b3dce68edb07dbb9e6ba599c6e405bb3d77d3e93c46ef21982c18c4dc49` |
| exact continuation aggregate | `4373d09923e544f95b0abf2f64aadd389227878b3b997e22ba5fc953929dc0a1` |

Root independently replayed both the first-seed package and the entire four-seed continuation; both final aggregate files were byte-identical. The matching endpoint files are intentionally regenerated rather than duplicated in the repository.
