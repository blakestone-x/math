# Planar colouring-reconfiguration counterexamples at the connectivity threshold for every maximum degree at least ten
Internally audited proof, 28 December 2026. Independent mathematical/source review and director reconstruction passed. External peer review and priority remain open. Pure graph theory. No full general planar exact stability-threshold claim.

## Primary and prior

Wouter Cames van Batenburg, *The stability threshold for colouring reconfiguration*, arXiv:2612.41364v1 (24 Dec 2026), https://arxiv.org/html/2612.41364, §6 explicitly asks stability threshold of planar graphs with maximum degree Δ; source Theorem1 gives unrestricted exact max(Δ+2,2Δ−1), and Theorem2 gives unrestricted Δ-regular perfect-matching counterexamples to n+μ at each k below stable threshold down to Δ+2. Its permutation construction is triangle-free/2-degenerate at top threshold, but not shown planar. The new result here is a planar counterexample for each Δ≥10 at k=Δ+2, and consequently exact stability threshold for a structural planar subclass and the constructed individual graphs.

Mandatory earlier close prior: same author, *Large diameter for (Δ+2)-colouring reconfiguration*, arXiv:2611.17022v1 (12 Nov 2026), https://arxiv.org/html/2611.17022, §8 explicitly asks graph classes including (outer)planar for which diam R_k=n+μ for all k≥Δ+2. Prior Theorem3 and its §2 Claims1–2 construct once-subdivided doubled complete graphs, with 2t colors, max degree2t−2 and lower bound n+3μ/2−2. We adapt exactly that previous mechanism to a 12-vertex planar icosahedral base carrying a locally bijective six-color labelling, and an analytical induced-dissociation bound giving strict obstruction. For Δ≥8 source complete-base counterexamples require nonplanar K_t, so do not give our statement. Prior Theorem5 provides precisely diam R_k=n+μ for every bipartite graph with one side degree≤2 once k≥Δ+3; we adopt verbatim as upper theorem, not new. Prior Theorem17/Prop5 of Cambie–Cames van Batenburg–Cranston arXiv2204.07928 gives stronger exact tree distances at k≥Δ+2; no new tree claim.

Exact repo connector search both IDs 2612.41364,2611.17022 zero; broad author search only unrelated geodesic balls at main8468cb97a1b18083b6928e562f1215de4b552eaf. Direct current exact title/author, icosahedron-recolouring, planar stability and indexed Hexagon, WRS, LTS, certXiv, AIProofWatch, Diderot searches yielded original prior papers but no matching planar proof. GEWU math-orp-2508 repeats older unrestricted list/correspondence conjectures only (not this planar statement). Priority provisional, no external acceptance claim.

## Theorem
For every integer Δ≥10 there exists a connected simple planar bipartite 2-degenerate graph G_Δ with
  max degree Δ, n=12Δ−48, μ(G)=12,
  diam R_(Δ+2)(G)≥n+13>n+μ.
One side of its bipartition has degrees only 1 or 2. In particular its exact individual stability threshold k(G)=Δ+3 by the earlier author's Theorem5. More broadly for every Δ≥10 the stability threshold of the class of planar bipartite graphs of maximum degree at most Δ with one side of degree at most two is exactly Δ+3. The same holds if maximum degree exactly Δ or if restrict to connected graphs. For all planar graphs the source question receives lower bound k_planar,Δ≥Δ+3, but the full exact value between this and 2Δ−1 remains open here. This is a strict negative answer to the earlier proposed planar class equality at k=Δ+2. For arbitrary disjoint unions of our witnesses the excess is at least one per component, by componentwise additivity of recolouring distances, and hence linear n for fixed Δ. No regularity/perfect-matching or connected asymptotic family claim.

## 1. Explicit planar base H

