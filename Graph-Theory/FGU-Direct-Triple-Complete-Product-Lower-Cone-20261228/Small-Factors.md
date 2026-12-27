# Lower-cone direct-product metric dimension with smallest factors three and four

Independently internally audited theorem, same Foster-Greenwood–Uhl source program as the complementary large-smallest-factor positive theorem. Independent review passed. This is not a classification of every lower-cone triple.

## 1. Source and prior

B. Foster-Greenwood and C. Uhl, *Metric Dimension of a Direct Product of Three Complete Graphs: The Middle Cone Family*, direct arXiv:2507.16169v1 https://arxiv.org/html/2507.16169v1 §5.2 asks which lower-cone triples K_a×K_b×K_c have dimension 2c or 2c−1. Final DAM391 2026 367–381 DOI https://doi.org/10.1016/j.dam.2026.05.007 preserves lower/upper-cone discussion. The earlier 2024 EJC31(2) P2.13 DOI10.37236/12399 proves 2c−1 lower bound; current Theorems2.5,2.7 supply exact forbidden configurations in basic and triple-looped landmark systems. These are essential prior, and the footprint formulation is theirs. Earlier internal upper-cone theorem (https://github.com/blakestone-x/math/tree/main/Graph-Theory/FGU-Direct-Triple-Complete-Product-Upper-Cone-Exact-Metric-Dimension-20261225) proves a different regime, explicitly excludes lower cone; its cross-center argument reused for elementary degree constraints below. Direct TruReturing K3×K3×K8 exact upper-cone result https://www.trureturing.org/research/foster-greenwood-uhl-2025-k338-metric-dimension/ credited. Current internal exact ID and lower-cone title searches found only that upper-cone manuscript. Conventional indexed source/author/lower-cone searches found the source and TruReturing prior, not these near-diagonal claims. Complete specialty registry coverage not certified.

## 2. Theorems

For 5≤b≤c in the (unshifted) lower cone 2c<3b, the following hold:
1. For G=K_3×K_b×K_c,
   dim(G) ≥ (15(b+c)−104)/14.
   In particular for b=c=n, dim≥15n/7−52/7, so the gap above 2n is at least n/7−52/7. More generally for b/c in any fixed subinterval (13/15,1] bounded away from 13/15, there is a linear gap above 2c. This lower bound concerns every resolving set, not merely basic landmark systems.
2. For G=K_4×K_b×K_c, if 2c−1>23(c−b)+105, then
   dim(G)=gamma_L(G)=gamma_t^L(G)=2c.
   In particular all sufficiently large b=c=n, and every b/c above 21/23 by a fixed positive margin for c large, have this exact value. An explicit basic landmark construction gives upper bound 2c for all lower-cone triples a=4 with sufficiently large c; the matching lower here is only in the stated near-diagonal regime.

The rest of this manuscript proves these statements, using arbitrary incidence multigraphs for lower bounds and explicit colored components for the upper. For part 1, the displayed threshold 13/15 follows from 15(b+c)>28c.

## 3. Incidence graph and arbitrary-degree constraints

Let W be any resolving set, m=|W|. Form a bipartite multigraph F with b green vertices i and c pink vertices j; landmark (h,i,j) is an edge i–j of blue color h∈[a]. Parallel edges of different colors may occur, but no identical triple, so same-color parallel edges impossible. Fix blue color h. For vertex (h,i,j), its footprint includes all h-colored edges, plus all edges incident with i or j in F_h, obtained by deleting all h-colored edges. Two distinct nonlandmark vertices with the same h are unresolved if their incident-edge unions in F_h agree. This exact reformulation holds because direct product diameter2, and excludes pairs with distance zero to a landmark.

We recall elementary degree constraints for either shore (same argument independently). In a fixed coordinate fiber s, consider its landmarks as cells in the other-coordinate rectangular grid, and every external cross-center (x,y) not itself a landmark cell whose row/column cross covers all cells of that fiber. The external cross-center sets of two distinct fibers must be disjoint: same x,y but differing fiber coordinate would give nonlandmarks with identical footprints. A singleton fiber has external cross-centers all other cells of its row or column. Two singleton fibers cannot occur: if cells coincide, their crosses overlap outside; if share row/column, a third cell on that line is a common external center (dimension≥3); if differ both, an opposite corner is common. An empty fiber's external centers are every cell; any other fiber of size1 or2 has at least one external cross-center (for two cells on same row/column, choose a third on it; for cells differing both, opposite corner). Thus if a shore has an empty vertex, all other degrees there are ≥3, and m≥3(s−1) where s=b or c.

In absence of empty fibers, each shore has at most one degree1 vertex. Define excess E_b=m−2b+1≥0,E_c=m−2c+1≥0. On shore b, sum(d(v)−2)_+≤E_b, so high-degree vertex count≤E_b and total incidence degrees at high-degree vertices≤3E_b. At most one degree1 contributes ≤1. Likewise c shore. Let R0 be all edges meeting a vertex of original degree other than2 (anomalous), counted once even if both endpoints anomalous. Then
R0≤3(E_b+E_c)+2.
Call the remaining edges regular (both original endpoints degree2). They form a graph of maximum degree2 (parallel 2-cycles allowed). All remaining subsequent edge removals concern only regular edges. Throughout, original F and each F_h are fixed; auxiliary deletions merely select a subgraph for counting and do not modify a footprint.

