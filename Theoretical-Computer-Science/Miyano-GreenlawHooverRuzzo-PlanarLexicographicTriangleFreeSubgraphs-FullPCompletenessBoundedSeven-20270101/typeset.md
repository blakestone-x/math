# Greedy triangle-free edge subgraphs are P-complete even on planar graphs of degree seven

Blake Stone — 1 January 2027

## Abstract

The 1995 P-completeness monograph of Greenlaw, Hoover and Ruzzo lists the degree-five and planar cases of the ordered greedy triangle-free edge-subgraph problem as unresolved (Appendix B.1.8). Our separate degree-five theorem closes the former. Here we close the planar question as well: deciding whether a specified edge is selected by the greedy triangle-free algorithm is P-complete under deterministic logarithmic-space many-one reductions even on finite simple planar graphs of maximum degree seven. The proof uses an explicit six-vertex planar wheel splitter with all three port edges on the same outer face, a degree-preserving triangular relay, and a local planar NAND construction. A planar XOR diamond and three controlled-XOR operations give an adjacent wire swap. An explicit left-to-right track simulation then translates arbitrary topologically ordered Boolean circuits into planar graph gadgets, rather than assuming a planar circuit input with an unproved embedding or port-order property. The geometric assembly and chronological graph-identification invariants ensure that no triangle is accidentally introduced among already processed edges. We do not claim that the planar degree-seven bound is optimal or that the planar maximum-degree-five case is resolved.

## 1. Source problem and result

An ordered finite simple undirected graph \(G\) has a total edge order. The algorithm considers edges in that order, accepting an edge exactly when together with previously accepted edges it does not complete a triangle. The decision problem is whether a specified edge is accepted. This is precisely the lexicographically first maximal triangle-free edge-induced subgraph problem, with preference for early edges. Vertex deletions, maximum triangle-free subgraphs, and avoidance of all cycle lengths are different problems.

Satoru Miyano [M] established P-completeness at maximum degree six and an NC² upper bound at maximum degree four. Greenlaw, Hoover and Ruzzo [GHR, Appendix A.2.21, printed p.143 and B.1.8, p.226] summarize these bounds and explicitly ask about the remaining degree-five and planar restrictions. The latter entry has a wording slip about cycles of length three or more; A.2.21 supplies the precise fixed-cycle-length definition. The modern paper of Hassan and Hemaspaandra [HH, Problem 1] uses the same edge-greedy definition for arbitrary forbidden patterns \(H\), credits the earlier cycle hardness, and solves their tree-pattern classification, not the planar triangle case.

Our earlier companion [S] proves P-completeness at maximum degree five with no planarity promise. Its original splitter does not establish the cofacial port condition needed for a planar circuit construction. We supply an entirely different splitter here, and develop a self-contained planar composition argument.

**Theorem 1.** On finite simple planar graphs of maximum degree at most seven, with an arbitrary explicitly given total edge order, deciding whether a specified edge is accepted by the greedy triangle-free edge-subgraph algorithm is P-complete under logarithmic-space many-one reductions.

Consequently the planar restriction of the historical question is P-complete. It is in P by directly computing the accepted edge set. The P-hardness proof below reduces the topologically ordered NAND circuit value problem with assigned input bits. The claim is about this exact output of an ordered algorithm, not the difficulty of finding an arbitrary maximal triangle-free subgraph. The usual interpretation as a failure of efficient parallelization further requires P unequal to NC; no unconditional class separation is claimed.

## 2. Signal conventions and relay

A port comprises a processed edge whose Boolean value is its greedy acceptance status. A normalized port has endpoint degrees three and two in the full graph constructed at that time. A live port may be consumed only once. We construct the graph in stages, append all edges of a stage to the chronological order, and occasionally identify existing vertices as specified below. At each stage all distinct live normalized ports satisfy
\[
 \operatorname{dist}_G(P,Q)\ge4,                                  \qquad \text{(1)}
\]
where distance is between the two endpoint sets in the complete graph built so far, including rejected edges. Infinite distance is allowed.

