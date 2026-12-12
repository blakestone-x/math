# Rank 36, ordinary order 28: the 14-vertex exterior port certificate

**Scope.** In a rank-36 short seed on 28 ordinary vertices, assume ordinary girth at least six and decorated girth at least seven. Let the alternating reached graph H be connected on 14 ordinary vertices, with 17 marked edges and no additional ordinary chord (s=3,k=0). Then the decorated graph has a 17-edge acyclic matching. This tests a small exterior graph only, not a cubic seed or any marking.

## Exterior geometry and count bounds

Root a marked spanning tree of H at one ordinary vertex of A=V(H). The 13 nonroots match to the units on their parent links. The outside F=K−A has 14 ordinary vertices and 17 ordinary edges, with eight cut incidences to A. Let P be the b distinct owners of these incidences and N=V(F)−P. Every vertex of N is cubic in F and a port's F-degree is 3 minus its cut multiplicity. Thus
$$
e(F[N])=25-3b+e(F[P]).
$$
We have b≥5. Indeed b≤2 cannot carry eight incidences; b=3 or 4 would give N of order 11 or 10 with surplus at least five or three, respectively, impossible in girth six. In those small orders there is only one positive-surplus component (each requires eight vertices); pruning leaves gives a minimum-degree-two core of order h≤|N| and surplus at least e(N)−|N|. At h=8,9, surplus two is already impossible by the depth-two edge count. At h=10 surplus three gives at most four degree-two vertices, hence h≥10+24/26>10. At h=11 surplus five gives at most one degree-two vertex, hence h≥10+108/32>11. See the edge-centered count and monotonicity derivation in the companion analytic notes and the [pinned shore estimates](https://github.com/blakestone-x/math/blob/25632cad9f650d40e07bdbeb8de1480fd63780f8/Line-graph-signature/rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible).

For b=5,6,7,8 the N orders are 9,8,7,6 and maximum edges respectively 10,9,7,6. The first two follow because surplus two needs at least ten vertices, while the latter follow since positive surplus needs at least eight. These edge bounds allow disconnected graphs, since two positive-surplus components cannot fit and tree components cannot raise total surplus. Thus e(F[P]) is at most 0,2,3,5 respectively. P has maximum degree two and no cycle since its edge count is below six, so it consists of paths, including isolates.

## Completeness of the checker

The standalone checker is `check.py`. It enumerates the canonical ordinary graphs of orders 0 through 9, max degree three, girth at least six, by adding one vertex at a time. For each old graph take all size-zero-through-three neighbor sets of current degree at most two with mutual old distances at least four. This generates every new graph because deleting a vertex leaves a previously generated graph, and the short-cycle test never rejects a target graph of girth six. Equivariant color refinement first partitions vertices before explicit permutation of every color class to the minimum adjacency code. Only a whole class of pairwise exact twins is fixed, which is sound because every permutation of those twins is an automorphism. The key is the exact adjacency bit string, not a numerical graph invariant.

It chooses N and P from that catalogue with the specified edge relation and the P degree/path constraints. All possible final F-degree assignments to the canonically named P vertices are tried: b=5 has three double ports or one double and one triple; b=6 has two double ports or one triple; b=7 one double; b=8 only unique ports. These cases exhaust the excess eight minus b over one cut incidence per owner. It then chooses the remaining P-to-N neighbors from all N vertices with free stubs, trying every subset of the required size. Vertices isolated within P with equal final degree are interchangeable, so their assigned neighbor lists are placed in sorted order; equal two-neighbor lists are forbidden by girth six. Other tagged P vertices are not quotiented. Before adding one or two links it rejects an old path of length ≤4 from the P vertex to any new neighbor, or an old path length ≤3 between the two new N neighbors. Those are precisely the possible new cycles of length ≤5 using one or both newly added spokes (any path through the P vertex already hits the one-link rejection). No genuine graph is lost. Independent literal removal of each full exterior edge checks its endpoints cannot be connected by a path of length at most four.

For each resulting representative the checker finds a unique exposed cut owner p for a crossing match together with three disjoint outside ordinary matching edges that avoid p. It verifies each component induced by the six ordinary matching endpoints plus p has at most one incident cut link in total, and its only possible cycles have length exactly six. The independent witness audit recomputes endpoint uniqueness, induced edges, component attachment sums by disjoint-set union, and cycles by the least-edge search, rather than relying on the search's component traversal or cycle detection. Every representative has that cross-plus-three certificate; the fallback mode of four ordinary matches with a blocked incidence was not used.

## Why the certificate lifts for every marking

Use the A-root at the owner a of the unique p-cut link. If pa is unmarked, match p to a; otherwise match p to its cut unit with a unselected. In the first case restoring a fills the root of the selected marked tree; in the second the cut unit is a leaf at p and does not attach to A. This is one additional matching edge. Retain every unmarked exterior chosen edge and take either half of each marked exterior chosen edge. This only drops ordinary endpoints and selected adjacencies, apart from appending their matched units. Any possible ordinary cycle on the selected exterior endpoints in the certificate is a six-cycle. It must have a marked edge by decorated girth. If that edge was not matched its unit is omitted, and if it was matched then one of its ordinary endpoints is omitted. Thus every such cycle breaks; a new decorated cycle would project to an existing ordinary cycle, so cannot appear. Each resulting exterior component is incident to the rooted A forest at most once, by the cut-slot check. This combines the 13 rooted matches, one crossing, and three exterior matches into 17 acyclic edges. No specific arrangement of the cut endpoints or exterior marks is assumed in the check.

## Frozen replay

The frozen artifacts are `check.py` and `raw.txt` in the same directory. Replay:

```sh
(ulimit -v 155000; ulimit -t 35; timeout 45 python3 check.py 5 6 7 8) > observed.txt
cmp raw.txt observed.txt
sha256sum check.py raw.txt
```

The program enforces a per-stratum hard cap of 250,000 complete exterior candidates and 12,000,000 DFS visits. Actual totals are:

| b | Rooted exterior representatives, all with cross+3 | DFS visits | Witness stream SHA-256 |
|---:|---:|---:|---|
| 5 | 60 | 700 | efc1c3c0c535d0efae2f23fd077769f591c2f4fec1cc85865376cec4f86c721c |
| 6 | 1,967 | 20,983 | 3851aaeee9e6a34c3a6b3cc31b88a77fe79310a78d886cce6a29cbab07a6092e |
| 7 | 7,584 | 65,954 | 5742798780cd385c0203550f353ddb511b0818c447e8c0592dec76d906bab008 |
| 8 | 9,816 | 58,392 | 872d5b49823110449ede1de0084e993c67b454fda8155d89e7d6f6bf9eae92ab |

There are 19,427 checked rooted exterior representatives (duplication allowed) and 146,029 visits, with no unresolved case. Source SHA-256: `e22b25012af3d75de7d6327c66302bbe3caefff676b6afba0018822b38017d63`. Raw stdout SHA-256: `64b4dba592ca2db10f9072179dfc6658ec678cddccf0c04ab1283be6376c3822`.