## 4. Three local obstructions

### 4.1 Isolated surviving edges per blue color

For each blue color h let I_h be the set of edges of F_h which are isolated as connected edge components in F_h and whose two endpoints both have ORIGINAL degree2 in F. Each endpoint's one other original edge has color h (possibly parallel). Two distinct such surviving edges are disjoint. There are at most three in I_h: if four or more, fix one e. Only two other edges can have an h-colored cross edge joining an endpoint of e to their opposite endpoint, because e's endpoints each have exactly one other original edge. Choose a different isolated edge f not among those at most two. Taking cross pairs (green(e),pink(f)) and (green(f),pink(e)) with blue coordinate h yields two vertices with exactly the same incident-edge union {e,f} in F_h. Neither cross pair is a landmark of color h by selection, so they are unresolved. This is impossible. Thus |I_h|≤3.

In our counting auxiliary graph remove all edges in all I_h; these are regular, at most 3a of them. Every regular parallel 2-cycle (two different-colored parallel edges, both endpoints degree2) loses both of its edges: each is isolated after deleting the other's color, so belongs to one I_h. This removal must precede the next argument; otherwise a surviving neighbor in a parallel pair could make the alleged witness a landmark.

### 4.2 Adjacent equal-color regular edges force that color rare

Among currently remaining regular edges (after any additional removals if desired), suppose two adjacent edges of the same blue color h share node u. Both original incident edges of u have color h, hence u is isolated in F_h. Their opposite endpoints are distinct (same-color parallel impossible), and both originally degree2. Consider any other remaining regular edge of color h with same-shore endpoint u'≠u. If u' also is isolated in F_h, then choose an opposite-shore vertex v joined to neither u nor u' by an h-colored edge; possible since they have original degree2 and opposite shore size≥5. The pairs (h,u,v),(h,u',v) are both nonlandmarks, identical incident union at v, contradiction.

