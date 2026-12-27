# Direct product of three complete graphs: broad exact lower-cone metric dimension and location-total-domination

Independently internally audited theorem, 2026-12-28 label. Same source program as earlier upper-cone theorem, distinct complementary lower-cone ranges. No full all-lower-cone claim. Independent mathematical/source review passed; scope retained.

## 1. Source and priority

Briana Foster-Greenwood and Christine Uhl, *Metric Dimension of a Direct Product of Three Complete Graphs: The Middle Cone Family*, arXiv:2507.16169v1, direct https://arxiv.org/html/2507.16169v1, published Discrete Applied Mathematics 391 (15 Oct 2026), 367–381, DOI https://doi.org/10.1016/j.dam.2026.05.007 and direct abstract https://www.sciencedirect.com/science/article/abs/pii/S0166218X26002908. Latest unversioned arXiv still v1. Section 5.2 asks which lower-cone graphs can be resolved with 2n3 or 2n3−1 landmarks. Their earlier EJC 31(2), P2.13 (2024), DOI10.37236/12399, proves general lower bound 2n3−1 and all isomorphic factors n≥5. Their current Theorem 4.6 proves exact 2n3−1 after shifting a middle-cone triple by +1; Theorem 4.8 also exact location-total-domination. Credit their basic landmark system and Theorem 2.7 precise forbidden-configuration criterion as essential prior.

User repo earlier audited upper-cone packet explicitly excludes the lower cone: https://github.com/blakestone-x/math/tree/main/Graph-Theory/FGU-Direct-Triple-Complete-Product-Upper-Cone-Exact-Metric-Dimension-20261225. Current exact source-ID query 2507.16169 and lower-cone phrases returned only that packet, no overlap. Direct TruReturing prior https://www.trureturing.org/research/foster-greenwood-uhl-2025-k338-metric-dimension/ proves K3×K3×K8, upper cone, already credited there. Current conventional and specialty-index searches for lower cone, high girth, authors and source ID found source publications and this upper-cone exact case; no matching broad lower-cone result. Complete registry coverage not certified; no first external priority claim.

## 2. Statement

