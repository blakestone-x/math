# Portable heavy eight-vertex two-edge-cut shores

**Local theorem.** In a finite connected bridgeless simple cubic seed, let a shore of a two-edge cut contain eight ordinary vertices. Suppose that either eight or nine of its eleven internal links are subdivided once. Let the two exterior ports be the first actual vertices outside the shore (potentially subdivision units on the cut links). Replacing the shore by a path with respectively ten or eleven interior degree-two vertices decreases fictitious unit rank by two. Every acyclic matching of that replacement lifts back to an acyclic matching with at least one extra edge. This does not require any girth or mark assumptions in the opposite shore. All 14,960 new profiles were checked; no new full seed or 12-side search ran.

## Proof and certificate

Deleting the cut leaves two connected shores since the seed is bridgeless. The two cut ends on either side are distinct: if both cut links met one vertex, its sole remaining incident link would bridge off the rest of its shore. Add a completion link between the two inside cut ends of the eight-vertex shore. This gives a connected cubic multigraph; a former internal bridge of the shore necessarily separated the inside cut ends, so the added link creates a cycle through it. Other old edges were already nonbridges, and the completion link itself belongs to a cycle. The only possible parallel pair contains the completion link, and deleting the specified occurrence gives the original simple shore.

The pinned [cubic completion catalogue](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md#replay) yields 16 connected bridgeless order-eight completion isotypes and 68 ordered rooted link deletions leaving a simple shore. Use catalogue-only mode (from the indicated source, `./verify_rank16_short_chains 8 16 -2 > seed8.txt`). For each retained root, choose every eight-subset and nine-subset of the eleven remaining links, giving 165 and 55 cases per root. Both orientations of any real module are covered under port relabeling: all exterior-occupancy states are explicitly checked. Cut links or their units are outside the internal mark count.

For s in {8,9}, the interior has 8+s vertices, 11+s links, and usual cycle rank four. Keep the two exterior port vertices and splice in a path with q=s+2 interior vertices. Both exterior ports are distinct and the exterior is connected, so the path is simple, and every path edge is on a cycle with an exterior route between the ports. Every old cycle through an exterior edge can use the new path instead if it crossed the cut; hence all exterior edges are still nonbridges. The order drops by six, ordinary cycle rank by four, and fictitious unit rank r=|V|-c+2 by two. No degree at an exterior vertex changes.

For each fixed external matching mask X, a profile cell records the greatest local matching size for the pair (Y,C): the subset Y of ports matched locally, disjoint from X, and the flag C that the selected ports are joined in the local induced selected forest. Selected vertices are the local matching endpoints together with X. The new checker verifies an original-module cell at least one edge larger for every feasible replacement-path cell, keeping X fixed, replacing Y by a subset and C by a flag no larger. This suffices for an actual acyclic matching: retain the exterior matching, which cannot conflict at either port, and retain at most its prior selected exterior vertices. A cycle crossing between local and exterior forests would have to connect the same two ports in both pieces. Neither piece creates a new port connection, so it cannot happen.

The exact primary evaluator enumerates all local matchings by first free vertex and checks their induced endpoint forest by connected-component edge counts. A full independent checker uses the opposite free vertex order and literal DSU including X. A third classifier enumerates all endpoint sets via exact perfect-matching recurrence and then literal DSU for fixed first, middle and last masks of each weight/root; both replacement paths are also evaluated by all three. The gain check is implemented both by bit containment and explicit port tests. All 32 cells agree in each full profile audit. The two-port proof and exact local checks allow arbitrary exterior graph and do not rely on graph-specific witness counts.

## Exact results and scope

- s=8, q=10: 11,220 profiles, all pass, minimum gain one.
- s=9, q=11: 3,740 profiles, all pass, minimum gain one.
- 68 roots, 14,960 full DSU comparisons plus 408 fixed independent endpoint checks, 17 blocks of exactly four roots and 880 masks each. Aggregate fold `e8c278d2e9cd6359`; approximately 53 seconds after compilation in the author run.

Together with the [earlier order-eight cap-seven local theorem](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-port-refinement.md#two-edge-cuts) (123,488 modes, all rank-drop-two), this gives all eight-vertex shores with at most nine marks the same one-edge lift. At rank 20 use the [constructive rank-18 unit theorem](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-exact-max.md) to get eight matching edges on the replacement, and lift to nine. Accordingly this holds for the 8+12 split at O20 (nine total marks) and the 8+14 split at O22 (eight total marks). It does not close all seed cuts at either order, and does not assert rank 20 globally.

For comparison, the O20 8+12 conclusion also follows *without* this new heavy-shore computation: if the smaller shore has at least eight marks, the larger shore has at most one. The published [twelve-side cap-two result](https://github.com/blakestone-x/math/blob/3384d2bb8d9709de12e59bcf42f1485c1cc1975a/Line-graph-signature/rank-eighteen-ordinary-twenty-two-two-edge-cuts.md) checks all 1,668 rooted choices and all 256,872 at-most-two-mark profiles; each transfers with rank drop two and gain one. It uses the few marked links actually in the local module, not the total budget written on the exterior. It is directly usable with rank 18 as the lower witness here. The portable new result removes dependence on the opposite 12-side and applies to 8+14.

## Exact replay

From the source directory, with assertions enabled and fresh output path:

```sh
python3 -B run_heavy8.py verify_heavy8.cpp seed8.txt fresh-results
cmp fresh-results/aggregate.txt aggregate.txt
```

The runner pins its verifier and the exact catalogue bytes; it constructs a deterministic exact 68-root archive and a 17-block plan before any profiles, bounds each worker to 180 MiB virtual, 40 CPU seconds and 50 wall seconds, and saves each successful literal receipt atomically before checking its counts and hashes. Unresolved resource or verification failure stops the run and preserves the failed receipt. A local negative domination (none occurred) is reported with its literal profile and is not interpreted as a whole-seed counterexample.

| Artifact | SHA-256 |
|---|---|
| catalogue seed8.txt | `8880883a0925e30c6c738d035591c6e69434a2da51b3b295dcc53246fc0b3a15` |
| verify_heavy8.cpp | `ff90d25886ef1196a9c6f6e0b6fc4e5f1d90f06ddad5d0fab38744c8964bf8ac` |
| run_heavy8.py | `c97ca3d64161f9eb828160bd1a91ec0e90cd28604df1a774022e6e6ed8208bf9` |
| frozen-results/roots.txt | `7e23de7b41a05c9465b3630aa42c73ae596155813df4ddf9f3bfa618bcdb0652` |
| frozen-results/plan.txt | `9d9b10439cd58a1ea65b0e329499f85116f62e69c7051dabc37a098e8ef3ca70` |
| aggregate.txt | `e5e3ff6db7a3857605362a9f1b837010a5f4bc29858e6221302c1bdcf1710886` |
