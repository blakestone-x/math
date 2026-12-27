# Proper conflict-free three-colorability is NP-complete on chordal bipartite graphs: exact resolution of Das–Santra Section 8

Independent internal mathematical and source audits passed; external peer review and priority certification pending.  or first-priority claim.

## 1. Exact question and theorem

Gautam K. Das and Kamal Santra, *Proper Conflict-Free Coloring of Undirected Path, Chordal Bipartite, and Strongly Chordal Graphs*, arXiv:2611.08534v1, November 4, 2026, https://arxiv.org/abs/2611.08534 and https://arxiv.org/pdf/2611.08534v1, Section 8 physical/printed page 18, explicitly leaves the complexity of proper conflict-free three-colorability on chordal bipartite graphs open. Theorem 2 handles every fixed palette k>=4; Proposition 4 physical page 8 characterizes k=2 and excludes k=3 when minimum degree is at least two. The construction below uses leaves deliberately, overcoming precisely that remaining case. The current unversioned primary page displayed only v1 on this review date.

A proper conflict-free coloring (PCF) assigns colors to vertices, adjacent vertices having distinct colors, and each nonisolated vertex having a color appearing exactly once among its open neighbors. The palette need not be used in full. A chordal bipartite graph is a finite simple bipartite graph with no induced cycle of length at least six.

**Theorem.** Deciding the existence of a PCF coloring using at most three colors on chordal bipartite graphs is NP-complete. Hardness holds even on a class admitting a supplied PCF four-coloring, with every instance having optimum exactly three or four. The reduction is linear in the input edge-list size, before encoding, with nine output vertices per nonisolated input vertex and nine intergroup edges per input edge plus ten local edges per input vertex.

Combining this theorem with Das–Santra Proposition 4 and Theorem 2 yields the complete fixed-palette complexity dichotomy for chordal bipartite graphs: polynomial for k<=2, and NP-complete for each fixed k>=3. The optimization version is likewise NP-hard even with a one-color gap and explicit feasible four-coloring.

We reduce from the decision version of **efficient domination**, abbreviated ED: a set D of vertices such that each vertex's closed neighborhood contains exactly one member of D. Lu and Tang, *Weighted efficient domination problem on some perfect graphs*, Discrete Applied Mathematics 117(1–3), 163–182 (2002), DOI 10.1016/S0166-218X(01)00184-6, https://doi.org/10.1016/S0166-218X(01)00184-6, prove NP-completeness on chordal bipartite graphs. Their primary abstract confirms chordal bipartite NP-completeness. For the exact existence rather than merely optimization formulation, see Andreas Brandstädt (current arXiv v3), *Finding Efficient Domination for (S_{1,2,5}, S_{3,3,3})-Free Chordal Bipartite Graphs in Polynomial Time*, arXiv:2109.07532, https://arxiv.org/abs/2109.07532, whose primary abstract explicitly defines ED as existence and states it is NP-complete on chordal bipartite graphs. No novelty is claimed for ED hardness, false twin observations, or elementary local witness constraints.

## 2. Construction

Let H=(V,E) be the input chordal bipartite graph. Remove isolated vertices: each must be in any efficient dominating set and has no impact on the remaining graph. If no vertex remains, the answer is yes; output a fixed 3-but-not-2 PCF instance, e.g. P3. Otherwise retain the same notation H for the nonisolated input. Disconnected components are allowed and handled independently; no connected-instance hardness assumed.

For each v in V make nine vertices
  b_v, b'_v, x_v, a_v, y_v, z_v, L^x_v, L^a_v, L^y_v.
