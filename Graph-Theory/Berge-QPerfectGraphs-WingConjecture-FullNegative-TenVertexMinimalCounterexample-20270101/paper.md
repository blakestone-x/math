# Crossing chords obstruct the wing characterization of 2-perfect graphs

**1 January 2027.** Exact negative answer to the open question on p. 74 of Claude Berge's *The q-perfect graphs. Part I: The case q=2* (1991 conference, published 1992). The source's broad classification problem remains separate.

## Abstract

We construct a ten-vertex connected, planar, 2-connected perfect graph of maximum degree five which is minimally non-2-perfect but contains no fully winged odd cycle without crossing chords. Its independence–clique-cover gap is exactly one: α₂=7 and θ₂=8. The result disproves Berge's specific 1992 conjectural necessary condition, not the entire classification question. The counterexample is a pentagon with two crossing chords and five private degree-two vertices attached to its five original edges. An elementary argument excludes every possible configuration; an exact 1024-subset diagnostic additionally checks vertex-minimality.

## 1. Historical question and definitions

For a finite simple graph G, let α₂(G) be the greatest order of an induced bipartite subgraph. Let θ₂(G) be the minimum of Σ min(2,|C|) over clique partitions C of its vertex set. This equals the definition with clique covers, since one can remove overlaps without increasing the sum. A graph is 2-perfect if equality holds in every induced subgraph. This terminology and the inequality α₂≤θ₂ are due to Lovász and Berge.