Let G=K_a×K_b×K_c denote the direct product, 5≤a≤b≤c, with base parameters A=a−1, B=b−1, C=c−1. Suppose 2C<3B (the source's lower cone applied to the triple before adding the triple loop). Put N=2C. If N>49152, then
```
dim(G) = gamma_L(G) = gamma_t^L(G) = 2c−1
```
in the following full ranges:
- every a≥6;
- a=5 whenever b<c or c is odd.

In particular all prescribed lower-cone sequences with smallest factor diverging have eventual exact equality, and every fixed smallest factor at least six does too. The threshold 49152 is purely constructive and far from optimal. No claim for a=3,4 or a=5,b=c even. If the actual triple satisfies lower-cone 2c<3b but the shifted triple lies on 2C=3B, the existing middle-cone theorem covers it whenever 2C≤AB, which holds here for a≥5. Thus the distinction in indexing matters only at that credited boundary. The proof uses no probability.

## 3. Prior landmark criterion

Let W be N abstract landmark labels. Partition W into A blue blocks, B green blocks, C pink blocks, each size≥2, with intersections between differently colored blocks of size≤1. Assign each label the triple of its block indices. Distinctness follows from the pairwise intersection condition. This is the source's basic landmark system, Definition 2.1, on K_A×K_B×K_C. Append the single new triple (a,b,c), placing it alone in the three new blocks (triple loop). Source Theorem 2.7 proves this resolves the larger graph exactly when the base hypergraph avoids a bad 4-cycle, plain hex and rainbow 2-2 triangle. Explicitly (Definition 2.3 and Theorem 2.7):
- bad 4-cycle: tri-colored hypergraph cycle of length4 whose opposite edges of the repeated color are sticks (blocks of size2);
- plain hex: 6-cycle of sticks with repeating blue-green-pink sequence;
- rainbow 2-2 triangle: two consecutive sticks of different colors whose end vertices lie in a common block of the third color.
A hypergraph cycle here has distinct blocks and distinct successive intersection labels, so it gives a cycle of twice the length in the bipartite block-incidence graph. This prior criterion is invoked, not reproved. The source's general metric dimension lower bound 2c−1 then suffices once a construction is supplied.

Because 2C<3B and B≤C, partition the green blocks into B_2=3B−N blocks of size2 and B_3=N−2B blocks of size3. Both numbers nonnegative, B_2 positive; B_3 even. Pink blocks will always be a perfect matching on W. Two cases for blue blocks.

## 4. Blue poofy branch A≤N/3

Here construct all blue block sizes at least3, so blue cannot be the repeated stick color in bad4, or participate as stick in plain hex or rainbow 2-2 triangle. Let H on W have edges between labels sharing green or pink blocks. Pink matchings will never have both ends in the same green block. To prevent all source obstructions it is sufficient:
(i) every green block and every pink edge has distinct blue labels;
(ii) in each green block, its vertices' pink mates have distinct blue labels (excludes bad4 with opposite pink sticks);
(iii) for two consecutive sticks of colors green and pink, their endpoint blue labels differ (excludes rainbow triangles); and along a green-stick/pink-edge/green-stick path, endpoint blue labels differ (excludes bad4 with opposite green sticks).
These follow simply by locating the single possible blue block in a forbidden cycle: bad4 has exactly one blue poofy block and the other three edges are either pink-green-pink with opposite pink sticks or green-pink-green with opposite green sticks; rainbow triangle has blue poofy third block and path of green/pink sticks. Plain hex impossible. These sufficient tests are all local in H, since green/pink paths stay within a single H component.

### 4.1 A≥8: distinct blue labels within components

Pair size3 green blocks in pairs and match across each pair arbitrarily, creating a component on six labels. Likewise pair size2 blocks and match across each pair, creating components on four labels.
If the number B_2 is odd and at least3, group three such green blocks in a cycle, pairing one end to each neighboring group (a green-pink alternating 6-cycle), then pair the rest. If B_2=1, group its two labels with two size3 blocks, available since B_3 is even and N large. Let the lone two-block comprise c1,c2, the 3-blocks a1,a2,a3 and b1,b2,b3; pair pink c1–a1,c2–b1,a2–b2,a3–b3. This gives one 8-label component, and remaining 3-blocks paired. Therefore all components have at most eight labels. Order W component by component; assign blue labels 0,1,…,A−1 cyclically along that order. Since A≥8 every component has distinct blue labels, so (i)–(iii) hold. Each blue block has floor(N/A) or ceil(N/A) labels and hence at least3. Green–pink intersections ≤1 by pairing across blocks, blue intersections ≤1 by local distinctness.

### 4.2 Four to seven blue labels: explicit repeated-label repairs

Here 4≤A≤7. The construction below works unless A=4,B_3=0,B_2 odd. Since N is large, if B_3=0,B_2 odd then B_2≥5; A≥5 handles it.
Use the following components, with local blue labels denoted 0,1,…; different components may reuse labels.

- Pair of size2 green blocks: groups [0,1],[2,3], pair one-to-one across. Four distinct labels; each used once.
- Pair of size3 green blocks: groups [0,1,2] and [0,1,2], pair by cyclic derangement (first 0 to second 1, first1 to second2, first2 to second0). Each local color used twice. Green groups each distinct, every pink pair distinct, pink mates of each green block distinct; no green sticks in component, so (iii) automatic.
- Mixed group when one extra size2 and at least two size3 blocks: use c1,c2 and a1,a2,a3 and b1,b2,b3 pink pairs as in §4.1, with respective blue labels C=(0,1), A'=(2,0,3), B'=(3,1,2). Each color occurs twice. Every green/pink block has distinct labels. Pink mates of C have labels 2,3; of A' have 0,1,2; of B' have 1,0,3, distinct. Paths of a green stick and pink edge can only involve C; the end labels are 1 and2 or0 and3, distinct. No path with two different green sticks because only one green stick. Thus (iii) holds precisely.
- Five size2 groups in alternating cycle of ten labels, for odd B_2 when B_3=0: assign along cycle 0,1,2,3,4,0,1,2,3,4. Each color twice, and any green-pink path of length at most3 has distinct end labels. This uses five labels and satisfies all tests.

If B_2 even, simply pair all equal sizes. If B_2 odd and B_3≥2, use one mixed component, then pair all remaining equal sizes. If B_2 odd and B_3=0 and A≥5, use the ten-cycle component then pair the rest. These exhaust asserted cases.

To combine components, each local label of a component occurs exactly w times with w=1 or2. At each component inject its local labels into currently least-used distinct global blue labels, then update their counts. The maximum minus minimum global count remains ≤2: between selected/unselected labels, selected count before update is no larger than unselected, so difference in that direction after update≤w; reverse direction cannot increase. Within selected or unselected group difference unchanged. Starting zero counts gives desired bound by induction. Thus minimal blue block size ≥N/A−2≥3 (N>49152 and A≤7). All blue blocks present, poofy. Local tests retained after injective relabeling, so all prior forbidden configurations absent.

The only excluded branch A=4,B_3=0,B_2 odd corresponds exactly to a=5,b=c even. No negative claim for that branch.

## 5. All block sizes at most three: degree-preserving incidence repair

If A>N/3, since A≤B≤C, balance each of three color partitions; all right-side block degrees are 2 or3, with prescribed counts and total N in each color. Start with arbitrary partitions and represent by bipartite simple graph J between N left labels (each degree3, exactly one incident edge of each color) and block vertices on right (each degree2 or3 and tagged with its color). It may have 4-cycles (so intersections not yet linear), but distinct left labels are abstract, not yet necessarily distinct triples.

We claim deterministic incidence swaps give a graph with no cycles of length≤12, preserving all stated degrees and colors. If shortest cycle length ℓ≤12, choose one edge xU on it, x left and U right of color j. For each left vertex y there is exactly one edge yV of color j. Choose y outside the union of radius13 balls about x and U. Maximum degree3 implies each radius13 ball contains at most 1+3(2^13−1)=24574 vertices, so their union contains fewer than 49152 vertices. Since N>49152 such left y exists. Its right neighbor V is also at distance>12 from x and U. Replace xU,yV by xV,yU. No preexisting new edge possible by distance; simplicity and exactly one color-j incidence per left, and all degrees preserved.

No new cycle of length≤ℓ results. A cycle with exactly one new edge would give an old path of length≤ℓ−1 between distant endpoints, impossible. If it uses both new edges, deleting them splits it into two paths in the old graph with xU,yV deleted. Their endpoint pairing either uses a path between distant groups {x,U} and {y,V}, impossible in a short cycle, or pairs x with U and y with V. Any path in the old graph from x to U after xU removal has length≥ℓ−1, since the deleted edge would otherwise complete a cycle shorter than the old shortest ℓ; likewise y to V. Hence new cycle length≥2(ℓ−1)+2=2ℓ>ℓ. At least the chosen old ℓ-cycle disappeared. Counts of shortest cycles strictly decrease without introducing any shorter ones; after finitely many swaps no cycle of length ℓ remains, and repeat through length12. Finite graph, finite possible short cycles; fixed degree and length also bound counts O(N), so straightforward search/swaps polynomial in N.

No 4-cycle implies differently colored blocks meet at most one left label, and same color disjoint by construction. Distinct triples now guaranteed. Any forbidden source configuration has an incidence cycle length 6,8,12 (shark teeth unnecessary under Theorem2.7), absent. Thus the desired basic landmark system exists for all A>N/3 in the lower cone.

## 6. Exact values and total domination

In every proved case, append the triple loop to the constructed N-label system, yielding N+1=2c−1 distinct vertices of K_a×K_b×K_c. By source Theorem2.7 it is resolving, and its previously proved 2c−1 general lower bound is sharp.

Moreover every vertex, including each landmark, has a neighboring landmark: the union of its three coordinate-matching blocks is bounded by the sum of the largest sizes of each color. If degree repair branch, sum≤9<N+1; if blue component branch, largest blue size ≤N/A+2, green≤3, pink≤2, so sum≤N/4+7<N+1. New triple-loop blocks have size1 and cannot increase maxima. Thus there exists a landmark outside its footprint, differing in all coordinates. The set is simultaneously total dominating and resolving, hence location-total-dominating (any two nonmembers have distinct neighborhood intersections with W because diameter2 footprints); location-dominating likewise. Both parameters at least ordinary metric dimension in diameter2, so all three equal 2c−1, as asserted.

Exact diagnostic carried out independently with a JS generator of §4.2 and BigInt footprint masks: 919 constructions for c=16…40, 5≤a≤8, shifted lower cone b and all feasible configurations with minimum blue load≥3. Each verified all nonlandmark footprint injectivity, |W|=2c−1, and no vertex with full footprint. No finite diagnostic is a proof dependency. The unbounded-degree-repair argument is exact. No claim outside explicit region, no arbitrary full lower cone resolution.

Independent cold review requested especially repeated-label mixed component and swap lexicographic cycle argument.