Use vertices T,D and A_i,B_i for i modulo5. Edges T A_i, D B_i, A_i A_(i+1), B_i B_(i+1), A_i B_i and A_i B_(i−1). This is the icosahedron graph, simple 5-regular on 12 vertices and 30 edges. Planarity can be seen directly: draw the two cyclic rings as nested pentagons in the same cyclic order with angular half-step offset, draw cross edges as annular triangulation, then cone to T inside innermost face and D in the exterior face (on sphere). All edges meet only at prescribed vertices; alternatively the described annular cellulation is an explicit planar embedding.

Label all H vertices by numbers ℓ∈{0,1,2,3,4,5}: ℓ(T)=ℓ(D)=5, ℓ(A_i)=i, ℓ(B_i)=i+3 mod5. Each vertex has exactly one neighbour of every DIFFERENT label. Indeed T,D see all five cyclic labels; A_i sees labels i−1,i+1,i+3,i+2,5, and B_i sees the two B cyclic neighbors i+2,i+4 and two A neighbors i,i+1 plus5, all other labels from its own i+3. Hence vertices with same label nonadjacent. This locally bijective six-label graph homomorphism to K6 is the property needed, not an injective labeling of all 12 vertices.

We need simple exact inequality for every S⊆V(H):
  3|S|−2 e_H(S)≤10.                           (1)
Proof by deletion: if some v∈S has at least two neighbors in S, deleting v changes objective by −3+2deg_S(v)≥1. Thus an optimal S induces maximum degree≤1. For independent S, |S|≤3: the nonneighbors of T are D and the B five-cycle, with D adjacent to all B vertices, so independent set containing T has at most1+2=3. For A_0 the nonneighbors are A_2,A_3,B_1,B_2,B_3,D; induced subgraph consists of 5-cycle B_1,A_2,A_3,B_3,D,B_1 and hub B_2 adjacent to all five. Thus same bound for A_0. Rotations i→i+j and exchanging T↔D,A_i↔B_(-i),B_i↔A_(-i) are automorphisms covering other vertex cases.

If S contains an edge uv, its other vertices have no adjacency to either u,v. For each edge, common outside set V(H)\(N[u]∪N[v]) induces K4 minus an edge. It suffices to check T A_0, A_0 A_1, A_0 B_0 because rotations and ring exchange preserve types, and reflection A_i→A_(-i),B_i→B_(-i−1) interchanges cross types. Outside sets respectively:
 - B_1,B_2,B_3,D, five edges, only missing B_1B_3;
 - A_3,B_2,B_3,D, five edges, only missing A_3D;
 - A_2,A_3,B_2,B_3, five edges, only missing A_2B_3.
Every 3-vertex subset of K4−e contains ≥2 edges and hence a vertex of degree≥2. Thus dissociation S containing an edge has at most two other vertices, |S|≤4, and objective≤3·4−2=10. Independent case≤9. Equality is attained by e.g. T,A_0,B_1,B_3, which induces only T A_0. No finite-check assumption needed. Exact 4096-subset independent sanity run found minima e_H(S) by size s=0..12: [0,0,0,0,1,3,5,8,11,15,20,25,30], consistent with (1).

## 2. Construction and proper endpoint colorings

Let X={x_v:v∈V(H)}. For every ordered adjacent pair (v,w) in H add distinct vertex y_vw, adjacent exactly to x_v and x_w. Thus every H edge replaced by a doubled pair of length-two subdivided edges, which is planar by drawing parallel arcs alongside each original edge then subdividing each. For Δ≥10 introduce extra color names c_1,...,c_(Δ−10); for every v and every such color c add private leaf z_vc attached to x_v. No extra vertices for Δ=10. This is connected simple planar bipartite with shores X and the y,z vertices. The latter have degree2 or1; each x_v has ten distinct y-neighbors and Δ−10 private leaves, hence degree Δ. Remove entire low-degree shore then X is independent, so degeneracy≤2. Vertex count n=12+2·30+12(Δ−10)=12Δ−48. X vertex cover gives μ≤12, and choosing for every v any y_vw with outgoing ordered first endpoint v gives matching x_v−y_vw, all distinct, so μ=12.