We recall the two elementary ingredients of [S], with proofs to avoid any hidden dependence on the degree-five model.

**Lemma 2 (relay).** Given a processed edge \(ab\) with status \(x\), add two private vertices \(c,d\). Process, in order,
\[
 bc,\ ac,\ ad,\ cd .
\]
Their statuses are \(1,1-x,1,x\), respectively. The new edge \(cd\) is a normalized port whose endpoints have degrees \(3,2\) at \(c,d\), and the old vertices \(a,b\) gain two and one neighbors, respectively. If desired, add a third private vertex \(f\), process \(cf,df\); the resulting normalized port \(df\) has value \(1-x\). In the negation relay the old endpoints \(a,b\) gain exactly the same neighbors as in the identity relay. Every internal fresh vertex has degree at most four.

Indeed the first edge incident to each fresh vertex is accepted. Its second edge completes a triangle if and only if the designated previously processed input edge of that triangular step was accepted. This is the only possible earlier triangle because the fresh vertex has no other neighbors at that step. The degree assertions follow by listing the edges. The entire relay is planar: attach a triangle along the input edge, and successively attach the following triangle along the preceding signal edge. Each new triangle can be placed on the exterior side of the current boundary edge. The input and final output edges are disjoint and lie on the boundary of a common disk, with no other graph outside the disk. Either orientation of the input edge can be used. 

In particular every identity or negation relay beginning with endpoint degrees at most five and six, respectively, respects maximum degree seven. The relay adds no nonprivate adjacency except at its two input vertices. Its output vertices are entirely fresh; a path from its output to any old vertex must leave through its two input endpoints. Hence for two relays attached independently to disjoint or even intersecting input endpoint sets \(P,Q\), with distinct private vertices, their fresh output sets have distance at least \(\operatorname{dist}_G(P,Q)+2\). Iterating twice on each branch gives at least four, even if the old branch sets shared a vertex. These assertions hold in the full graph ignoring statuses.

For an initial constant one, use an isolated accepted edge. For zero, process two edges of a private triangle first, then use its rejected third edge. Apply an identity relay to obtain a normalized port in either case. These initial graphs can be drawn in disjoint disks with their output edges on the boundary. Initially (1) holds.

## 3. A wheel splitter with a planar disk interface

The new splitter is the six-vertex wheel \(W_6\), with hub 0 and rim in cyclic order
\[
 1,3,4,5,2,1 .
\]
Choose its facial triangle \(012\) as the outer face. Let \(01\) be a processed input edge of value \(x\). The two raw outputs will be edges \(02,12\). Add vertices \(2,3,4,5\) privately, and append the following nine edges in exactly this order:
\[
 13,\ 03,\ 34,\ 04,\ 45,\ 05,\ 52,\ 02,\ 12 .                     \qquad \text{(2)}
\]
No other edges are used. All new edges have at least one fresh endpoint (a vertex not present in the old graph). Thus the only earlier adjacency involving solely old vertices that can enter one of the gadget's triangle tests is the input edge \(01\). An outside vertex cannot be a common neighbor of a new edge when one endpoint is fresh. This makes (2) valid irrespective of the earlier graph.

Here is the complete table:
\[
\begin{array}{c|rrrrrrrrrr}
 &01&13&03&34&04&45&05&52&02&12\\\hline
x=0&0&1&1&1&0&1&1&1&0&1\\
x=1&1&1&0&1&1&1&0&1&1&0
\end{array}                                                       \qquad \text{(3)}
\]
In detail, each rim edge \(13,34,45,52\) is accepted because its new endpoint has no earlier neighbor. Each subsequent spoke is rejected precisely when the preceding spoke was accepted, by the triangle with the just-accepted rim edge. There are four such steps, so the spoke \(02\) has status \(x\). Finally \(12\) completes a triangle if and only if the two spokes \(01,02\) were both accepted; its only common graph neighbor is 0. Thus \(12\) has status \(1-x\). The full earlier test-pair list is
\[
\begin{array}{c|l}
03&01,13\\
04&03,34\\
05&04,45\\
02&05,52\\
12&01,02 .
\end{array}                                                       \qquad \text{(4)}
\]
All other newly added edges have no earlier test pair. This supplies an exact check of (3) without numerical search or external computation.

