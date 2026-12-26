# Two negative answers on cycle-polytope shrinking: planar C3 necessity and nonconfluent S1S2

Mathematical research note, 26 December 2026. Two independent internal mathematical audits passed; external review and publication priority remain provisional. Both counterexamples are finite connected support graphs with exact rational weights in the source assignment polytope; they do not challenge the source's safe-shrinking theorems.

## Source and definitions

Gorka Kobeaga, María Merino, José A. Lozano, On Solving Cycle Problems with Branch-and-Cut: Extending Shrinking and Exact Subcycle Elimination Separation Algorithms, Annals of Operations Research, DOI 10.1007/s10479-021-04210-0, arXiv:2004.14574v4, §6 Conjectures 6.1–6.2. Primary paper https://arxiv.org/pdf/2004.14574 p22 asks:
1. For assignment-polytope vectors with planar support, do C1 and C2 together dominate C3?
2. For each of the exhaustive shrinking strategies C1, C1C2, C1C2C3, S1, S1S2, is the final support graph independent, up to isomorphism, of the order of applying the rules and selecting shrinkable sets?
Both propositions are false. The second counterexample suffices to disprove the universal statement by using one of its listed strategies S1S2. We do not assert that the other four strategies are nonconfluent.

We use the mathematical rules of the source Theorem 3.6 (p9) and Theorems 4.4–4.5 (p13), not the evident typographical omissions in the C3 schematic in Fig.4 or pseudocode. More precisely, P_A^G of Eq.11 consists of real (y,x) satisfying degree equations ∑_{e∋v}x_e=2y_v, logical inequalities 0≤x_{uv}≤min(y_u,y_v), and 0≤y_v≤1 (Eq.7a,7b,7e,7f). The support graph has positive-weight edges and positive-weight vertices. Shrinking S replaces it with vertex s, preserving edges between outside vertices and assigning x_{sv}=∑_{u∈S}x_{uv}, y_s=x(δ(S))/2. Nonpositive edges absent. In particular for pair S={u,v}, y_s=y_u+y_v−x_{uv}. This is exactly source Eqs.15–16.

For C rules, if S⊂V of size 2 or 3 and t∉S with all y on S∪{t} equal c>0, the conditions are x(E(S))=(|S|−1)c and x(t:S)=c. C1 is the special pair case with one of the two t-S edges of weight c, C2 the general pair case, and C3 the triple case. For C3 the internal total is 2c (Theorem3.6 ii), despite Fig.4's printed c. S1 permits shrinking {u,v} when x_{uv}=y_u=y_v=c and a third vertex has weight ≥c. S2 permits shrinking {u,v} when x_{uv}>max(y_u,y_v), including after earlier contractions. All are exactly source, and detailed S1S2 algorithm p28 (lines 6–15) agrees with these tests. The conjectures concern exhaustive shrinking before later minimum-cut steps.

Direct GitHub source-ID search on 26 December 2026 in blakestone-x/math returned no match for 2004.14574. Conventional exact source-title/conjecture searches found source and related algorithm descriptions but no published resolution. This is provisional, not exhaustive novelty verification. Source's Padberg–Rinaldi and Crowder–Padberg rules and safe validity are credited; only the conjectured extra domination and order independence are challenged.

## Theorem 1: a planar assignment vector where C3 strictly improves C1C2

Construct a triangular bipyramid: let S={a,b,c} be three vertices joined as a triangle with each edge weight 2/3; add two nonadjacent apex vertices t,u, each joined to all three S vertices with edge weight 1/3. (All geometry here concerns planar graph embedding, not metric lengths.) The five-vertex support K5 minus edge tu is planar: draw S as a separating triangle with t inside, u outside. Attach a copy of K4 to each apex by identifying exactly one K4 vertex with that apex. In each such K4, give all three apex-to-new-vertex edges weight 1/3 and all three edges among the three new vertices weight 5/6. The resulting graph has 11 vertices and is planar, since each K4 is planar and glued at one vertex; draw it inside a sufficiently small neighborhood on an incident face of the bipyramid. The two attached copies are disjoint except for their respective identified apex. Graph connected, simple, all edges positive.

Set y_v=1 for all vertices. Check degree sums:
- a,b,c each have two incident triangle edges 2/3 and two apex edges 1/3, summing to 2;
- t and u each have three edges to S of 1/3 and three edges into their attached K4 of 1/3, summing to 2;
- each newly added K4 vertex has apex edge 1/3 and two remaining edges 5/6, summing to 2.
All edges <1 so the logical inequalities hold and this is an exact P_A vector (indeed x(E)=11≥3). It violates SEC (7c) on the three private vertices of either K4, cut capacity 1 < required 2, so it is genuinely outside the source cycle closure where shrinking is needed.

