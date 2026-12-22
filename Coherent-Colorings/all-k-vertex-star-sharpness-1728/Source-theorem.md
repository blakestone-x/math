# For every k≥2, coherent vertex stars can require at least k+1 colors
December 22, 2026. Generalizes the negative resolution of Bérczi et al. arXiv:2612.26857v1 §7 item4 (k=2) to every number of colors. In particular the proposed k+1 upper bound in their Question1, if true, is sharp even for vertex-star deletion sets in simple graphs. This is an independent new extension of our exact Q4 construction; no claim for general upper bound. External novelty review pending.

**Theorem.** For every integer k≥2 there is a finite simple graph G with distinct vertices s,t such that G−s and G−t each partition into k spanning trees, but no single edge k-coloring restricts to forests after both deletions.

## Base graph
H is the cycle 0−2−3−5−4−0 and pendant edge 1−2, six vertices/elements. Add terminals s,t. At each internal vertex v attach k−1 parallel S edges s−v. At ordinary cycle vertices v=0,3,4,5 attach k−1 parallel T edges t−v, at vertex1 attach k parallel T edges, and at vertex2 attach k−2 parallel T edges (zero if k=2). The two star sizes both 6(k−1); each deletion has 7 vertices and 6k edges.

Separate k-tree packings explicit: orient H's cycle consistently and color it with a nonmonochromatic sequence using colors 1,2 (e.g. 1,2,1,2,1 around 0→2→3→5→4→0). For G−t orient leaf 1→2 with any color, place the k−1 S attachments at each vertex in all colors except the color of its outgoing H edge, pointing toward s. Then every internal vertex has one outgoing edge of each color, and no directed monochromatic cycle (H cycle mixed). Each color gives rooted spanning tree. For G−s orient leaf 2→1, put its color different from outgoing cycle color at2, and fill T attachments with all colors missing among outgoing H edges: one edge per color at1, colors except two distinct outgoing colors at2, all except one outgoing color elsewhere. Again each color a spanning tree.

Prescribe setwise equality of the colors on the S and T attachment bundles at the following four matched endpoint pairs:
```
(0,3),(3,4),(5,0),(2,5).
```
Enforce by bijectively matching the k−1 distinct labeled S edges at first endpoint to the k−1 T edges at second and requiring each pair same color.

**Base impossibility.** Any coherent k-coloring restricts to k spanning trees after either deletion because each deletion has exactly 6k edges. All parallel star bundles use distinct colors. Define a_v as unique missing color on S_v bundle. Orient H toward s in each color tree of G−t. Every internal vertex has one outgoing H edge with color a_v. Hence leaf 1→2, cycle consistently oriented. Orient H toward t in each color tree of G−s; vertex1 outdegree0, vertex2 outdegree2 of distinct colors, others outdegree1 in H, hence leaf 2→1 and cycle consistently oriented. At v=0,3,4,5 let b_v unique missing color of T_v bundle, equal to its outgoing cycle color in this orientation. Prescribed equalities imply b_0=a_5,b_3=a_0,b_4=a_3,b_5=a_2.
If orientations agree, b_v=a_v at those four vertices, so all five cycle a-values equal. If reversed, b_v=a_prev(v) with prev predecessor in first direction. For first direction 0→2→3→5→4→0 equations a_5=a_4,a_0=a_2,a_3=a_5,a_2=a_3; for reverse equations a_5=a_2,a_0=a_5,a_3=a_0,a_2=a_4. Again all cycle a-values equal. Therefore all edges of cycle same color, impossible in a forest. Argument uses only equality, no restriction to two colors.

## Equality gadget for arbitrary k
Replace a matched labeled pair of star edges s−a,t−b (distinct even if other parallels incident) by two internal vertices w,z, edges:
- k parallel s−w edges and k parallel t−z edges;
- k−1 parallel w−z edges;
- single w−a and z−b edges.

In G−t, to lift separate tree packing let c be color of s−a. Replace that edge by length2 path s−w−a in color c, put other k−1 s−w edges one per remaining color as leaf attachments. Then attach z as leaf in each color, using z−b for c and k−1 w−z edges one per remaining color. In G−s symmetric lift from t−b, assigning w−a its color c′. Thus both k-tree decompositions lift independently. Each deletion gains two vertices and exactly 2k edges, retaining count.

Conversely any coherent k-coloring of enlarged graph restricts to k spanning trees after each deletion by edge count. In G−s, new w has degree k (w−a plus k−1 w−z) so must have one incident edge per color. In G−t same for z (z−b plus k−1 w−z). Thus w−a and z−b have same unique color c absent on all k−1 w−z edges. Both terminal bundles of k parallel edges necessarily use all k colors. In G−t remove z as leaf per color; in color c collapse s−w−a to s−a, other colors remove w as leaf at s. In G−s remove w as leaf per color, collapse t−z−b to t−b in color c, remove z as leaf in other colors. Common H colors unchanged; recovered pair equality forced. All gadgets replacing distinct labeled edges commute, so lift separate packings for all and collapse coherent coloring to prescribed base impossibility.

## Sizes and simple version
Use 4(k−1) equality gadgets, one for each matched labeled pair of the four bundles. The multigraph has 8k vertices and 12k²−4k−2 edges, each terminal degree 4k²−2k−2, giving k(8k−2) edges after terminal deletion. Every internal vertex has degree exactly 2k: original degree counts H plus S/T as given; each gadget center k+(k−1)+1. No coherent k-coloring by collapse, separate packings lift.

Replace every internal vertex by a private K_{2k}, assigning all 2k original labeled incidences to distinct block vertices; terminals unchanged. This makes a simple graph (all parallel edges had internal endpoints, and distinct endpoint incidences). K_{2k} partitions into k spanning trees: for each nonempty subset of u≤2k vertices, |E|=u(u−1)/2≤k(u−1), so matroid union/arboricity theorem gives k forests; total k(2k−1) edges forces each spanning. Therefore both original deletion packings lift by using one K-block tree per color. Conversely in any coherent k-coloring, each color restricted to each K-block is forest and the total k(2k−1) edges forces each color a spanning tree on that block. Contract all blocks in both deletion trees to recover forbidden coherent multigraph coloring. The simple graph has 16k²−4k+2 vertices and 16k³−2k−2 edges. The proof does not rely on a computational search. 

## Explicit coherent (k+1)-coloring: exact value

Let D be a set of k−1 colors and let α,β be two more. In the base, assign each S and ordinary T bundle bijectively the colors D, with matched labels equal. At T1 use D∪{α}, at T2 any k−2 colors of D. Color H using only α,β with the cycle mixed (leaf arbitrary). Each D color after a deletion consists solely of star edges, with at most one per internal vertex, hence forest. For α and β the H part is forest and each deletion adds at most one terminal edge (α at T1), hence forest. To lift to the expanded gadget for a matched pair of color c∈D, assign both k-edge terminal bundles all colors D∪{α}, the k−1 w−z copies all colors of that set except c, and w−a,z−b color c. In deletion t, color c subdivides original s−a, attaches z as leaf; each other used color adds pendant chain s−w−z; β receives no edges. Symmetric for deletion s. Thus no monochromatic cycles arise. For simple K-block expansion assign its k spanning trees colors D∪{α}; β receives no block edges, and splitting a vertex without joining its split parts cannot create a cycle. All colors still forests on both deletions. Consequently both multigraph and simple graph examples have coherent chromatic number exactly k+1 for EVERY k≥2, without relying on an upper bound for general graphs.

This generalizes the full negative Q4 solution rather than optimizing its size; the smaller optimized 16v/43v k=2 examples remain independently audited. No public changes made.