The wheel's local degrees at \(0,1,2,3,4,5\), counting the input edge \(01\), are
\[
 (5,3,3,3,3,3).                                                 \qquad \text{(5)}
\]
For an explicit straight-line disk embedding, draw a nondegenerate exterior triangle \(012\), choose a point 3 inside it and connect it to 0,1,2. Choose a point 4 inside triangle \(023\), connect to 0,2,3, then choose point 5 inside triangle \(024\) and connect to 0,2,4. Delete the temporary diagonals \(23,24\). The remaining graph is exactly the wheel (2) plus \(01\); its three raw port edges are on the exterior triangle. The temporary diagonals are merely a description of the embedding, never graph edges processed by the algorithm.

Glue the input edge to a normalized port by placing its degree-two endpoint at hub 0 and degree-three endpoint at 1. Their degrees afterwards are \(2+5-1=6\) and \(3+3-1=5\), respectively. Vertex 2 has degree three. The geometric orientation of the input edge is not a restriction: the disk can be reflected when gluing so that the degree-two endpoint is at 0. Reflection may exchange the order of the two final outputs on the boundary, but they carry the same bit and can be assigned to either outgoing connection. Thus this choice is always compatible with the layout.

Retire the input port. Attach an identity relay to \(02\), using \(a=2,b=0\) in Lemma 2, and then a negation relay to \(12\), using \(a=2,b=1\). The raw outputs share vertex 2, but their relay vertices are private and mutually distinct. In total vertex 0 gains one more neighbor, vertex 1 gains one, and vertex 2 gains four, so the final degrees there are \(7,6,7\), respectively. The rest of the graph has degree at most four. The raw outputs' earlier statuses are unchanged because all relay edges are appended later, and the relay proof applies equally to the shared-vertex case because its new vertices are private. Both resulting fresh normalized ports carry \(x\). Append one further identity relay to each of them. These final two output ports are the live copies of \(x\). The relay bounds are respected: in the first raw relay \(a=2\) has degree three and \(b=0\) degree six; in the second \(a=2\) has degree five and \(b=1\) degree five. Each fresh port has degrees three and two and can receive another relay without exceeding seven.

All these attachments preserve a planar disk embedding with the three (now disjoint) input and final output edges on the common boundary. Draw the two initial relay branches in narrow exterior regions along \(02\) and \(12\), meeting at most at their common old endpoint 2. At each triangular attachment replace a boundary edge by the two-edge exterior path through its new vertex. The boundary stays a simple cycle; the input edge \(01\) stays on it and is never used by the relays. Later attachments are along the corresponding new branch boundary edges, so they also stay disjoint outside the old graph. The last output edges have entirely fresh, disjoint endpoints. The two output values are the same, so there is no cyclic order restriction other than the layout placing the input on one boundary arc and its two outputs on the other two arcs. Reflection handles their order without affecting the degree-two hub convention.

To check (1), the raw output endpoint sets meet (distance zero). The two fresh relays on each branch ensure that their final endpoint sets have distance at least four. No outside live port has an adjacency to a private gadget vertex. Any path to an outside live port must exit the appended graph via the two input vertices; before this construction, both were at distance at least four from every outside live port. Paths between two other live ports cannot become shorter through the new gadget, since a segment crossing from one old input vertex to the other can be replaced by the existing input edge, or by a trivial stay if both are the same. Thus the construction preserves separation from all other live ports as well as their statuses and degrees.

