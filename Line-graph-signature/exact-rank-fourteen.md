# Exact rank 14 for the line-graph signature

**Theorem.** Among finite connected simple graphs \(G\) of cyclomatic number 14, the largest adjacency signature of \(L(G)\) is **7**. There is no bound on the order and no restriction on subdivisions, bridges, or pendant trees.

The lower value is attained by [Paone and Paone's alternating polygon chains](https://doi.org/10.5281/zenodo.21706797). The [exact attaining-witness check](verify_rank14_lower.py) returns inertia (41, 1, 34) for the 14-cycle chain. We prove the upper bound using the [acyclic-matching obstruction](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/forest-bounds.md), which reduces it to finding six qualifying edges in an acyclic matching of a cubic expansion \(C\), except when an earlier separator applies. A qualifying edge is originally single and has two loop-free endpoints; the full selected-endpoint multigraph must be a forest.

## First reduce the bridges

If some bridge of \(C\) has two even side ranks, the [earlier separator bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) gives the result. The possible even splits are \((2,12),(4,10),(6,8)\); each contributes \(f(a)+f(b)=7\) using the previously certified smaller maxima. This holds for a synthetic cubic-expansion bridge as well, since contracting the splitting trees gives a one-vertex separation if the bridge itself was synthetic.

A bridge in a cubic multigraph has positive ranks on both sides: the side on \(n\) vertices has \((3n-1)/2\) internal edges and rank \((n+1)/2\). If that side has rank one, it is a singleton with a loop. Consequently the cases not yet covered either have no bridge other than loop-leaf bridges, or have a bridge whose side ranks are both at least three. The first case was proved in [the rank-14 loop-only certificate](rank14-loop-only.md), including the vacuous bridgeless case. It remains to treat expansions with a non-loop bridge and with **every bridge split odd/odd**.

## Bridge blocks and their completions

Remove all bridges of \(C\), and let its connected components be the bridge blocks. Their incidence graph with the removed bridges is a tree. For a block \(B\), let \(p(B)\) be its internal cycle rank and \(t(B)\) its incident bridge count. Every branch away from \(B\) in the block tree has odd rank, so
\[
p(B)+t(B)\equiv14\equiv0\pmod2.
\]
Also \(p(B)+t(B)\le12\). To see this, fix one non-loop bridge. For any block \(B\), the incident branch in the direction of the side of this bridge not containing \(B\) contains that entire side, of rank at least three. Every other branch has rank at least one. Thus \(14\ge p(B)+(t(B)-1)+3\).

There is no rank-zero block. Such a component would be an isolated loop-free cubic vertex after deleting bridges (any nontrivial tree component would itself contain bridges in \(C\)), so it would have \(p=0,t=3\), contrary to parity. A singleton block with a loop has \(p=t=1\); for it the matching target below is zero. Every nontrivial block is loopless, bridgeless and has degrees two or three. No vertex in such a block has two incident external bridges, as its internal degree would be one or less. The case of a block on two degree-two vertices joined by a double pair would have \(p=1,t=2\), forbidden by parity. In a larger block no double pair can touch a degree-two port: its partner's only remaining internal edge would be a bridge (or the pair would constitute the whole block).

Complete \(B\) to a cubic graph by attaching a distinct loop-leaf vertex at each of its \(t\) degree-two ports. Completion has rank \(r=p+t\), an even number in \(\{2,4,6,8,10,12\}\). The target is an acyclic matching of
\[
k=(r-2)/2
\]
qualifying edges inside the original block. For \(r=2\) the target is zero. For all other \(r\), compress the completed block to a simple unit graph exactly as in the [rank-15 proof](exact-rank-fifteen.md); the nontrivial block conditions above guarantee that the only bridges in the completion are the artificial loop-leaf bridges. A unit-graph matching lifts entirely into \(B\), since it never uses the artificial loop vertices or their incident edges.

## The block matching certificate

Let \(O\) be the number of degree-three ordinary vertices of the compressed unit graph. It has \(r-1+O/2\) vertices. If \(O=0\), it is a cycle of odd length \(r-1\), and deleting one vertex leaves a path with a matching of \(k=(r-2)/2\) edges. If \(O\ge12\), its order is at least \(r+5\ge2r-7=4k-3\), because \(r\le12\). Thus the [Fürst–Rautenbach bound](https://arxiv.org/abs/1710.10076) in the form used by the forest manuscript gives an acyclic matching of size at least \(\lceil(4k-3)/4\rceil=k\). At these orders none of the small exceptions occurs.

For \(2\le O\le10\), enumerate the bridgeless cubic seed, assign \(r-1-O/2\) degree-two units among its edge chains, and test for an acyclic matching of size \(k\). This uses exactly the same seed, length-orbit and induced-forest routines as the rank-15 unit checker, with variable target \(k\). In particular the chain types are not distinguished, and an acyclic unit matching lifts using at most one vertex per double pair. It is enough to count each seed-automorphism orbit once. The deterministic incremental algorithm found a certificate on every orbit:

| Completed rank \(r\) | Target \(k\) | Unit-length orbits | No matching found | Literal induced-forest audits |
| ---: | ---: | ---: | ---: | ---: |
| 4 | 1 | 4 | 0 | 4 |
| 6 | 2 | 65 | 0 | 34 |
| 8 | 3 | 1,344 | 0 | 76 |
| 10 | 4 | 23,637 | 0 | 89 |
| 12 | 5 | 279,708 | 0 | 124 |

The total is 304,758 orbits. A unit prefix may have no valid length distribution (e.g. too many parallel bundles needing positive lengths); the verifier reports such a seed row with zero tests. All nonempty rows passed. The independent fixed-stride checks directly reconstruct the entire selected induced graph and compare edges to vertices minus components.

## Combine the block matchings

Take these disjoint matchings in the original blocks of \(C\), with no removed bridge chosen as a matching edge. Their union has no prohibited endpoints or parallel adjacency and is acyclic: any cycle on its selected endpoints would have to lie entirely within one original block, since a bridge of \(C\) cannot lie on any cycle in a subgraph of \(C\). The selected vertices inside each block already induce a forest. If there are \(b\) blocks, their ranks sum to \(14\) and their incident bridge counts sum to \(2(b-1)\). Therefore the union has size at least
\[
\sum_{B}\frac{p(B)+t(B)-2}{2}
=\frac{14+2(b-1)-2b}{2}=6.
\]
The acyclic-matching obstruction gives \(s(L(G))\le14-1-6=7\). With the previously established cases and the attaining construction this proves the stated unrestricted maximum.

## Reproduction

The [bridge-block checker](verify_bridge_blocks.cpp) and [recorded output](bridge-block-replay.txt) support this last reduction. Run:
```sh
g++ -std=c++17 -O3 verify_bridge_blocks.cpp -o verify_bridge_blocks
for r in 4 6 8 10 12; do
  for o in 2 4 6 8 10; do
    if [ "$o" -le "$((2*r-2))" ]; then
      ./verify_bridge_blocks "$o" "$r"
    fi
  done
done
```
The first argument is ordinary seed order and the second is completed block rank. The upper restriction on \(o\) only avoids a negative unit count. The separate loop-only certificate has its own exact replay commands.