Because every edge weight is strictly below its y value, neither C1 nor C2 is eligible anywhere. Their exhaustive strategy does nothing. However x(E(S))=3(2/3)=2 and x(t:S)=3(1/3)=1 while all four relevant y values are 1. Theorem3.6 with |S|=3 and c=1 therefore permits C3. Apply it to reduce vertex count by two (the new y_s is 1 since cut capacity 2). Thus C1C2 does not dominate C3 even for planar connected supports (all y=1). Any exhaustive strategy including C3 has a legal reduction while C1C2 cannot move. This is the source Conjecture6.1's negation, with no dependence on implementation tie-breaking. We do not require an integral cycle vector or SEC-feasible vector; the question is P_A.

## Theorem 2: two different exhaustive S1S2 outcomes

Use vertex labels 0,...,6 and the following raw nonnegative rational values, to be divided uniformly by 2 to obtain the actual source x,y weights:

 edge 02=2, 03=1, 04=1, 12=1, 14=1, 26=1, 35=2, 36=1, 56=2.
 All other pairs have weight zero (no support edge).
 Raw y=(2,1,2,2,1,2,2).

The weighted degree vector is (4,2,4,4,2,4,4)=2y. Every raw edge is at most both endpoint raw y's, and after dividing by 2 all vertex and edge values lie in [0,1]. Thus the actual vector belongs to P_A, with connected simple positive support. Also actual x(E)=6≥3. The SEC for Q={3,5,6}, with v=3 and w=0, is violated: cut consists of 03,26, total actual 1, but 2y_3+2y_0−2=2. So the initial vector is a legitimate SEC-separation input. Work throughout in raw units (all shrinking equations and comparisons homogeneous); divide by 2 throughout for actual source values.

All contractions below follow Eqs.15–16, summing edge weights between blocks and deleting internal weights. Use concatenated labels for sets of contracted original vertices.

### Order A

A1: shrink {0,2} using S1, since raw x_02=y_0=y_2=2 and vertex 3 has y=2. Call the resulting vertex A=02, raw y_A=2. Surviving positive edge weights: A1=A3=A4=A6=1, 14=1, 35=2, 36=1, 56=2.

A2: shrink {1,4} using S1 (all raw weight 1, witness A with y_A=2). Call C=14, y_C=1. The four positive edge-weight groups are AC=2, A3=1, A6=1, 35=2, 36=1, 56=2.

A3: shrink {3,5} using S1 (all raw weight 2, witness A or 6 with y=2). Call D=35, y_D=2. Now AC=2, AD=1, A6=1, D6=3. Crucially the raw edge D6=3 exceeds both endpoint y values 2.

A4: shrink {D,6} using S2 since 3>max(2,2). Call B=356, y_B=2+2−3=1. Final graph has exactly three vertices A,C,B with raw y=(2,1,1), positive edges AC=AB=2, and no others. Neither edge satisfies S1 because endpoint y differ; neither satisfies S2 because its weight equals the larger y, not strictly exceeds it. Thus exhaustive strategy terminates at a three-vertex path.

### Order B

Instead begin with {1,4} via S1, witness 0 or 2 with y=2. The new C=14 has raw y=1, and edges C0=C2=1. Shrink {3,5} via S1, witness 0 or 2, obtaining D=35 with raw y=2 and D6=3. Shrink {D,6} via S2 as before, obtaining B=356 with raw y=1.

Final graph has exactly four vertices 0,2,C,B and raw y=(2,2,1,1), with positive raw edge weights
 02=2, 0C=2C=0B=2B=1.
There is no C-B edge. Check every support edge: 02 has x=y_0=y_2=2 but NO third vertex with y≥2, because both C and B have y=1; hence S1 is not applicable. The four other edges have unequal endpoint y, hence also not S1. No edge strictly exceeds max endpoint y, hence S2 is not applicable. This strategy terminates at a four-vertex graph containing two triangles sharing edge02.

Both schedules are legal in the actual heap algorithm: select eligible u sequentially 0,1,3,6 for A; and 1,3,6 for B, each with the indicated neighbor; Either endpoint of each pair may be used; selecting original vertex 6 last avoids any need to rely on reinsertion of D. Even at the exhaustive rule-set level there are no remaining eligible pairs. The orders yield different vertex and edge counts (3 vertices,2 edges vs 4 vertices,5 edges), hence not isomorphic even after dropping all weights. This disproves Conjecture6.2 for the listed S1S2 strategy. Intermediate vectors need satisfy only degree equations for S rules, as explicit in Theorems4.4–4.5; the unequal-endpoint final logical-inequality violations are intentional and do not justify an extra S2 contraction because S2 tests greater than BOTH, not just smaller, endpoint values.

## Scope and reproducibility

Both examples are entirely rational, finite, and independently inspectable. Theorem2 was found by exact recursive exploration of all legal S1S2 contractions on random small integer-degree vectors, comparing terminal vertex/edge count and degree multiset. The displayed certificate is complete and requires no search or floating tolerance. Theorem1 is an explicit planar graph construction and invokes the precise triple sum condition from source. These results say C3 may be essential on some planar LP supports, and shrink order may affect graph size under S1S2. They do not imply any empirical implementation errors, invalid safe-shrinking theorem, or complexity lower bound for the subsequent separation algorithm. There may be additional confluent subclasses or fixed alternative rules; not addressed here. One coherent paper answers two distinct source conjectures negatively.