We have obtained a planar splitter, respecting degree seven and the live-port invariant, with an arbitrary normalized input and two independent normalized outputs of the same value. The interface disk condition, absent from the earlier degree-five splitter, is the essential new ingredient. The small wheel uses just four successive one-bit inversions and a closing NAND to split the state.
## 4. NAND with a planar interface and safe identifications

We need a controlled way to combine two distinct live ports. Suppose their endpoints are \(a,b\) and \(c,d\), values \(x,y\), with arbitrary orientation of each edge relative to its normalized degree-three and degree-two endpoints. Retire them. Identify \(b\) with \(c\), calling the new vertex \(w\). Append the new edge \(ad\) to the order.

Because of (1), before this identification \(b,c\) are at distance at least four. We use the following graph fact:
if two vertices of a simple graph have distance at least four, their identification produces a simple graph and changes no triangle incidences among its original edges. Indeed no edge joins them and no vertex is adjacent to both, so loops and duplicate edges cannot be created. A newly created triangle would have to use the identified vertex \(w\), an edge between two other vertices, and two edges previously incident to different original vertices. Those three edges would form a path of length three between the old vertices, contrary to the assumed distance. Triangles already present cannot merge (that would require common neighbors) or disappear. This proves the assertion, including when the two vertices lie in separate components.

Thus the earlier edge statuses are unchanged by this identification. The remaining endpoints \(a,d\) were nonadjacent, and their sole common neighbor after identification is \(w\), since any other common neighbor would contradict the original distance between port sets. Consequently \(ad\) is accepted exactly when not both \(aw,wd\) were accepted:
\[
 \operatorname{value}(ad)=1-xy.                                  \qquad \text{(6)}
\]
The merged vertex has degree at most six, independently of the endpoint orientations, and \(a,d\) have degrees at most four after insertion. Use the identity relay on \(ad\) in either orientation. Its old endpoints attain degrees at most six and five, respectively. The fresh output is normalized and carries \(1-xy\). All degrees remain at most seven.

The separation check is as in [S] but does not depend on the stronger degree-five orientation convention: every new transition between the two old input port sets is internal to their union, and the new private relay attaches only there. A path from an outside active port to that union still takes at least four steps before first entering it, since portions before first entry are unchanged. A path between two outside active ports using the union must take at least four steps at each end. Any path from the fresh output to an outside port must exit into the union. Hence (1) is preserved. A one-input negation or an identity wire requires only Lemma 2 and also preserves (1).

The NAND graph has a planar three-port disk interface: use the triangle \(awd\) with \(aw,wd\) as its two input edges and \(ad\) as output edge. The two input edges share the corner \(w\), which is exactly the specified identification when gluing the prior input port edges to these sides. Append the output relay along \(ad\) on the exterior side. The resulting output edge is disjoint from the input edges, on the same outer face, as required. The two input edges may still meet at \(w\), but this is an allowed interface of two adjacent boundary arcs meeting at their common endpoint: prior wire disks touch exactly at that corner and have otherwise disjoint interiors. Equivalently one can choose a thin planar incoming region along each edge and join their endpoints at the corner in the exterior-angle sectors of the triangle. None of their edges overlap except their respective common glued port edges. Before construction of this gate, the two incoming live ports are distant; the imposed corner identification is precisely the controlled operation proved above.

In NAND and relay modules either input orientation is permitted within the degree-seven bounds. In the splitter choose the degree-two endpoint at the hub, as in Section 3. Reflection of its disk exchanges the boundary order of the two identical outputs, so either orientation of the incoming wire is compatible with the required output layout. This eliminates any global orientation constraint.

Finally consider the distinction between the staged construction and its final static graph. At every identification all old triangle relations are preserved exactly on the old edges. New edges are appended strictly later in the total order. Consequently by induction every edge decision computed during the staged construction equals the corresponding decision in the final static graph. This is valid regardless of where the edges happen to be drawn. Planarity alone would not have justified this point; it is the distance-four invariant that does.

## 5. Planar composition from arbitrary circuits

