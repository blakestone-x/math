# A rank-preserving four-port transfer for one- and two-spoke squares

**Portable theorem.** Let an induced square in a simple connected bridgeless cubic short seed have four distinct exterior neighbors and a connected exterior. Suppose none of its four inside links is subdivided, and either exactly one spoke is subdivided once, or exactly two adjacent spokes are subdivided once. The square plus its modeled spoke units can be replaced by a two-center four-port tree with one additional unit, so that restoring the square lifts every acyclic matching without losing an edge. In particular, for rank-20 ordinary order 16 the replacement is a simple connected bridgeless ordinary-order-14 short seed with twelve distinct once-subdivided links; the [exact O14 theorem](https://github.com/blakestone-x/math/blob/3c16c53fc308e0b7664c9dbd0909ee57b0e9c115/Line-graph-signature/rank20-reduction/README.md#exact-closure-of-orders-12-and-14) gives nine acyclic matching edges and this transfer preserves all nine. Other marks of the outside graph are untouched.

The analogous **bare unmarked square** is not dominated by any tree in this same two-center, one-unit replacement class. That is a negative result for the specified universal profile comparison, **not** a matching counterexample or a negative result for different modules. No expanded-seed witness search was done.

## Boundary comparison and exact replacements

Label ports (0,1,2,3) cyclically, with the incident cycle vertices (4,5,6,7) respectively. As in the [earlier four-port certificate](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/verify_rank18_square_ports.js), bits 0–3 are the internal square edges and bits 4–7 are the spokes. The earlier chart removes 247 of 256 local patterns by a rank-drop-two plus one-edge-gain transfer. Its nine failures split into the following three orbits under rotation/reflection of the square:

| Representative mask | Orbit | Modeled spoke marks (s) | Replacement units (q=s+1) | Simple one-per-link trial placements | Passing |
|---:|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 1 | 15 | 0 |
| 16 | 16,32,64,128 | 1 | 2 | 30 | 1 |
| 48 | 48,96,144,192 | 2 adjacent | 3 | 30 | 2 |

For each orbit representative, enumerate the three unordered bipartitions of four ports into two pairs, representing each by the pair containing port zero. Introduce a center for each pair, join the two centers, and join each to its two ports. This gives exactly five possible tree links for the additional (q) subdivisions. Try every distinct weight-(q) choice: (3\binom 51), (3\binom 52), and (3\binom 53), respectively. The optional repeated-link fallback is used only when no distinct placement passes; the only such case is (q=1) and has zero repeated placements. Thus all needed exact comparisons finish at 75 trials, below the 165 cap, and no repeated units are needed in any positive certificate.

All three positive placements use the opposite-port grouping ({0,2}\mid\{1,3}). In link order ((uv,u0,u2,v1,v3)) with (u) on the zero side, the valid (0/1) vectors are:
- **mask 16** (only spoke 0): ((1,0,1,0,0)).
- **mask 48** (spokes 0 and 1): ((1,1,0,0,1)) or ((1,0,1,1,0)).

Here ((1,0,1,0,0)) means subdivide the central center–center link and the spoke to port 2. When the input pattern is rotated or reflected, carry all the port labels of its certificate through that same group action.

**Rank and graph hypotheses.** The existing square module has four ordinary vertices and (s) modeled subdividing units. The replacement has two ordinary vertices and (q=s+1) units, so the modified graph loses one vertex; the usual cycle rank drops by one because both modules are attached to the same connected exterior along the same four ports, and the local square cycle is replaced by a tree. Hence the fictitious rank (|V|-c+2) stays unchanged. The ordinary vertex count drops by two while total degree-two units increase by one. The four outside ordinary endpoints are distinct and the two new centers are fresh, so no loop or parallel seed edge can occur. All validated replacements have at most one unit on each link and the other outside marks remain once-subdivided. The exterior remains unchanged. Each tree edge has ports on both sides of that edge and so a bypass through the connected exterior. An exterior edge's old bypass, if it passed through the square, can now pass through the same boundary ports via the connected replacement tree. Thus connectedness and bridgelessness survive. In the rank-20 cyclically-four triangle-free setting these clean square hypotheses are automatic: a chord makes a triangle, a repeated outside neighbor gives a five-vertex 3-cut shore, and four spokes cannot reach two exterior components requiring at least three links each.

## Exact and independent profile checks

For each local vertex graph (original square or candidate tree), enumerate the maximum count (k) of locally matched edges for each state ((X,Y,C)). Here (X) is the set of ports occupied by the fixed exterior matching; (Y) is the disjoint set of locally matched ports; and (C) records pairs of selected ports joined in the local forest. Selected vertices of the local forest are all local matching endpoints together with (X). Ports not selected by either matching are absent. Require that for each replacement state with count (k), the original square has some state ((X,Y',C')) with (Y'\subseteq Y), (C'\subseteq C), and local matching size at least (k). No strict gain is required, since the lower ordinary order already provides the same target nine at this rank. Keeping the exterior matching fixed, the matched port subset frees some outside-selected vertices but cannot destroy an exterior matching edge. The incidence graph of selected local and exterior forest components is a forest prior to restoration. Removing selected shared vertices and refining both component partitions only deletes incidence edges or splits their endpoints, so the glued original endpoint graph is still a forest.

Two differently implemented profile routines agree on **every** target and replacement. The first enumerates matchings by choosing an edge or leaving a vertex unpaired, flood-fills all components of the selected induced graph, and tests the induced forest edge count. The second enumerates all endpoint subsets, tests a local perfect matching exactly by subset recursion, and uses literal-edge union-find to detect cycles and inspect port component roots. The dominance check is also cross-verified using both bit containment and explicit set inclusion. The run pins original profile sizes 140,173,206 and hashes full row tuples for all three originals. Every rejected candidate records an actual replacement state ((X,Y,C,k)) and the best possible dominating original cardinality. In particular the bare square has an obstructing profile for each of all 15 possible placements of its single unit, not just a failed greedy attempt. That establishes only the stated module obstruction.

## Reproduction and pins

Replay from this directory:

```bash
(ulimit -Sv 184320 -t 40; timeout -k 1 50 python3 verify_square_same_rank.py) > fresh.txt
cmp fresh.txt local-final.txt
sha256sum verify_square_same_rank.py local-final.txt
```

Keep assertions enabled. The exact local test took under one second and can be published as two compact files, with no graph archive.
- Source `verify_square_same_rank.py`: `1e0bee81d3b935604e6f4042a4c1c2a3b405ea495232072f4855fcc6aeaf829b`.
- Exact transcript `local-final.txt`: `185116e9b0f9b12e2f69383979113f5b7d5e9b454c54a3a7789b822eabda4e11`.

This is a genuine new portable same-rank transfer distinct from the 247 prior rank-drop-two cases. It potentially removes every otherwise-admitted decoration touching a square with at least one marked spoke (by these two patterns or the earlier 247); a decoration with every square bare is not settled by this package.