The first three form the external cluster S_v={b_v,b'_v,x_v}. For each edge uv in E, add all nine edges between S_u and S_v. There are no other edges between distinct clusters or their private gadgets.

Within each gadget, add exactly these ten edges:
- b_v y_v, b'_v y_v;
- b_v z_v, b'_v z_v, x_v z_v;
- a_v y_v, a_v z_v;
- x_v L^x_v, a_v L^a_v, y_v L^y_v.

In particular, x_v is NOT adjacent to y_v; no edge between b_v and b'_v or x_v. The three L vertices are pendant, only at the superscripted vertex. Let G be this graph.

Bipartition: put b_v,b'_v,x_v,a_v,L^y_v in the same shore as v in H, and y_v,z_v,L^x_v,L^a_v in its opposite shore. Every stated edge crosses. All vertices and edges are distinct. The output has 9|V| vertices and 9|E|+10|V| edges.

The baseline pair b_v,b'_v are independent false twins in G; their neighborhoods consist of every vertex of S_u for u adjacent v, and y_v,z_v. The variable representative x_v has the same external neighborhood but private neighbors z_v,L^x_v. The distinction between y_v,z_v is critical: both touch baseline twins, only z_v touches x_v, and both touch private a_v.

## 3. Chordal bipartite preservation (all induced cycles)

First take the induced graph on the union of S_v only. This is the independent triple blowup of H. An induced cycle of length >=6 cannot contain two distinct vertices of the same cluster: if they have positions in such a cycle, their identical neighbors within this induced graph force them to have the same two cycle neighbors; otherwise one twin is adjacent to a nonconsecutive cycle vertex. A simple induced cycle in which two vertices have the same two neighbors has length four (those four vertices already form a cycle). Thus a longer induced cycle would use at most one vertex per cluster, project injectively to an induced cycle of the same length in H, impossible.

Leaves cannot occur in a cycle. For a fixed gadget v, its internal nonleaf vertices are a_v,y_v,z_v. Together with S_v the graph has only two opposite-shore vertices y_v,z_v, so any cycle contained entirely in this private subgraph has length at most four.

Suppose an induced cycle of length >=6 uses an internal vertex of gadget v and an exterior vertex outside S_v and that gadget. Since private vertices have no edges to the exterior, the cycle must visit at least two distinct vertices of S_v, and some exterior cycle vertex w adjacent to S_v. Every such exterior w belongs to a cluster S_u with uv in E and is adjacent to all three S_v. Inducedness implies that every S_v vertex on this cycle is a cycle neighbor of w, so there are exactly two, say s,t, and the segment s-w-t has length two. The other segment lies within the private gadget (if it left, it would have to pass another S_v, impossible). Any induced path from s to t in the private gadget with no interior S_v has length two: if it uses z_v, the adjacency of z_v to both endpoints forces z_v to be the only interior vertex; if it avoids z_v, the only way to connect distinct endpoints without revisiting S_v or entering a pendant is through y_v alone (a_v has no further nonpendant neighbor when z_v is avoided). Thus that segment has length two as well, contradiction.

For completeness, every induced cycle either uses no private internal vertex (the blowup case), is contained in a single S_v plus gadget (the private case), or uses private internal and exterior vertices for some v (the mixed case just handled). This covers cycles crossing several gadgets too. Therefore G is chordal bipartite.

## 4. Recovering efficient domination from any PCF three-coloring

Consider a connected component of H and its output, working with colors 1,2,3. Since v is nonisolated, any baseline twin has degree >=2 (indeed >=5).

**Same baseline per cluster.** If b_v,b'_v had different colors, every neighbor of the pair would be forced to use the sole third color by properness. Their entire common neighborhood, of cardinality >=2, would be monochromatic; no color would occur once. Thus they have the same color B(v).

**Consistent two-color baseline.** For any v and distinct neighbors u,w of v in H, the colors B(u),B(w) must be equal. Otherwise their different colors each appear at least twice in the neighborhood of b_v, violating PCF, since a proper three-coloring uses at most two neighbor colors there. Along every edge uv, baseline colors B(u) != B(v) by properness of the complete intercluster join. The equalities along length-two walks imply, by connectivity and bipartiteness, that all baseline colors on a fixed shore agree. Relabel independently in each connected component so the two baseline colors are 1 and 2, leaving color 3 as the distinguished signal. Write B(v)=s and opposite baseline T(v)=t, where {s,t}={1,2}. Properness of x_v against neighboring baseline twins forces x_v in {s,3}; properness of y_v,z_v against b_v forces both in {t,3}. Every external baseline neighbor of b_v has color t, with at least two occurrences because v has at least one neighbor in H. Consequently the only possible witness color of b_v is 3, and its total multiplicity must be exactly one. Its only possibly third-colored neighbors are the variable representatives x_u for u adjacent v, and the private y_v,z_v.

**The z vertex is a fixed opposite-baseline color.** Suppose c(z_v)=3. The baseline witness count then forces c(y_v)=t, and properness along z_v x_v forces c(x_v)=s (as x_v in {s,3}). Also a_v is adjacent to both y_v and z_v so c(a_v)=s. All four neighbors b_v,b'_v,x_v,a_v of z_v now have color s, which is forbidden by PCF. Therefore c(z_v)=t.

**Local equivalence.** At z_v the two baseline twins have color s already repeated twice, and x_v,a_v must each have color s or 3 (properness against z_v). Hence its PCF requirement forces exactly one of x_v,a_v to use color 3. If y_v uses color 3, then a_v cannot use color 3 (adjacent to y_v), so x_v uses color 3. Conversely, if x_v is 3, no neighbor x_u of x_v over H can be 3, by properness. The baseline twin is witnessed only by a unique 3 among its neighboring x_u,y_v,z_v, and z_v=t, so y_v must be 3.

It follows that c(y_v)=3 if and only if c(x_v)=3. Define the selected set D to be the logical vertices with x_v color 3 (using the componentwise baseline relabeling). The baseline witness multiplicity condition is now exactly
  1_{v∈D} + sum_{u adjacent v} 1_{u∈D} = 1
for every v. Thus D is an efficient dominating set of H. Reinstate all deleted isolated vertices to produce one in the original input.

This reasoning uses all three colors only as an available palette: if a 2-color coloring existed, it would still fall under the same proof, but degree of baseline twins excludes it. Pendants on x_v,a_v,y_v do not enter any of the key baseline and z constraints; the soundness argument does not assume any colors on pendants.

## 5. Constructing a PCF three-coloring from any efficient dominating set

Conversely let D be an efficient dominating set of H. In particular, D is independent: neighboring selected vertices would both lie in a selected vertex's closed neighborhood. At v, write s for its assigned baseline shore color, t for the other baseline color in {1,2}. Give b_v,b'_v color s and z_v color t.

Use the following complete table for all remaining vertices:
                  v in D          v not in D
 x_v                 3                 s
 a_v                 s                 3
 y_v                 3                 t
 L^x_v               s                 t
 L^a_v               t                 s
 L^y_v               t                 s

Check every edge: intercluster baseline colors are different; a variable of signal color 3 never meets another signal variable since D is independent; all mixed baseline/variable edges are proper; each listed private edge connects different colors in both columns. Pendants have colors differing from parents.

Check all witnesses:
- Baseline twins see t at least twice, z_v=t, and exactly one color 3 among their external flag neighbors and y_v because the closed-neighborhood ED count is one.
- z_v sees baseline s twice and exactly one signal among x_v,a_v.
- For x_v selected, all external neighbors and z_v use t, but L^x_v is uniquely color s. For x_v not selected, exactly one neighboring flag x_u is 3 from ED; all other external neighbors, z_v and L^x_v use t, so that flag is its witness.
- If v selected, a_v sees y_v=3 uniquely, while z_v and L^a_v are t; y_v sees its pendant t uniquely, while baseline twins and a_v are s.
- If v not selected, a_v sees its pendant s uniquely, while y_v and z_v are t; y_v sees a_v=3 uniquely, while baseline twins and L^y_v are s.
- Each pendant is witnessed by its sole neighbor.

This proves existence in the other direction without any further conditions on degrees or H.

## 6. Explicit universal four-coloring and complexity

Every graph produced from a nonempty H admits a PCF four-coloring even if H has no ED. Give b_v,b'_v,x_v color s, z_v color t, y_v color 3, a_v color 4. Give L^x_v color 3, L^a_v color s, L^y_v color s. Every edge is proper. Baseline twins see y_v=3 uniquely; z_v and y_v see a_v=4 uniquely; x_v sees its pendant color 3 uniquely; a_v sees y_v=3, z_v=t, L^a_v=s all distinct, and every pendant sees its sole neighbor. Thus this is an explicitly available coloring independent of the input decision. No produced nonempty graph has a PCF two-coloring: a vertex of degree at least two in a proper two-coloring sees only one other color with multiplicity at least two. The exceptional all-isolated case P3 also has exact optimum 3 and easily supplied four-palette coloring.

Therefore the exact optima in our reduction are three on yes-instances and four on no-instances. Membership in NP follows from a color assignment with edge checks and counting colors in open neighborhoods. Chordal bipartite graphs themselves can be recognized in polynomial time; for promise input this is not necessary. For completeness a polynomial hole check is given below, so the restricted language (not solely the promise problem) has NP membership. ED is NP-complete by the cited Lu–Tang decision source. The graph construction has linear size, and supplies its bipartition and four-coloring if desired. The full fixed-k classification stated in Section 1 follows.

## 7. Exact finite diagnostic, not a dependency of proof

Standalone JavaScript checker: [check-small.js](check-small.js)
 2903 bytes, SHA256 3c512938c7383dfa7868e63945371db737e3d73728a33e091b3319c499d8caed.

It exhaustively visits every labelled bipartite base on shore sizes (1,1),(1,2),(1,3),(2,2),(2,3),(3,3), rejects bases with induced holes length>=6, independently enumerates all base vertex subsets for ED, constructs actual gadget graph after deleting isolates, then solves actual output PCF3 via complete finite search with exact support propagation. Each closed-neighborhood valid-tuple relation consists of own color and the two other colors with precisely one minority (all choices included); degree one is simply properness. At each search node remove unsupported domain colors from these explicit relations, and if not fixed, split over remaining domain colors. This is exhaustive and not relying on any analytic gadget implication. Fixing the first output color is harmless by global color permutation symmetry. Any returned solution is independently checked against actual adjacency and unique-neighbor counts. Empty output in all-isolates diagnostic is treated as valid; the actual complexity transformation may instead output P3 as above.

The checker also tests original and constructed graphs for chordal bipartiteness by direct polynomial induced-hole criterion: for each vertex v and distinct neighbors x,y, remove v, all other neighbors of v, and every common neighbor of x,y (excluding x,y themselves, which in bipartite graph are nonadjacent). If a path from x to y remains, its shortest version has length at least four (since all common neighbors were deleted and x,y same shore); adding the two edges through v forms an induced cycle of length >=6. Conversely any such hole through v yields a remaining path between its two cycle neighbors: no interior vertex is another neighbor of v or a common neighbor of x,y because the hole has no chords and length>=6. Thus exact equivalence. Search is BFS with edge adjacency.

Author and fresh root replay output (same code, local trailing newline only):
  {"cases":600,"yes":465,"no":135,"iso":306,"nodes":29201,"broken":[]}
All 600 accepted base graphs matched actual PCF3 feasibility, all 600 output chordal-bipartite checks passed, 306 cases included isolates, 135 were negative. This is diagnostic support, not proof dependency or Lean certification.

## 8. Source and priority

Direct original primary source latest arXiv:2611.08534, v1 Nov4 2026 §8 physical page 18, precisely asks the target. It specifically distinguishes larger k and no-minimum-degree2. Earlier general bipartite NP-hardness Ahn–Im–Oum arXiv:2208.08330 (published Discrete Applied Mathematics 377 (2025), 10–17, DOI10.1016/j.dam.2025.06.026) and perfect-elimination bipartite Pradhan–Sharma arXiv:2608.10874 are explicitly prior; they do not establish the chordal bipartite case, as Das–Santra §4 notes their constructions retain induced cycles length at least six. Lu–Tang old ED hardness is the reduction basis and entirely credited. Das–Santra already proves all k>=4, so only missing k=3 is a new candidate here. No strongly chordal, general interval, or FPT separator complexity claim.

Exact source ID, author name and target phrase searches on public indexed literature, GitHub math code, current arXiv author listing and specialist registry indexed pages did not locate an exact overlapping proof. The user's live repository exact query for proper conflict-free coloring chordal bipartite returned no results; code and registry coverage can lag. Current-source priority remains provisional; no first claim, external acceptance, or formal proof label.  or external contact. 
