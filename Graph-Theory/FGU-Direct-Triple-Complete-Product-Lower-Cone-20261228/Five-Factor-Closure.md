# Exact lower cone completion for all smallest factors at least five; improved four-factor near-diagonal threshold

Independently internally audited companion to the two current Foster-Greenwood–Uhl manuscripts, not a separate source solution count. Direct source arXiv:2507.16169v1 https://arxiv.org/html/2507.16169v1 §5.2 and published DAM391 (2026) DOI10.1016/j.dam.2026.05.007; prior source general lower 2c−1 and block-footprint argument credited in parent. Current internal upper cone and TruReturing K338 prior unchanged. Independent review passed.

Dependencies:
- exact13866B /agent_notes/FosterGreenwood-Uhl-DirectTripleCompleteProduct-LowerCone-AllGrowingAndFixedSmallerFactorsAtLeastSix-Exact-MetricAndTotalLocationDimension-ColoredIncidenceSwitch-Companion-20261228.md.
- exact16199B /agent_notes/FosterGreenwood-Uhl-DirectTripleCompleteProduct-LowerCone-SmallFixedFactors-ThreeLinearGap-FourExactNearDiagonal-TwoShoreColoredIncidenceObstructions-Companion-20261228.md.
These use source forbidden configurations and a general arbitrary-incidence footprint reformulation. Here the new remaining parity case uses a nonstandard block system directly.

## 1. The missing a=5 even diagonal case

For every even c≥8, let G=K_5×K_c×K_c. Then dim(G)=gamma_L(G)=gamma_t^L(G)=2c−1. Together with positive parent exact13866B this gives eventual exact equality for every lower-cone sequence with smallest factor a≥5 (explicit common threshold 2(c−1)>49152). No claim about a=3,4 beyond respective other companion.

Use bipartite incidence graph F on green and pink coordinates (c nodes each shore). Blue colors p,q,r,s,t, five labels. Make one path on four nodes, green u – pink v – green w – pink z, edges colored p,q,p in order. The two remaining shores each have c−2 nodes, an even number; partition each into pairs and create (c−2)/2 disjoint K2,2 cycles pairing the green and pink pairs, each with its four edges colored by q,r,s,t once each. All nodes of F now used, and every node has degree≤2. Number of edges is 3+4(c−2)/2=2c−1. Each colored edge is a distinct landmark triple. Every green/pink block meets each blue block at most once. The four non-special blue colors have cardinality at least(c−2)/2≥3 because c≥8; blue p has cardinality2.

For distinct nonlandmarks with different blue coordinates, one of the two corresponding blue blocks has size≥3. If their footprints were equal, that block would have to be covered by the other (disjoint) blue block and one green and one pink block. Each latter meets it at most once, contradiction. Thus it remains to distinguish pairs of nonlandmarks with the same blue h.

Use the arbitrary-incidence footprint identity from dependency §3: among vertices with fixed blue h, all h-colored edges are common footprint members, and the remaining footprint is the union of incident edges of chosen green and pink nodes in F_h (delete all h-colored edges). A pair of nodes joined by an original h-edge is a landmark itself, and exempt from injectivity requirement.

We give complete verification for each color.

### h=p

In F_p the special path becomes one remaining edge q between pink v and green w, and isolated green u and pink z. All other components are unchanged K2,2 cycles. The four pairs inside the special set {u,w}×{v,z} are: (u,z) with empty union, (w,v) with union {q edge}, and (u,v),(w,z), both selected p-landmarks. Thus the two nonlandmark pairs within this set are distinct.

Every same-component pair inside a K2,2 has three incident edges, different for each of its four vertex pairs (the omitted edge is opposite), so all four distinct. Such a three-edge union cannot equal union of only one node's two incident edges, nor a union in a different component. Every mixed pair using one cycle and a special vertex has in the cycle exactly the two incident edges of the chosen vertex, distinguishing that vertex (among both shores all four node incident sets in K2,2 are distinct). The special vertex of the required opposite shore is either isolated or the endpoint incident with q, whose contributions are empty or {q}, distinct. Every mixed pair using two different cycles uniquely identifies which components via nonempty supports, then identifies each endpoint from its distinct incident-edge set; no swapped-shore ambiguity. Mixed two-cycle footprints have nonempty contributions in two cycles, so distinct from every other category. This exhausts all nonlandmark pairs.