We now establish a P-hard source with an explicitly constructible planar layout, rather than relying on whether some restricted planar circuit class admits an embedding with its gate ports in the right order.

### 5.1 Primitive planar boxes and their gluing

The preceding planar split, NAND, identity and negation operations can each be represented by a disk with designated input and output edges on its boundary. For the splitter and relay the input and output edges are pairwise disjoint; the NAND has the two adjacent input sides described in Section 4. Their cyclic boundary order can be chosen by reflection and relabeling of the two logical split outputs and NAND operands (the latter gate is symmetric in its inputs). A constant source can be placed in a disk with one output edge.

Whenever a finite collection of such boxes has a planar wiring diagram with a directed connection from one output to one input, draw the boxes as disjoint small disks and draw the connections in disjoint thin strips along the circuit wires. In each strip, insert an identity relay, whose two boundary port edges are disjoint. It can be drawn in a disk homeomorphic to the strip, with its two edges on the prescribed opposite terminal sides. Glue these edges to the corresponding output and input edges of the boxes. Gluing means identifying the two vertices of the matching edges in the planar drawing and retaining a single copy of the common edge. This is a planar operation: the pieces occupy disjoint interiors, and along their boundary segments the drawings agree. In a NAND disk the two input segments meet at \(w\), but each strip can meet this common corner from its own incident sector and their interiors remain disjoint. The shared corner identifies two prior live endpoints, exactly as in Section 4. One may view the drawing as a finite union of embedded polygons glued along edges and, at the specified NAND corners, along a single vertex; the embedding is already given by the wiring diagram. No graph crossing is introduced by port matching. A relay need not physically subdivide one edge in the graph; it is a private small graph connecting a whole input edge to a new output edge.

The chronological edge order on these boxes is determined by the direction of their acyclic logical wiring: process an input port edge only when first created by the source or preceding box; do not process it again when gluing the next box. Process each box's private edges in the indicated order after all its inputs have been produced. Whenever a box is ready, the relevant live ports satisfy (1). The comparisons in Sections 2–4 prove that the resulting static graph has the required statuses and degree bound. Extra identity relays in the strips preserve normalized degrees and only increase separation. This realizes any explicitly given planar acyclic wiring of these low-port-valence primitives with compatible order, not merely an informal drawing of a logic circuit.

### 5.2 XOR, controlled-XOR and adjacent swap

The ordinary XOR function has a particularly simple planar wiring in this basis. For two input bits \(a,b\), form
\[
 u=\operatorname{NAND}(a,b),\quad
 v=\operatorname{NAND}(a,u),\quad
 w=\operatorname{NAND}(b,u),\quad
 z=\operatorname{NAND}(v,w).
 \qquad \text{(7)}
\]
This is \(z=a\mathbin{\mathrm{XOR}} b\), as can be checked on the four input assignments. For a concrete planar drawing, put \(a=(0,1),b=(0,-1),u=(1,0),v=(2,1),w=(2,-1),z=(3,0)\). The edges \(a\to u,\ b\to u,\ a\to v,\ b\to w,\ u\to v,\ u\to w,\ v\to z,\ w\to z\) do not cross except at shared endpoints. Replace each fanout-two vertex by a nearby splitter: at \(a,b\), two outgoing edges lie in the forward sector, and at \(u\) the two incoming edges are consecutive in cyclic order and the two outgoing ones are consecutive. Hence a NAND followed by a splitter fits into a small disk about \(u\) without crossing. At every other vertex the input or output degree is at most three. The two input edges and the one output edge of this wiring are accessible on the left and right faces, respectively, of a surrounding rectangle. This gives a finite planar XOR box using our primitives, with explicit chronological order \(u,v,w,z\) and copy operations before their uses.

