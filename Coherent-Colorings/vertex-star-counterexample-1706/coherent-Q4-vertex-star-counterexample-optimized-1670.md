# A 16-vertex multigraph and 43-vertex simple graph counterexample to coherent vertex-star two-coloring
December 22, 2026. Complete negative answer to Bérczi, Chandrasekaran, Király and Szabo, *Coherent Colorings of Matroids*, [arXiv:2612.26857v1](https://arxiv.org/abs/2612.26857), §7 item 4. Their question asks whether for distinct vertices s,t, if each of G−s and G−t partitions into two spanning trees, there exists a single edge two-coloring giving forests under both deletions. Their general graph convention includes parallel edges (HTML §2 line188); a simple graph counterexample is given too. Targeted prior search found the source and unrelated previous Q3 simple-binary refutation, but no existing Q4 solution. No external peer review or originality priority claimed.

This improves the original 26/62-vertex construction by simplifying the equality gadget and using only four necessary constraints. The common base obstruction and original gadget independently passed both root and Boyer audits; this two-vertex replacement gadget should be separately cold audited.

## 1. Base graph with an impossible set of four prescribed equalities

The internal graph H has six vertices 0,…,5, five-cycle 0−2−3−5−4−0, and pendant edge 1−2. Add terminals s,t. Attach S edges s−v at every internal vertex v. Attach T edges t−0,t−3,t−4,t−5 and two parallel edges t−1 (distinct labels); none at vertex2. Each deletion has twelve edges and seven vertices.

Separate two-tree partitions exist. For G−t, orient the cycle 0→2→3→5→4→0 with successive colors red,blue,red,blue,red, and leaf edge 1→2 blue; color each S attachment opposite the outgoing H edge at its endpoint. For G−s keep the cycle orientation/colors but orient leaf 2→1 red; color the two T attachments at1 oppositely, and color each of the four remaining T attachments opposite its outgoing H edge. In each graph orient attachments toward its remaining terminal. Each internal vertex has exactly one outgoing edge of each color, and no monochromatic directed cycle because the H cycle is mixed. Thus each color is a spanning tree rooted at its terminal.

Prescribe only the following four equalities, where S_a denotes edge s−a and T_b denotes edge t−b:
```
S_0 = T_3
S_3 = T_4
S_5 = T_0
S_2 = T_5
```
Here equality means same color, not identification of edges.

**Lemma 1.** No coherent coloring of the base satisfies all four equalities.

Proof. In a coherent coloring, after either terminal deletion the two color forests are spanning trees by edge count. Write a_v for the S_v color. Orient each tree of G−t toward s. Each vertex v has exactly one outgoing H edge, whose color is opposite a_v; the pendant edge points 1→2, and the cycle is consistently directed around one direction. Each outgoing cycle edge has color opposite a_v.

Orient each colored tree of G−s toward t. Both parallel T_1 edges are opposite colors, so vertex1 has zero outgoing H edges; vertex2 has two outgoing H edges, one each color, since no T edge; all other internal vertices have one outgoing H edge. Thus leaf 2→1, and each cycle vertex has one outgoing cycle edge, so the cycle is again consistently directed. Its outgoing edge from v=0,3,4,5 has color opposite the T_v color.

The prescribed equalities say T_0=a_5, T_3=a_0, T_4=a_3, T_5=a_2. If the two cycle orientations agree, then T_v=a_v at v=0,3,4,5. Therefore a_5=a_0=a_3=a_4 and a_2=a_5. If they are opposite, then T_v=a_prev(v) where prev is predecessor in the first orientation. For first orientation 0→2→3→5→4→0 the relations are a_5=a_4, a_0=a_2, a_3=a_5, a_2=a_3; for its reverse they are a_5=a_2, a_0=a_5, a_3=a_0, a_2=a_4. Each possibility makes all five cycle a-values equal, so by the first orientation its entire cycle has the opposite color. This is a monochromatic cycle, contradiction. ∎

## 2. Two-vertex equality gadget

**Lemma 2.** In any graph with specified root-star edges s−a and t−b, replace those two labeled edges by new vertices w,z and the seven edges:
```
s−w (two parallel labeled copies)
t−z (two parallel labeled copies)
w−a
z−b
w−z
```
Assume both original terminal deletions are separately two-tree packable. The expanded graph also has each deletion separately two-tree packable. Any coherent two-coloring of the expanded graph induces a coherent two-coloring of the original with s−a,t−b the same color.

Proof. Separate packing after deletion of t: let color c be that of original s−a. Subdivide it as s−w−a in color c, put second parallel s−w in other color (leaf w attached to that tree), then put z−b in color c and w−z in other color (leaf z attached to each tree). This yields two spanning trees of expanded G−t. Symmetrically after deletion of s, use color c′ of t−b for t−z−b, give other t−z other color, then attach w by w−a in c′ and w−z in other color. The choices are independent.

Conversely the expanded deletions have the exact edge count of two spanning trees, so any coherent coloring gives two spanning trees after either deletion. In G−s, new w has degree two, hence w−a and w−z have opposite colors. In G−t, new z has degree two, hence z−b and w−z have opposite colors. Thus w−a and z−b have the same color c. The two root parallel edges at each terminal must be opposite colors. In G−t remove z, a leaf in each tree. In color c contract the path s−w−a to the recovered s−a, and in other color remove w as leaf attached to s. Both trees preserved. In G−s, symmetrically remove w as leaf, contract t−z−b in color c to recovered t−b and remove z as leaf in other tree. Common H edge colors unchanged, and recovered matched edges both color c. This proves the induction step. ∎

Distinct gadgets commute if they replace distinct labeled star edges; every separate tree partition extends through all, and every coherent coloring collapses gadgets successively, preserving all existing recovered equalities.

## 3. Explicit multigraph counterexample (16 vertices, 38 edges)

Start with base Section 1. Replace its four matched S/T pairs by Lemma 2 gadgets, with new labeled vertices w_i,z_i, i=1,…,4. Ordered endpoint pair list:
```
(a_i,b_i) = (0,3),(3,4),(5,0),(2,5).
```
Keep H edges and untouched edges s−4,s−1 and two parallel t−1. For each i include two parallel s−w_i, two parallel t−z_i, w_i−a_i, z_i−b_i, w_i−z_i. No other edges. Vertices are s,t,0,…,5,w_1,…,w_4,z_1,…,z_4. There are 16 vertices, 38 edges and each terminal degree10. Each terminal deletion has 15 vertices and 28 edges and partitions into two spanning trees by Lemma 2 and the explicit base packings. A coherent coloring would collapse all gadgets to base with all four equalities, contrary to Lemma 1.

## 4. Simple graph counterexample (43 vertices, 92 edges)

For the eight gadget vertices w_i,z_i and original internal vertex1, replace each by a private K4 block (four distinct vertices, all six internal edges). Each replaced vertex had exactly four incidences; attach the four external labeled edges to four distinct block vertices, in any fixed order. This removes all parallels; original H was simple, and the only original parallel pairs had an endpoint in a replaced block. Graph has 16+9·3=43 vertices, 38+9·6=92 edges, terminal degree10 each. Each deletion has 42 vertices,82 edges. Separate tree packings lift by partitioning each K4 into two spanning trees (e.g. path 0−1−2−3 and complement) and attaching each external edge to its assigned block endpoint. In any hypothetical coherent coloring, restriction to each block is two forests totaling six edges on four vertices, so each is a spanning tree. Contract each block in each color deletion tree to recover coherent coloring of the multigraph, impossible. Therefore Q4 is negative even for simple graphs. The general bound of source Theorem1.2 also gives three coherent colors sufficient, so these examples have coherent chromatic number exactly three.

No computation needed for proof. A separate deterministic checker can validate all base color masks and explicit lifted packings; independent review pending for this optimized gadget. This settles the full remaining vertex-star question, not merely a restricted case.

