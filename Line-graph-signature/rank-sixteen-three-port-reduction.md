# Rank 16: three-edge cuts in the remaining simple seeds

This is an extension of the [two-port reduction](rank-sixteen-simple-three-edge-reduction.md). That note restricts the remaining rank-16 problem to simple 3-edge-connected cubic seeds on 16 or 18 vertices, with seven or six distinct edges subdivided once. We exclude every nontrivial three-edge cut **except** cuts isolating undecorated triangles. Here an undecorated triangle has no unit on any of its three internal or three external links. Two adjacent undecorated triangles are also excluded. This is a restricted upper bound, not a determination of the rank-16 maximum.

## Three-port modules and verified extension

A nontrivial three-edge cut of a simple 3-edge-connected cubic seed has two connected sides of odd ordinary order. Each side has three distinct cut endpoints: if two cut edges shared an endpoint on a nonsingleton side, deleting that endpoint's only internal link and the third cut edge would give a two-edge cut. Complete a side by joining its three ports to a new apex. The completed small seed is simple, cubic and bridgeless. In particular, deleting an internal edge does not disconnect the completion because paths in the original seed with that edge deleted can be routed through the apex whenever they leave the side; deleting an apex edge leaves a connected internal side and two remaining apex edges. Thus all its possible seeds are in the earlier exact catalogs.

Take a side with \(k\) ordinary vertices and \(s\) internal units. Its internal cycle rank is \(p=(k-1)/2\). Replace it by a new ordinary center with three spokes to the respective exterior endpoints; distribute \(q=p+s-2\) units among the spokes. This gives fictitious rank 14: the order drops by \(k-1+s-q\), and cycle rank drops by \(p\). The outside stays connected and the inserted tree has a distinct exterior endpoint in each arm. Consequently the replacement is simple and bridgeless: old paths can use the new routes through the star, and deleting one spoke edge leaves each side of that edge connected via the outside. Known smaller unit graphs give an acyclic matching of size six. The exact profile test proves that, for at least one such choice of spoke lengths, restoring the full module increases the attainable matching size by at least one.

A profile keeps the maximum local matching size for each combination of (i) the exterior endpoints matched outside the module, (ii) the exterior endpoints matched locally, and (iii) the partition of the selected exterior endpoints induced by local connectivity. It enumerates every local matching; its selected local vertices together with the selected exterior endpoints must induce a forest on the module's edges. A compatible restoration keeps the externally matched endpoints fixed, consumes only a subset of the old locally matched endpoints, and only connects pairs of surviving ports that were connected before. These conditions suffice globally. Dropped endpoints remove outside edges. For the remaining endpoints, the restored local connectivity lies within the old equivalence classes. Contract the components of the outside forest and the components of each local forest separately, and join the two component sets by one incidence per common selected endpoint. The union is a forest exactly when this incidence multigraph is a forest. Splitting local components, or deleting some incidences due to dropped endpoints, cannot create a cycle. This proves the exact extension condition used by the checker.

The exhaustive finite replay tests all completed seeds, every possible omitted apex, and every permitted subset of internally marked edges. Marks on exterior links generally remain outside the module.

| Ordinary side \(k\) | Completed seed order | Internal unit cap | Profiles | Transfer via rank 14 | Unresolved transfer profiles |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 3 | 4 | 3 | 32 | 28 | 4 |
| 5 | 6 | 6 | 768 | 768 | 0 |
| 7 | 8 | 7 | 20,080 | 20,080 | 0 |
| 9 | 10 | 3 | 53,820 | 53,820 | 0 |

The four failed profiles in the first row are the four apex choices for the *same undecorated triangle*, not signature counterexamples. A separate exact six-link check includes each unit on a triangle's exterior links in the module by moving that port to the next outside vertex. This verifies 63 of the 64 possible mark masks, the sole exception being the completely undecorated triangle. The exterior ports are still distinct; if a cut link is unmarked its first exterior vertex is the seed's opposite endpoint, and otherwise moving across its unit reaches that same seed endpoint.

For an ordinary seed of size 16, a nontrivial three-edge cut has a side of order 3, 5 or 7. The same is true at order 18 except for \(9+9\), when one side has at most three internal units since there are only six units in total. Thus the rows cover all such cuts except when the small side is an undecorated triangle.

## Two adjacent undecorated triangles

In the remaining simple 3-edge-connected seed, different triangles cannot overlap: a common edge would leave a two-edge cut around their diamond union (apart from an entire \(K_4\), far too small here), and sharing only a vertex is impossible at degree three. Two disjoint adjacent triangles share exactly one connecting link, since two such links would give a two-edge cut around their union. Contract both triangle sides to ordinary centers while retaining their mutual link. No parallel edges are introduced: three cut endpoints were distinct on each side, and the triangles have just one joining edge. This preserves connectedness and bridgelessness and lowers the fictitious rank by two.

Given a six-edge acyclic matching after contraction, expand the triangles as follows.

- If their centers are matched together, replace that one edge by the internal edge on the two nonconnecting vertices of each triangle. Each triangle now touches only its own exterior ports, and all connectivity present remains within the old combined center component.
- If both centers are matched externally, keep both external matches at their original port vertices and add the link between triangles. Only two vertices of each triangle become selected, and their connections are within the old center component.
- If at least one center is unmatched, leave an externally matched center's inter-triangle port unselected on expansion; if the other center is also unmatched its triangle may be left entirely unselected. Add an edge of an unmatched triangle joining its inter-triangle port to an exterior port vertex. It attaches to the earlier exterior forest at most once. This adds one match without a new cycle.

These prove the desired seventh matching edge.

## Replay and remaining scope

Generate the seed lists with the previously validated rank-16 generator (`-2` lists the canonical seeds without testing assignments). Then:
```sh
g++ -O3 -std=c++17 verify_three_port.cpp -o verify_three_port
./verify_three_port 4 3 seed4.txt
./verify_three_port 6 6 seed6.txt
./verify_three_port 8 7 seed8.txt
./verify_three_port 10 3 seed10.txt
node verify_triangle_ports.js
```
The C++ executable asserts the four fixture totals. The JavaScript checker asserts transfer for all 63 nonzero triangle mark masks and failure for the zero mask. The remaining 16- and 18-vertex seeds therefore have no nontrivial three-edge cut except those isolating undecorated triangles, with no pair of those triangles adjacent. The argument does not exclude cyclically four-edge-connected seeds, and no unrestricted claim is made.