### h=q

Now the special path becomes two isolated edges uv and wz (both color p). Every K2,2 cycle loses its q edge, becoming a three-edge path. In a three-edge path (green g0 – pink p0 – green g1 – pink p1), with edges e1,e2,e3 in order, the four same-component green-pink unions are {e1,e2}, {e1,e3}, {e1,e2,e3}, {e2,e3}, all distinct. Within either shore the two vertex incident sets are distinct. Every vertex incident set is nonempty, and an opposite-shore pair has equal incident-edge sets only when it forms an isolated edge: for a simple graph, equal nonempty incident sets force common edge to be their sole edge. In particular no such opposite-shore equality in any three-edge path.

For vertices selecting nodes in distinct F_q components, footprint identifies the components (nonempty edge support in each), and within each component identifies the node uniquely among its own shore. The only possibility of a collision by swapping which component supplies which shore would require an opposite-shore equal incident set in both components; only the two isolated p edges satisfy this. The two cross pairs (u,z),(w,v) then have identical unions {uv,wz}, but (w,v) is the original q landmark, so only one is a nonlandmark. Within either isolated-edge component there is just one pair, and same-component unions cannot collide with mixed-component unions due distinct component supports. All nonlandmarks distinguished.

### h=r,s,t

The special path remains a three-edge path and every K2,2 loses exactly one h edge, likewise a three-edge path. Each same-component pair union unique, all incident sets nonempty and distinct within each shore, no opposite-shore equality, same verification as h=q but no isolated-edge components. Mixed-component pairs unique as above. Thus no same-blue collision.

This completes metric resolution. Every vertex has a neighboring landmark because footprint size≤largest blue block +2+2≤(c−2)/2+1+4 <2c−1 for c≥8. Thus total domination also, and location-total-domination and location-domination equal metric dimension by the usual diameter2 identity for nonlandmark footprints. Prior lower bound 2c−1 gives all asserted exact values.

Exact JS diagnostic independently enumerated all nonlandmark bitset footprints for every even c=8,10,…,70 (32 graph sizes) and checked landmark count and total domination; all passed. The specific construction need not work for c=4,6 (indeed those fail, other blue blocks too small); no claim there.

## 2. Sharpening the four-factor near-diagonal threshold

In exact16199B §6, the lower bound for a=4 and m=2c−1 uses the singleton pink node u of blue color h, with green neighbor v, and anomalies R0≤6d+2 for d=c−b. After removing isolated survivors I_h for all four colors (≤12), one argues that any remaining regular h-edge at pink node u'≠u must make a leaf in F_h whose sole surviving edge joins to v; otherwise collision with isolated u. No original parallel h-edge to its surviving neighbor exists because regular parallel 2-cycles were removed first. The earlier count of such exceptional nodes was at most deg(v)−1≤2d+1.

It is in fact at most ONE. If there are two distinct such nodes u'_1,u'_2 with sole surviving neighbor v, then the two pairs (h,v,u'_i) are nonlandmarks (by absence of parallel h-edge to their surviving edges) and each has reduced incident union exactly all edges at v. This gives a collision. Consequently remove at most one remaining regular h-edge, leaving at most three blue colors. Then remove at most12 adjacent-repeat rare-color edges as in dependency §4.2, and use the same four-edge path exclusion, so regular removals R1≤12+1+12=25. Endpoint charging gives
m≤(5/2)R0+4R1≤(5/2)(6d+2)+100=15d+105.
Thus the exact a=4 lower-cone theorem from dependency §2 can be strengthened to
```
2c−1>15(c−b)+105  =>  dim=gamma_L=gamma_t^L=2c.
```
The empty-shore case remains excluded: if m≥3(b−1), then c≤3d+2, inconsistent with 2c−1>15d+105. The same prior basic no-loop upper 2c construction unchanged. In particular exactness in every fixed aspect b/c>13/15 by positive margin as c→∞, stronger than 21/23. This is a proof tightening of already frozen result, not a new program.

Independent cold review requested. No public edits, publication or external contact.