Otherwise u' has exactly one surviving edge u'v in F_h. Because parallel regular 2-cycles already removed, this surviving edge is not parallel to its remaining regular h-edge. Hence (h,u',v) is not a landmark. If v is not one of u's two original opposite neighbors, then (h,u,v) is also a nonlandmark, with the same reduced incident union (the edge u'v is already incident with v), contradiction. The only exceptions have v equal one of u's two original neighbors, each originally degree2 and already incident with the h-edge from u. Thus each permits at most one exceptional u' with its surviving edge to v. Every such u' has exactly one h-edge. Therefore the total number of currently remaining regular edges of color h is at most four: the two at u plus at most two exceptions.

Whenever such an adjacent equal-color pair exists, remove every currently remaining regular edge of its color. If there are at most three colors available, this removes at most12 edges in total. The process introduces no new adjacency or edge color pattern, so after exhausting such colors no adjacent remaining regular pair has the same color.

### 4.3 Four consecutive distinct regular edges impossible with at most three remaining colors

Consider any path or cycle segment of four distinct consecutive edges in the currently remaining auxiliary graph. Every joining vertex has original degree2 in F, hence these are consecutive there as well. Since at most three colors, some color repeats. Distance1 repeat is prohibited by §4.2. Distance2 gives colors h,x,h, x≠h, and its middle edge is isolated in F_h with both original degree2 endpoints; it belonged to I_h and was removed. Distance3 gives h,x,y,h with x,y≠h. In F_h the middle two edges form an isolated two-edge path with same-shore endpoints of reduced degree1 and opposite-shore common middle node of degree2. The endpoints are distinct and the middle node distinct from the outer opposite vertices; otherwise the original degree2 component would be a parallel 2-cycle, impossible with four distinct consecutive edges. The two pairs of these same-shore endpoints with the common middle node and blue coordinate h are both nonlandmarks: no original parallel h-edge there, because the original adjacent outer edges are distinct along the four-edge path/cycle. Their union is exactly the same two surviving edges, contradiction. Thus no such four-edge segment exists.

All remaining nonempty auxiliary components must consequently be paths of length at most3. Any cycle of length≥4 would supply the forbidden segment, odd cycles impossible bipartite, and 2-cycles removed in §4.1.

## 5. Endpoint charging and a=3 quantitative gap

Assume no empty fibers. Remove R0 anomalous edges, then all isolated survivors I_h, at most9 because a=3, then all remaining regular colors with adjacent equality from §4.2, at most12. Let R1 count regular edges removed, R1≤21. Remaining components paths of length≤3 by §4.3. Each nonempty path has two endpoints originally of degree2; each has one removed incident edge. An anomalous removed edge can contribute at most one such endpoint (at least one original endpoint anomalous), and a regular removed edge at most two. Therefore the number of path components is at most R0/2+R1. Counting edges yields
m ≤ R0+R1+3(R0/2+R1) = (5/2)R0+4R1
  ≤ (5/2)[3(E_b+E_c)+2]+84
  =15m−15(b+c)+104.
Hence m≥[15(b+c)−104]/14.

If a shore has an empty fiber, m≥3(b−1) (since b≤c) and this exceeds the same asserted bound throughout 2c<3b: equivalently 27b+62≥15c, true as b>2c/3. Thus the lower bound applies to arbitrary resolving sets and every asserted triple. No assumptions of pairwise intersection linearity, distribution of blue fiber counts, or no parallel edges. Taking b=c=n gives the stated strict linear gap. This alone rules out both 2c and 2c−1 on a broad family of the source's lower cone.

## 6. a=4: excluding 2c−1 in a broad near-diagonal range

Suppose m=2c−1; smaller m already excluded by the source general lower bound (also follows from pink degree constraint and empty case). Write d=c−b≥0. Under 2c−1>23d+105, an empty fiber on either shore is impossible because m≥3(b−1) would imply c≤3d+2, inconsistent with 2c>23d+106. Hence pink shore has exactly one singleton u and all other degrees exactly2. On green shore E_b=2d, pink E_c=0, so R0≤6d+2.

Remove anomalous edges, and the sets I_h for all four colors, at most12 regular edges. Let h be the blue color of u's unique edge, and v its opposite (green) neighbor. Then u is isolated in F_h. Consider any remaining regular h-edge with pink endpoint u'≠u, of original degree2. If u' is isolated in F_h, choose a green vertex v' not h-adjacent to either u or u' (at most3 forbidden), giving duplicate footprint nonlandmarks. If u' has surviving edge u'v', then the regular parallel case was already removed; the pair (h,u',v') is a nonlandmark, and so is (h,u,v') unless v'=v. Their incident union agrees, contradiction. Thus every such h-edge has a distinct pink endpoint u' whose surviving edge leads to v. There are at most deg_F(v)−1≤2d+1 such incidences, since u already occupies one edge to v and deg_F(v)≤2+E_b if high (trivial if not high). Remove all these remaining regular h-edges. Now at most three colors remain. Apply §4.2, removing at most12 more regular edges, then §4.3. Total regular removals R1≤12+(2d+1)+12=25+2d. The endpoint charging argument gives
m ≤ (5/2)R0+4R1 ≤ (5/2)(6d+2)+4(25+2d)=23d+105.
This contradicts the stated strict assumption. Thus dimension≥2c in this whole near-diagonal range. The proof does not require that the singleton blue color occurs only once or that degree2 blocks are linear; counting bounded exceptions handles all.

## 7. a=4: upper 2c in the lower cone, all large c

Construct a basic landmark system directly on N=2c labels with four blue colors, b green blocks, c pink sticks (no appended triple loop). Green blocks sizes2 and3, counts 3b−2c and2c−2b; second count even. Use local components from complementary lower-cone large-factor theorem:
- paired size2 green blocks on four labels, all four blue distinct, pink matching across;
- paired size3 blocks each colored local [0,1,2], pink matching cyclic derangement, as previously verified; each blue label twice;
- if odd count size2 and at least two size3, mixed C=(0,1), A=(2,0,3), B=(3,1,2) with pink c1–a1,c2–b1,a2–b2,a3–b3. All blocks linear, no bad4 or rainbow 2-2 triangle in these components.
For combining these components inject local labels into least-used distinct global labels, updating equal weights (1 or2), as in companion; load gap ≤2 and large c ensures every blue block poofy.

If only green sticks occur, b=c. For even c pair all 2-blocks as above. For odd c≥3 group three 2-blocks into one green-pink alternating 6-cycle and assign blue labels cyclically around it
0,1,0,2,3,2.
Other 2-blocks can all be paired as above. In this C6 adjacent labels distinct (linearity), no opposite labels at distance3 coincide (excludes bad4), and exactly two pairs at distance2 repeat, one pair of color0 and one of color2. Thus there is exactly one rainbow 2-2 triangle with each of these two blue poofy blocks; everywhere else there are no rainbow triangles. In particular no shark teeth (two disjoint such triangles sharing same poofy block). The C6 component contributes 2,1,2,1 to blue counts; paired C4 each adds one to every blue count. For c large all resulting counts≥3. No plain hex in any case since no blue sticks. For b<c the other mixed/paired constructions already avoid even rainbow triangles, and hence shark teeth. Any forbidden blue-involving short path must stay in a single green/pink component, so no cross-component issue except shark teeth, explicitly excluded.

The exact prior source Theorem2.5 (basic system, weaker than triple loop Theorem2.7) proves this W resolves because it avoids bad4, plain hex, and shark teeth. Count exactly2c. Also total-dominates: each footprint is contained in union of one block each color, whose sizes ≤N/4+2, 3, 2, sum≤N/4+7<N for large c. Thus every vertex has adjacent landmark. Both domination parameters at most2c, and at least metric dimension as in companion. Combined with §6 lower bound yields all three exact values in claimed near-diagonal range, where c automatically large (≥54). No claim that 2c−1 cannot occur farther from the diagonal with a=4.

Independent cold review requested, specifically arbitrary nonbasic lower bounds, parallel-edge removal ordering, endpoint charging, and special C6 upper construction. No public edits or external claims.
