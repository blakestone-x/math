# Halfspace separation is NP-complete for directed path convexities even on depth-two bipartite DAGs with Carathéodory number two

Independent internal mathematical and source audits passed; external priority provisional. This is a natural directed-graph counterpart of the Elaroussi–Nourine–Vilmin (ENV) Open Problem 34; no undirected-graph hardness is asserted. Together with the separate triangle-path undirected polynomial algorithm and abstract finite closure hardness, this distinguishes three genuinely different settings.

## 1. Established convexity and primary provenance

ENV, Half-Space Separation in Monophonic Convexity, MFCS2024 DOI10.4230/LIPIcs.MFCS.2024.51, physical p15 Open Problem34, https://drops.dagstuhl.de/storage/00lipics/lipics-vol306-mfcs2024/LIPIcs.MFCS.2024.51/LIPIcs.MFCS.2024.51.pdf#page=15, asks about hardness for a natural graph convexity of Carathéodory number two. The paper studies ordinary undirected graphs. The result below concerns oriented graphs only, so is a positive hardness example for a natural directed-graph interpretation, not a literal answer assuming undirected graphs.

The directed two-path and induced/shortest two-path convexities are established models, not invented for this reduction. The recent primary Júlio Araújo, Mitre C. Dourado, Marisa Gutierrez, Fabio Protti and Silvia Tondato, Convex geometries and directed paths on three vertices, arXiv2606.24707v1 (23 Jun 2026), https://arxiv.org/pdf/2606.24707, physical p3 definitions and Proposition1/2, p4 Theorem3, gives characterization of directed-P3 convex geometries. That recognition problem and the convex geometry status of our DAGs are prior; halfspace separation is distinct. Also Júlio Araújo, Ana Karolinna Maia, Thiago Marcilon, Nicolas Nisse and Rudini M. Sampaio, The Monophonic Directed Convexities, arXiv2611.14191v1 (10 Nov 2026), https://arxiv.org/abs/2611.14191, introduces directed monophonic and strong monophonic convexities and proves hull-number hardness in DAGs. No claim of new hull-number hardness. The present graph instances make all these path convexities coincide exactly, and prove seeded halfspace separation NP-complete. A conventional exact source/directed halfspace/convexity search located these distinct prior works and no exact halfspace theorem. The full primary PDFs' indexed text did not return any halfspace matches. Comprehensive priority not established.

## 2. Three-layer directed model and its hull

Take a finite oriented graph with disjoint layers L,Q,R and arcs exclusively L→Q and Q→R. Its underlying undirected graph is bipartite with layers Q and L∪R. Every directed path has length at most two, and every two-edge directed path is induced and shortest for its endpoints, since there is no L→R arc. Therefore the following convexities all coincide on this class: directed all-path, directed geodesic, directed P3, directed induced P3*, and the directed monophonic and strong monophonic variants of arXiv2611.14191 (minimal and chordless directed paths respectively). In any of them S is convex exactly when every q∈Q with an in-neighbor and an out-neighbor in S belongs to S. All vertices in L∪R are never internal points of directed paths.

Consequently the hull is the one-step rule closure adding exactly those q with both types of neighbor in S. It is extensive, monotone, and idempotent since no newly added q creates another applicable premise. It has Carathéodory number at most two, exactly two if the graph has at least one two-edge directed path, since q lies in the hull of its two distinct endpoints but in neither singleton hull. It is a convex geometry: the only newly added point after adjoining another point to a closed set is a middle vertex, and the triggering point must lie in an outside layer, which can never be generated when the middle vertex is instead adjoined. The same depth-one reasoning gives join-hull commutativity. These properties agree with the earlier general directed-geometry characterization already credited.

Halfspace separation asks for a binary vertex coloring with specified seeds of each color such that each color class is convex. As a certificate all two-edge paths can be checked in polynomial time; on the degree-two middle vertices used below this is linear in the graph size.

## 3. The four-endpoint relation

Create a fresh middle vertex q with exactly two distinct in-neighbors x,y∈L and exactly two distinct out-neighbors z,w∈R. Its four directed two-edge paths require q to have the same color as their endpoints whenever that endpoint pair is monochromatic. A choice of q's color is possible if and only if these requirements do not simultaneously demand 0 and 1.

The demands for 0 occur precisely when at least one in-neighbor and one out-neighbor have color0; the demands for1 occur precisely when both neighbor lists contain color1. Thus both conflicting demands occur exactly when both lists contain both colors. Equivalently the free middle vertex enforces exactly the Boolean relation

    (x=y) OR (z=w).