For a two-track controlled-XOR, split \(a\) into two copies. Pass one copy along the outer upper boundary and feed the other into the XOR box with \(b\) as its second input. The lower output is \(a\mathbin{\mathrm{XOR}}b\), the upper output is \(a\). The construction just described has no crossings: place the XOR box below the upper pass wire. It gives the operation
\[
 C_{\rm top}(a,b)=(a,a\mathbin{\mathrm{XOR}}b).
\]
Reflect the whole wiring across a horizontal axis to realize
\[
 C_{\rm bottom}(a,b)=(a\mathbin{\mathrm{XOR}}b,b).
\]
Both boxes have two input ports on consecutive left-boundary tracks and two output ports on the right, with the specified track order. They are constant-size, acyclic planar circuits of our primitives, and all copies used in computing them are allocated by splitters, never by reusing a single live port. Three consecutive boxes give an exact adjacent swap:
\[
 (a,b)\xrightarrow{C_{\rm top}}(a,a\oplus b)
       \xrightarrow{C_{\rm bottom}}(b,a\oplus b)
       \xrightarrow{C_{\rm top}}(b,a).
 \qquad \text{(8)}
\]
This standard logical crossover mechanism is credited to the classical planar circuit-value reduction [Gold,GHR]. Our contribution is its exact implementation by the specific ordered triangle-free graph operations, with all wiring interfaces and degree bounds proven.

### 5.3 The three-track overwrite box

We also need a constant-size planar operation on three neighboring tracks. It takes inputs \((a,b,z_0)\), discards the third bit, and outputs
\[
 (a,b,\operatorname{NAND}(a,b)).
 \qquad \text{(9)}
\]
For an explicit planar implementation, split \(a,b\) into two copies each. Pass one \(a\) copy on the upper side, pass one \(b\) copy toward the lower side (there is room because the third input is terminated in this box), and route the remaining copies toward a central NAND. The central output lies between the two pass wires. The layout is planar: the two splitters are initially at top and middle positions, their pass branches lie on the outside of the central region, their other branches meet the central operand gate, and the terminated bottom wire makes room for the lower pass. The resulting track order is \((a,\operatorname{NAND}(a,b),b)\). Apply the adjacent swap (8) to the last two tracks. The result is exactly (9). All operation inputs are consumed once, even those passed through, because identities and splitters produce fresh outputs. The discarded input is simply retired without any wire continuing; no requirement to delete an already built graph edge is involved.

If the two operands are actually the same original circuit node, use instead a two-track overwrite \((a,z_0)\mapsto(a,1-a)\). Split \(a\), pass one branch on the upper track, negate the other on the lower track after retiring \(z_0\). This has the equally elementary planar layout. All other tracks, outside the two or three used by these boxes, are passed by separate identity relays.

### 5.4 Simulation using ordered tracks

Let the input topologically ordered NAND circuit have nodes numbered \(1,\ldots,N\). Input constants occur before gates (one may use the standard chronological source simulation), and every gate \(j\) specifies operand indices \(a,b<j\). Fix \(N\) horizontal tracks. Initially put the assigned input bit on each input node's track and a dummy zero on every not-yet-computed gate track. All initial values are made by disjoint normalized constant sources.

For each NAND gate \(j\) in topological order, perform the following operations.

If \(a\ne b\), move track \(a\)'s value to position 1 by consecutive neighboring swaps to the left. Move the original track \(b\)'s value to position 2 by consecutive swaps to the left from its new position. This new position is \(b+1\) if \(b<a\), and \(b\) otherwise. The original track \(j\) has still position \(j\), since \(a,b<j\); move it to position 3. In the resulting order the first three tracks carry the two operand bits and the old dummy at node \(j\)'s position. Apply (9) to these three tracks. Reverse the three adjacent-swap lists, in reverse order. This restores the original order of all tracks, with the value on \(j\)'s track replaced by the correct NAND of its predecessors. All other tracks carry exactly their earlier values.

If \(a=b\), move its value to the first track and the dummy from track \(j\) to the second track by analogous adjacent swaps. Apply the two-track overwrite, then reverse the swaps. This also leaves all original track values except the newly computed one unchanged.