The actual [Berge Part I PDF](https://korandi.org/docs/misc/setsgraphsnumbers/setsgraphsnumbers03.pdf), printed p. 74, under “Open Problem,” asks whether a perfect graph that is not 2-perfect must contain a particular configuration. The proposed configuration is an odd simple cycle inducing a perfect graph and admitting no crossing chords, with a wing attached to each side. A wing of a cycle edge ab is a third vertex c outside the entire cycle adjacent to both a and b. The source does not require the wing vertices to be distinct, or require that they have no other adjacencies. We impose neither extra restriction. Two chords cross if their four distinct endpoints alternate in the circular order around the cycle; see the source's definition on p. 70. The final question on p. 74 explicitly asks whether this configuration is necessary for non-2-perfection among perfect graphs.

The “no crossing chords” condition refers to the edges induced by the cycle vertices, not a subgraph obtained by arbitrarily deleting chords. This is exactly the source's stated condition, which also specifies that the cycle induces a perfect graph. The graph itself is perfect in our counterexample, so the perfect-induced-graph qualification is automatic for every cycle considered.

Berge's Theorem 3 (p. 73) gives a useful equivalent formulation in the special case of clique number three and no induced odd cycle of length at least five: equality holds precisely when the minimum vertex transversal of all triangles equals the maximum packing of vertex-disjoint triangles. We directly prove the required gap below and do not claim this lemma as new.

## 2. Exact ten-vertex counterexample

Use central vertices 0,1,2,3,4, with indices taken modulo five. Include the five edges i(i+1) of the original pentagon and the extra chords 02 and 13. For each i=0,...,4 add a vertex w_i, adjacent exactly to i and i+1. There are no other edges or vertices. In particular, there are seven central edges and ten wing edges, 17 edges total.

The original source's Figure 3, graph G′, visibly has the same pentagon-with-private-wings construction and one central chord, giving the same gap. Our graph is its close modification by adding a second crossing central chord. We explicitly credit the displayed antecedent; the new point is that this extra chord destroys all allowed wing configurations without closing the gap.

![The pentagon and its five wings, with crossing chords shown in contrasting colors. This drawing exhibits the chord ordering; it is not a planar embedding.](wing.png){width=40%}

Call the graph G. The central graph is perfect: it is a five-vertex graph other than C5, hence has no odd hole or odd antihole, so the Strong Perfect Graph Theorem applies. This particular five-vertex fact can also be checked without that theorem: any triangle-free induced subgraph has no odd cycle (an odd cycle in at most five vertices with no triangle would have to be an induced C5), so it is bipartite; the central graph has a proper three-coloring, for example colors 1,2,3,1,2 on vertices 0,1,2,3,4, with only 0 and3 sharing color1 and 1 and4 sharing color2, neither pair adjacent. Any induced subgraph containing a triangle therefore has χ=ω=3. This proves perfection directly. Each w_i is simplicial at insertion, its two neighbors being adjacent. Adding a simplicial vertex preserves perfection: in any induced subgraph containing it, the neighbor clique uses distinct colors; the coloring can be extended to the simplicial vertex with at most the clique number of that induced subgraph. Hence G is perfect.

No clique of G has size four. A clique containing a w_i has size at most three (its degree is two). Among the central vertices, the only triangles are 012 and 123, so no four-clique exists. These two triangles follow immediately by listing edges of the pentagon and its two chords.

The graph is planar (place chords 02 and 13 on opposite sides of the initial drawn pentagon, then put each w_i sufficiently near the interior of its edge i(i+1) on either adjacent face). It is 2-connected since the central pentagon is 2-connected, adding edges preserves this, and adding a vertex with two distinct neighbors in a 2-connected graph preserves 2-connectivity. The central degrees are 5,5,5,5,4 and the outside degrees two.

## 3. Exact min–max gap

The graph has exactly seven triangles: five wing triangles {i,i+1,w_i} and the two central triangles 012,123. Any induced bipartite subgraph omits a set meeting every wing triangle. Each central vertex is in exactly two wing triangles, each w_i in one. At least three removed vertices are required to hit all five wing triangles. Thus α₂≤7. Removing 0,2,4 leaves central vertices 1 and3 with their mutual edge 13 and private vertices w_i each of which is either isolated or adjacent to just one of the central vertices. This graph is bipartite, so α₂=7.

Since the clique number is three, a clique partition saves one from the singleton baseline of ten per triangle, and saves nothing with singleton or edge classes. Every triangle contains at least two central vertices, so at most two disjoint triangles exist. The triangles {0,1,w_0} and {2,3,w_2} attain two. Consequently θ₂=10−2=8. In particular G is not 2-perfect.

## 4. Exclusion of every proposed wing configuration

Let μ be an odd simple cycle in G, and suppose each side has a wing outside μ.

First μ cannot contain any w_i. Its degree in G is two, so both central neighbors i and i+1 are on μ. The cycle edge i w_i then has no common neighbor outside μ: any neighbor of w_i other than i is the already-used vertex i+1. This contradicts the wing assumption.

Thus μ lies entirely among the five central vertices. Its length is three or five. A triangle μ is either 012 or 123, because these are the only central triangles. In the first, the edge 02 has exactly one common neighbor in G, namely 1; in the second, the edge 13 has exactly one common neighbor, namely 2. These neighbors lie on μ, so the corresponding edge cannot have a wing.

If μ has length five, all central vertices lie on μ. Any added chord used as a cycle edge has no common neighbor outside μ: the unique common neighbor of 02 or 13 is central. Therefore every edge of a fully winged central 5-cycle must be one of the original pentagon edges. This forces the original pentagon up to rotation and reversal. But its chords 02 and 13 cross, since 0,1,2,3 occur in that circular order. The source requires no crossing chords. This final cycle is excluded too.

There are no further odd cycles. The graph is perfect, is not 2-perfect, and contains no configuration of the precise type required by Berge. Hence the answer to the p. 74 question is no.

## 5. Exact finite minimality certificate (optional strengthening)

For completeness, the following standalone JavaScript enumerates all vertex subsets, computing α₂ as the largest bipartite induced subgraph and θ₂ by dynamic programming over clique partitions. It checks that the only subset with inequality is the entire graph. Thus every proper induced subgraph is 2-perfect; G itself is vertex-minimal non-2-perfect. The analytic disproof in §§2–4 does not rely on this computation.

Let m be a vertex mask. The recurrence for α₂ takes |m| if the mask is bipartite, otherwise the maximum of α₂(m−{v}) over its vertices. Taking the least vertex b of m, every clique partition has exactly one part c containing b; enumerate all clique submasks c containing b and minimize min(2,|c|)+θ₂(m−c). Both recurrences use strictly smaller masks. Bipartiteness is tested by exhaustive breadth-first two-coloring over all connected components. Clique testing examines all pairs through exact adjacency masks. The empty mask has both values zero.

The computed adjacency bit rows, in order 0,...,4,w_0,...,w_4, are [566,109,203,406,777,3,6,12,24,17]. Exactly one failure occurs: [1023,10,7,8]. There are no other failures among the 1024 masks. This is minimality under vertex deletion, not a claim that ten is globally the least counterexample order.

## 6. Scope and related work

The negative result concerns the literal no-crossing-chords wing condition in Berge's source. If that condition is removed, our graph has a fully winged original pentagon, as its construction makes explicit; it says nothing against a weakened conjecture merely requiring some fully winged odd cycle. It also does not settle the characterization of all 2-perfect graphs, which was separately asked in the 1993 perfect-graphs workshop list (Chvátal, Problem 8.1).

Related work on q-perfect graphs, split box-perfect graphs and weighted co-site graph imperfection should not be conflated with this specific necessary-condition question. Gerke and McDiarmid's *Graph imperfection with a co-site constraint* (2004), §5, constructs a broad class of minimal non-2-perfect outerplanar graphs by wing attachments using a central odd Hamilton cycle without crossing chords, a different family and different weighted polyhedral definition. Our graph uses crossing chords deliberately to destroy the necessary configuration. Berge p. 74 already gives several non-2-perfect winged examples, including the Hajós graph. The novelty scope is the absence of the prescribed configuration, not the construction technique of attaching private triangles to a cycle.

Current direct exact queries for Berge, 2-perfect, wing, and crossing chords returned the actual 1992 problem, not a matching refutation. The fresh independent priority screen found no exact match in the WRS 14,045-record catalogue or the current versioned AI research index (5,277 records); broad historical/current queries found the original question and the adjacent antecedents explicitly credited above. We do not make an absolute bibliographic priority claim.

## References
[1] C. Berge, *The q-perfect graphs. Part I: The case q=2*, in Sets, Graphs and Numbers, Colloquia Mathematica Societatis János Bolyai 60 (1992), pp. 67–75, particularly pp. 70, 73–74. Actual PDF https://korandi.org/docs/misc/setsgraphsnumbers/setsgraphsnumbers03.pdf .
[2] L. Lovász, *Perfect graphs*, in Selected Topics in Graph Theory II, Academic Press (1983), pp. 55–87. The original q-perfect concept, credited directly by [1].
[3] V. Chvátal, *Perfect Problems*, 1993 workshop list, maintained 2000–2006, §8 Problem 8.1. https://users.encs.concordia.ca/~chvatal/perfect/problems.html .
[4] S. Gerke and C. McDiarmid, *Graph imperfection with a co-site constraint*, SIAM Journal on Discrete Mathematics 17(3) (2004), 403–425, §5, DOI [10.1137/S0895480102402514](https://doi.org/10.1137/S0895480102402514). Distinct weighted co-site condition and adjacent outerplanar construction.

Independent audit: discovery cold HARD exact 11,296-byte mathematical version, including a fresh independently implemented all-1024 subset calculation confirming sole failure (1023,10,7,8). Editorial only corrected Gerke–McDiarmid publication year/DOI and named the diagnostic. No mathematical edits.

Source screenshot verification: actual scan pp. 70 and 74 independently viewed at final stage; p. 70 defines alternating endpoints, and Figure 3 G′ is a winged pentagon with one chord. This close modification is explicitly credited above.

Root independent mathematical audit: HARD, exact 12,356-byte version. Prior independent source gate: GREEN, WRS 14,045 raw records and current AI research index 5,277, actual original and current search verified; no matching counterexample. Independent exact finite checker replay passed by author-side and discovery implementations. Final repository tree screening at commit 206687d1a4d037945d0537e1b709ea63279851c2 found no matching existing packet. No mathematical changes from audited version.

