# Rank 22: the cyclically four-edge-connected exact-girth-five frontier through order 22

**Result.** Let $K$ be a connected simple cyclically four-edge-connected cubic graph of exact girth five on $O\in\{16,18,20,22\}$ vertices. Subdivide $21-O/2$ distinct links once. The prior local profiles give a ten-edge acyclic matching unless the seed is one of one order-20 isotype or four order-22 isotypes. In particular the order-16 and order-18 cases are closed. This proof classifies the larger finite frontier but does not itself certify all its rank-22 markings.

The rank convention is $r(U)=|V(U)|-\beta(U)+2$, where $\beta$ is usual cycle rank. The input has fictitious rank 22. The [completed rank-20 construction](https://github.com/blakestone-x/math/blob/1417210de10b8f9a16f3f58aa767506ac1e1cd66/Line-graph-signature/rank-twenty-exact-max.md) and its [constructive unit reduction](https://github.com/blakestone-x/math/blob/1417210de10b8f9a16f3f58aa767506ac1e1cd66/Line-graph-signature/rank20-reduction/README.md) supply nine acyclic matching edges for any connected simple bridgeless degree-two/degree-three unit graph of fictitious rank 20. This is the constructive matching statement obtained by closing the listed seed cases in that reduction, not a converse deduced from the signature maximum.

## Reuse of exact rank-drop-two local comparisons

In a cubic graph, a forest shore of $a$ vertices with $b$ components has $a+2b$ outgoing edges. Consequently cyclically four-edge-connected in this setting implies 3-edge-connected with no nontrivial 3-edge cut. Each pentagon is induced and has distinct ordinary spoke neighbors by girth five. Its exterior has minimum degree at least two and is connected: each component contains a cycle, so would require at least four spokes, of which there are only five. Thus the [single-pentagon transfer](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md) applies without any ordinary-order assumption. Unless it gives the result, a marking cannot include two sides of any pentagon or a side $v_iv_{i+1}$ together with the spoke at $v_i,v_{i+1}$, or $v_{i+3}$ (indices modulo five).

Apply the published local exchanges in order: [repeated-neighbor hexagon, or $\Theta(2,3,3)$](https://github.com/blakestone-x/math/blob/7a4dbe5e68e01bbe436ff20584555e108d45dd1b/Line-graph-signature/rank18-o22-duplicate-hexagons/README.md); [intersecting pentagons, or $\Theta(1,4,4)$ after the first exclusion](https://github.com/blakestone-x/math/blob/cd45c0d8c0d387792ba007918a0c01a3d4031bbc/Line-graph-signature/rank18-o22-theta-pentagon-pair/README.md); [$\Theta(2,3,4)$](https://github.com/blakestone-x/math/blob/9872e996e597b6667fdc94a15f8a99de6da905c1/Line-graph-signature/rank18-o22-theta234-transfer/README.md); and [$\Theta(1,4,5)$](https://github.com/blakestone-x/math/blob/de2d14c79e7691633445f5997b7dba217f0ba84a/Line-graph-signature/rank18-o22-theta145-transfer/README.md).

The four geometric arguments require no order-22 property. They exclude extra chords and repeated boundary neighbors using the girth, earlier motifs in the order above, or a nontrivial edge cut of size at most three. In particular the nine-vertex absorbed sides used in the first exchange have complements of at least seven vertices for every order here. After absorption, the resulting modules have four to seven distinct terminals; every ordinary exterior component contains a cycle because each exterior vertex has at most one incident spoke. Thus two exterior components would require at least eight spokes, so each local exterior is connected. This applies to the constituent clean hexagons as well. For the disconnected replacements, an ordinary exterior bridge has two shores each with a cycle: neither part is a singleton and each has at most one degree-one vertex in the pre-subdivision exterior after removing that bridge. Therefore each shore needs at least three spokes, giving the certified $3|3$ or $3|4$ split. Moving marked spoke units to the exterior only adds pendant bridges splitting $1|p-1$ for $p$ ports. None of these splits can align with the certified replacement component groups $2|4$ or $2|5$, respectively. Direct edges between two old exterior ports do not duplicate a seed edge for exactly the local reasons in the published proofs: an existing edge would give a forbidden square or a second intersecting pentagon. If a port is a moved unit, its only exterior neighbor is its own ordinary endpoint, distinct from every other port's ordinary endpoint. Connected replacements use fresh interiors and the connected exterior. Hence all published simple, connected, bridgeless unit replacements remain valid here.

There is no additional mark-count hypothesis. For the repeated-neighbor hexagon modules one models all local marks, including the spokes; for the other three modules the marking on every interior link is retained and marked boundary spokes are moved outside as in the published profile setup. The local pentagon-pair exclusions are hereditary. An untruncated independent enumeration in `gate_audit.py` gives the feasible polynomials below, and therefore no local mask of weight six or higher was missed by the old profile runs. The coefficients are ordered from weight zero.

| Module / number of ports | Feasible masks by weight (no later nonzero coefficient) |
|---|---|
| $\Theta(2,3,3)$ / 5 | 1, 13, 39, 42, 21, 5 |
| $\Theta(2,3,3)$ / 4 | 1, 14, 34, 24, 9, 2 |
| $\Theta(1,4,4)$ / 6 | 1, 9, 10 |
| $\Theta(1,4,4)$ / 5 | 1, 11, 23, 12, 2 |
| $\Theta(2,3,4)$ / 6 | 1, 9, 20, 18, 7, 1 |
| $\Theta(1,4,5)$ / 7 | 1, 10, 29, 37, 22, 5 |

All those rows were settled by the existing tables. In the relevant rows delegated to a hexagon transfer, use the hexagon's **exact** interior marking and the certified subset of its marked spokes, with only omitted spoke units moved outside. These are the earlier [171 clean-hexagon patterns](https://github.com/blakestone-x/math/blob/8291a3e922185af782d1886590d5c1e2bcae8bde/Line-graph-signature/rank18-o22-six-port-hexagons/README.md) and the [four-through-six interior marks rule](https://github.com/blakestone-x/math/blob/e8fcc415330941def4f5e3ac0e045cc7139019f0/Line-graph-signature/rank18-o22-pure-hex-ge4/README.md), each with rank drop two. In all four exchanges the published profiles add at least one matched edge while preserving the induced forest; no missed case depends on the number of exterior marks. The lower graph now has rank 20 instead of 16 or 18, so its nine edges lift to ten. There is no use of a rank-drop-one comparison.

## A rooted pentagon needs twenty distinct vertices

Every unhandled seed has disjoint pentagons and no vertex intersection between a pentagon and a hexagon. For the latter, any vertex intersection forces a common edge by cubicity. If $e$ edges are common, the cycles' symmetric difference is nonempty, 2-regular after removing isolated vertices and has $11-2e\le9$ edges; girth five forces a single cycle and $e\le3$. If the common paths are disconnected, one is a single common edge; its endpoints are on the difference cycle, so it chords that cycle of length at most seven, creating a cycle of length below five. Thus the common edges make one path, of length one, two, or three. These give exactly the excluded $\Theta(1,4,5),\Theta(2,3,4),\Theta(2,3,3)$, respectively.

Fix a pentagon $v_0,\ldots,v_4$ and its distinct spoke neighbors $p_i$. An exterior path of length $L$ between $p_i$ and $p_j$, together with the two spokes and the shorter pentagon arc of length $d$, makes a cycle of length $L+d+2$ meeting the pentagon. The forbidden lengths below or equal to six, except the pentagon itself, imply $L\ge4$ for adjacent indices ($d=1$) and $L\ge3$ otherwise ($d=2$). In particular the two exterior neighbors of each $p_i$, its arm pair $A_i$, are not ports, and all five arm pairs are mutually disjoint. This accounts for five pentagon vertices, five ports and ten arms, excluding both $O=16$ and $18$.

At order 20 these are all vertices. Every arm has two unused incidences left. Arm edges can occur only in the five unordered blocks $A_i,A_{i+2}$, once each: an edge within an arm pair makes a triangle and an edge between adjacent pairs gives an exterior length-three path between adjacent ports. Each block is a matching; one arm adjacent to both endpoints of the opposite arm pair creates a square through that pair's port. There are ten required arm edges and a maximum of two per block, so every block is a bijection. There are exactly $2^5=32$ labeled completions.

Write each of the five bijections as straight or crossed after choosing arm labels. Interchanging the labels in an arm pair flips the two incident block signs. A walk around the block cycle can fix the first four signs arbitrarily by successive flips, leaving exactly the parity of all five as invariant. The arm graph for even parity consists of two pentagons; either two-vertex matching block and the spokes to its two ports give a hexagon meeting an arm pentagon. For odd parity the arm graph is one ten-cycle. The 32-label literal cycle checker confirms that all completions have girth five, with 16 even labels having three pentagons and five hexagons and with 16 odd labels having one pentagon and five hexagons. Only the odd labels have no pentagon/hexagon intersection. They yield one isotype, independently checked to be cyclically four-edge-connected by literal edge deletion through size three.

At order 22 the two leftover vertices give exactly the [previously proved bounded rooted enumeration](https://github.com/blakestone-x/math/blob/4731f7a3ac5c8873cd62d41fa20f31bb4aae2ff3/Line-graph-signature/rank18-o22-girth-five-exact/README.md). Its two independent algorithms agree on precisely four isotypes, with pinned seed dump SHA-256 `c323e0b883e58da153bc0382f7c00bd57cc70d9108fbab8ce00030c942af1cff`. The rooted structural enumeration depends on no decoration. The previously checked six-mark or eight-mark matchings on these four are **not** a proof of their ten-mark case. The new terminal work, not part of this proof, requires eleven distinct marks at order 20 and ten at order 22.

## Replay

```sh
set -eu
python3 gate_audit.py > observed-gate.txt
python3 verify_o20_arm_frontier.py > observed-o20.txt
diff -u gate-replay.txt observed-gate.txt
diff -u o20-replay.txt observed-o20.txt
sha256sum gate_audit.py verify_o20_arm_frontier.py gate-replay.txt o20-replay.txt
```

```text
0adb52db1a93289b89fe3232441b00647caac40b170e0ff21fbf5e33f1cf305a  gate_audit.py
6c247b65b573d7f168d9caef0540bc807477146adac0fc42727c5b2fa4a3a632  verify_o20_arm_frontier.py
cb36b5e3473f234ff1fff05e87f003e42c4d179a2840e577f9c25e28256bf7f5  gate-replay.txt
4655c33f45e6651d3508fa07c011b7db17f8e45e9458a734e5ba9619893cdcf8  o20-replay.txt
```