The entire operation schedule depends only on the circuit node indices, not on its computed Boolean values. By induction, at the end each track contains its original circuit node's actual value. The designated output, whether or not it is the last gate, is obtained by designating the final normalized port edge on its track.

The planar diagram is explicitly constructible: place successive operation stages in consecutive vertical slabs ordered from left to right, with untouched tracks using disjoint horizontal strips in that slab. The active one-, two-, or three-track box fits in the rectangle for its consecutive occupied tracks, with inputs in their fixed order on the left and outputs in the promised order on the right. No wire crosses any outside track. Every operation box is a finite planar acyclic diagram of split, NAND, negation and identity boxes, as just constructed. Inserting the graph modules and wire relays of Section 5.1 yields a final planar graph. The chronological construction visits slabs from left to right and, within a slab, the fixed local topological order of its constant-size active box, together with independent identities on the other tracks. The live-port and degree invariant holds at every primitive step. This proves that the final graph has maximum degree at most seven and that its actual ordered greedy triangle-free algorithm gives exactly the designated circuit value.

This left-to-right construction avoids an assumption that an arbitrary planar circuit has both inputs consecutive and both outputs consecutive around each vertex. Those port orders hold in our explicit local boxes, and there is no need to find a planar embedding of an arbitrary circuit as part of the reduction.

## 6. Logarithmic-space implementation

We give the labeling and ordering details because polynomial-time simulation alone would not establish P-completeness.

For each original node \(j\), the bringing-forward and reversing lists of adjacent swaps have \(O(N)\) length, each written explicitly by the integer positions \(a,b,j\) and a single counter. For repeated operands use the two-list version. The short overwrite gadget is a fixed template. Reading \(j\)'s operand labels is done by scanning the input. The stage sequence, including whether each stage is a swap or overwrite and its active track positions, is therefore generable in \(O(\log N)\) workspace without evaluating the circuit. The total number of stages is \(O(N^2)\). Each stage has a constant-size active box and \(O(N)\) untouched track relays, plus a fixed number of connecting relay templates for each boundary connection. Its total graph size is thus polynomial, for example \(O(N^3)\) vertices and edges with the straightforward schedule.

Assign labels to every newly created vertex as tuples of the stage number, track or local module identifier, private vertex identifier within its fixed template, and relay index. Each tuple needs \(O(\log N)\) bits. The constant local gate diagrams (including their internal wire identities) determine directly which prior output port supplies each input edge. Across consecutive slabs the predecessor labels are simply the earlier slab number and track number. Each initial edge and each graph operation has a fixed local chronological list of newly created edges; the transducer can enumerate them in chronological order by counters. Intermediate module input-port vertices are references to the previously created labels, and their input edge is never emitted a second time.

The only identifications of two different previously created labels are the common corner identifications in NAND boxes. Both old ports are consumed immediately and are never otherwise active after that box. The normalized output uses entirely fresh vertices. Therefore no original private label participates in two distinct nontrivial identification pairs. Each quotient class of these original labels has size one or two. The edge gluings along wires and at splitters/relays use a reference to an already existing input vertex, not a new private label, so they create no extra equivalence chains. To emit an edge in the final static graph, a transducer scans all prescribed NAND identifications (available from the fixed templates and the stage schedule) and, if its endpoint label appears in a pair, replaces it by the smaller of the two labels. This obtains the quotient representative using logarithmic workspace. The same method emits the vertex list (if needed) and the final designated readout edge. The schedule and all wiring are value-independent.

Hence the construction is a deterministic logarithmic-space many-one reduction from the ordinary topologically ordered NAND circuit value language. Its P-completeness is the classical result of Ladner [L] and the standard time-space tableau construction with each local Boolean operator replaced by a constant-size NAND circuit; see [GHR, Chapter 6, Appendix A.1.2 and A.1.5]. All reductions are polynomial output size and require no planarity testing, no circuit-value computation by the transducer, and no search for an embedding. The source circuit is arbitrary, and the embedding is constructed explicitly in Section 5. This completes Theorem 1.