Here the equality refers to color, not graph vertices. Each such relation is realized by one new q and four arcs. Different q have no arcs between them and are not endpoints of any nontrivial path, so their colors can be chosen independently once all L,R colors fixed. This is crucial: no hidden extra longer path produces a new constraint.

## 4. Exact SAT reduction with explicit copies

Create four distinct anchor vertices L0,L1∈L and R0,R1∈R. Prescribe L0,R0 color0 and L1,R1 color1. These are the only required seed labels (two vertices each), unless one insists on convex seeds, in which case take their hulls as described below. For each Boolean variable i create distinct vertices L_i,L'_i∈L and R_i,R'_i∈R. The unprimed and primed colors will represent truth values of positive and negative literals.

We use four fresh-middle relations to impose, for an arbitrary L vertex X and R vertex Y, either equality or inequality, explicitly as follows.

Equality X=Y is enforced by two relations
    (X=L0) OR (Y=R1),
    (X=L1) OR (Y=R0).
They are precisely (not X OR Y) AND (X OR not Y). To impose inequality X≠Y use
    (X=L0) OR (Y=R0),
    (X=L1) OR (Y=R1).
They are precisely (not X OR not Y) AND (X OR Y).
In every case each relation's two in-neighbors and two out-neighbors are distinct, because X,Y are nonanchor vertices on their declared layers.

For each variable enforce L_i=R_i, L'_i=R'_i, and L_i≠R'_i using the above gadgets, six middle vertices total. Therefore all feasible colorings encode precisely a truth assignment and give both layer copies of each literal its consistent truth value. Conversely every truth assignment gives these four outside colors and admits colors for all six gadget middles.

Now choose an ordinary 3CNF formula with exactly three distinct-variable literals per clause (standard NP-hard normalization by fresh-variable padding and tautology removal, as in abstract ENV companion). For each clause (l1 OR l2 OR l3), add one fresh auxiliary vertex U∈L and two fresh middle vertices enforcing the relations
    (L(l2)=U) OR (R(l1)=R1),
    (U=L1) OR (R(l3)=R1).
Here L(l) and R(l) are the appropriate signed literal copies established above. These are well-defined four-neighbor relations with distinct in- and out-neighbor vertices, and in Boolean notation read
    ((l2=u) OR l1) AND (u OR l3).

Existence of an auxiliary bit u is exactly equivalent to the original clause. If l3=1, take u=l2 and both relations hold. If l3=0, the second forces u=1, and the first then holds exactly when l2=1 or l1=1. In particular all three false is impossible, and any satisfying clause admits the required auxiliary bit. Every middle is fresh and only participates in its listed relation.

Given a separating halfspace coloring, the anchor seeds, variable copy constraints and clause constraints therefore yield a satisfying assignment. Conversely any satisfying assignment extends to signed copies and each clause auxiliary as just shown, and all middle vertices independently admit an allowable color. This is a valid halfspace partition by the exact local criterion.

With n variables and m clauses, there are 4+4n+m outside vertices and 6n+2m middle vertices, each with indegree and outdegree exactly two, so total vertices 4+10n+3m and arcs 24n+8m. In normalized nonempty instances there are directed two-edge paths; exact Carathéodory number is two. The reduction is polynomial and membership in NP proved above. If one wishes to insist the underlying undirected graph is connected, these instances are connected for n≥1: equality and inequality copy gadgets connect each variable copy to the anchors, and the same-variable inequality gadgets join both anchor pairs (each relation contains its two anchors); every clause gadget reaches R1 or other already attached literal copies, and connects its U to them.

If the two seeds are required themselves convex, replace the two two-vertex sets by their respective hulls. A hull adds only middle vertices; a middle has at most one L anchor and at most one R anchor in every relation, so cannot be generated by both seed hulls. Thus these hulls remain disjoint, are convex, and every separating pair of convex color classes contains them automatically. Hardness still holds for convex seeds (not necessarily two vertices each then). For arbitrary seeds the cardinality-two claim is literal.

## 5. Scope and prior distinction

The source ENV graph setting is undirected. This proof thus supplies an explicit natural oriented graph convexity of Carathéodory number two with NP-complete halfspace separation, indeed the same graph family works for six established directed-path convexities, but does not settle the narrower undirected negative example. The separate triangle-path theorem establishes tractability of ENV's specifically named undirected candidate. The abstract depth-one binary implication theorem already supplies hardness without a graph. None of these three statements is a duplicate of the others.

No arbitrary directed-graph convexity recognition or hull-number result is new, and general prior recognition/hull algorithms explicitly credited. No priority settlement or external acceptance.