Palette k=Δ+2 consists of 12 distinct colors a_0,...,a_5,b_0,...,b_5 and Δ−10 extra c's. In notation i=ℓ(v), j=ℓ(w), set initial α and target β:
 x_v: a_i → b_i,
 y_vw: b_i → a_j,
 z_vc: c → a_i.
These are both proper since every edge links X to low shore, a,b,c are disjoint color sets, and the labels on x_v,x_w differ (not needed for properness but needed in witness logic). Every vertex changes color; no starting/target coincidence.

A graph with k≥Δ+2 has connected R_k, standard source. Fix any recolouring sequence α→β (at each step one vertex only). Let r be total number of recolourings beyond first at each vertex. Write X_1,X_2,X_3 for x vertices changed exactly once, exactly twice, at least three times. Let y be number of repeated (at least twice recoloured) vertices on low shore, including private leaves. Then
     r≥|X_2|+2|X_3|+y.                      (2)

## 3. Two necessary repetition facts (prior mechanism + palette extension)

**A.** If x_v changes twice, at least one of its low-shore neighbors repeats. Write its two moves a_i→t→b_i. Intermediate t is distinct from these endpoints. If t=b_j for j≠i, choose unique neighbor w of H with ℓ(w)=j. Vertex y_wv starts b_j and ends a_i and must leave b_j before x_v first move; cannot go directly to a_i while x_v still a_i. So repeated. If t=a_j, choose y_vw starting b_i ending a_j. If its only move were direct, it cannot be before x_v receives a_j or during x_v holds a_j (would conflict), nor after x_v receives b_i (then it still has b_i and blocks that move). Thus repeats. If t=c extra color, private z_vc starts c ends a_i. Must leave c before x_v first move, cannot go directly to a_i while x_v stays a_i, again repeated. This is exactly prior Claim1 applied locally, extended with one leaf per added color, so all Δ≥10 handled.

**B.** If x_v,x_w both single and adjacent in H, at least one of y_vw,y_wv repeats. Otherwise each y also single, so order of unique moves must satisfy x_w before y_vw before x_v (y_vw cannot take a_j before x_w leaves a_j, x_v cannot take b_i before y_vw leaves b_i). Reverse ordered arc forces x_v before y_wv before x_w, contradiction. Prior Claim2 applied to each actual H edge.

The e_H(X_1) repeated neighbors forced by B are distinct among edges and have both endpoints in X_1. They cannot witness A at any x∈X_2. The latter need at least |X_2|/2 repeated neighbors since each low-shore vertex adjacent to ≤2 x's. So y≥e_H(X_1)+|X_2|/2. Using (2), and writing s=|X_1|, t=|X_3|, |X_2|=12−s−t, gives
     r≥(3/2)(12−s−t)+2t+e_H(X_1)
      =18−(3/2)s+e_H(X_1)+t/2
      ≥13+t/2
by (1). Consequently distance α→β≥n+13, strictly larger than n+μ. Every parameter, including Δ=10 and no extra colors, satisfies proof.

## 4. Exact subclass threshold (prior upper)
The previous Nov2026 paper Theorem5 establishes that for any bipartite graph with one part degree≤2, diam R_k=n+μ whenever k≥Δ(G)+3. Our constructed graphs meet that structural assumption, so their individual thresholds exactly Δ+3 (failure at Δ+2, equality for all larger k). For all such planar graphs max degree≤Δ, same upper holds, and individual witness hits it for each Δ≥10. Thus class threshold exactly Δ+3, strict increase above naive connectivity threshold, with no claim that all planar graphs have same upper or that individual graphs always require it. No small Δ4–9 counterexample asserted. This is a direct answer to source structural-class question and lower part of its planar general question; novelty in the planar base plus dissociation proof, not unrestricted counterexample/prior upper. No assertion of external mathematical acceptance.