## 7. Scope and references

Together with [S], our proof resolves both concrete restrictions in the historical B.1.8 entry: P-completeness at maximum degree five in general, and P-completeness on planar graphs even with maximum degree seven. We do not claim their combination at planar maximum degree five, nor an optimal planar degree threshold. We also do not claim a new result about the degree-four NC² algorithm, unrestricted cycle hardness, maximal rather than lexicographically first subgraphs, or an unconditional separation of P and NC.

[M] S. Miyano, *The lexicographically first maximal subgraph problems: P-completeness and NC algorithms*, Mathematical Systems Theory 22 (1989), 47–73, DOI [10.1007/BF02088292](https://doi.org/10.1007/BF02088292). Its degree-six triangle hardness and degree-four parallel algorithm are credited via the directly read primary problem monograph below.

[GHR] R. Greenlaw, H. J. Hoover and W. L. Ruzzo, *Limits to Parallel Computation: P-Completeness Theory*, Oxford University Press (1995). [Direct author-hosted PDF](https://homes.cs.washington.edu/~ruzzo/papers/limits.pdf), actual Appendix A.2.21 p.143 and B.1.8 p.226 (precise triangle problem and degree-five and planar restrictions), also A.1.7 p.123 (classical planar circuit-value crossover), Chapter 6 and A.1.2/A.1.5 (topological circuit value). 

[HH] Z. R. Hassan and E. Hemaspaandra, *The Complexity of Edge-Induced Greedy Subgraph Building Algorithms Within P*, MFCS 2026, LIPIcs 386, 92:1–92:17, DOI [10.4230/LIPIcs.MFCS.2026.92](https://doi.org/10.4230/LIPIcs.MFCS.2026.92), [actual text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.92/LIPIcs.MFCS.2026.92.html), Problem 1 and Theorem 2. The previous tree-pattern trichotomy and cited unrestricted cycle results are not claimed here.

[L] R. E. Ladner, *The circuit value problem is log space complete for P*, SIGACT News 7(1) (1975), 18–20.

[Gold] L. M. Goldschlager, *The monotone and planar circuit value problems are log space complete for P*, SIGACT News 9(2) (1977), 25–29, DOI [10.1145/1008354.1008356](https://doi.org/10.1145/1008354.1008356). The classical XOR crossover is credited, including its description in [GHR, A.1.7]. We use an explicit track construction instead of importing a less precisely ordered planar source circuit.

[S] B. Stone, *The exact degree-five threshold for greedy triangle-free edge subgraphs*, 1 January 2027, companion manuscript, [immutable repository paper](https://github.com/blakestone-x/math/blob/52bb6a4e72754e39af6df19913878944c5d3fd1b/Theoretical-Computer-Science/Miyano-GreenlawHooverRuzzo-LexicographicTriangleFreeSubgraphs-ExactDegreeFiveComplexityThreshold-20270101/paper.md). The general degree-five splitter, relay and safe-identification argument are credited; the new cofacial wheel splitter and assembly are proven here.

The exact source p.226 and the current MFCS 2026 paper were directly consulted. Fresh targeted searches found no existing planar triangle-free greedy P-completeness result. The accompanying exact diagnostic checks the integer planar drawing of the wheel, both splitter inputs and all four swap inputs, and 16 full track-circuit instances with repeated and reversed operands. Every live degree and separation, all historical edge statuses in the final static graph, and the final bits passed (maximum 7,088 created vertices and 15,056 edges). Independent internal cold reviews (prior, discovery and root) of the full planar proof and revised wheel/degree-seven section passed. Raw WRS 14,045/AIRR 5,212 and fresh own recursive tree 4554a0cd found no exact match. Diagnostic: `Miyano-PlanarLF3Edge-WheelSevenExactTrackCertificate.js`. This completes the scoped gate without an absolute priority claim.
