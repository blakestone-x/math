# The exact degree-five threshold for greedy triangle-free edge subgraphs

Blake Stone — 1 January 2027

## Abstract

Miyano's 1989 work establishes that deciding whether an edge is selected by the ordered greedy triangle-free subgraph algorithm is P-complete on graphs of maximum degree six, whereas the maximum-degree-four case belongs to NC². Greenlaw, Hoover and Ruzzo retain the intervening maximum-degree-five case as Open Problem B.1.8 in their 1995 monograph. We prove P-completeness already for simple undirected graphs of maximum degree five, under deterministic logarithmic-space many-one reductions. The central ingredient is an explicit six-vertex ordered triangle gadget that splits a Boolean edge state into two independently transferable port states. A triangular relay renews the port degrees, and separation of active ports prevents unintended triangles even when the graph is assembled by identifying vertices. The resulting sharp degree boundary is conditional only in the usual interpretation of P-completeness as a parallel-complexity obstruction (P unequal to NC); the P-completeness theorem is unconditional. No planarity restriction on the input graph is claimed.

## 1. Source problem

Let \(G=(V,E)\) be a finite simple undirected graph with a total ordering \(e_1,\ldots,e_m\) of its edges. Starting with the empty edge set, process the edges in that order and keep an edge exactly when adding it does not complete a triangle with two edges already kept. Equivalently this computes the lexicographically first maximal triangle-free edge-induced subgraph, where membership of each earlier edge is preferred.

The decision problem asks whether a specified edge is kept. Write \(LFT_\Delta\) for the restriction to maximum degree at most \(\Delta\). The order is explicit input data, rather than an order we may choose after computing the graph. The term edge-induced means the selected edge set together with its incident vertices; retaining other vertices as isolated vertices changes no triangle.

Satoru Miyano, *The lexicographically first maximal subgraph problems: P-completeness and NC algorithms*, Mathematical Systems Theory 22 (1989), 47–73 [M], proves the degree-six hardness and degree-four NC² algorithm. R. Greenlaw, H. J. Hoover and W. L. Ruzzo, *Limits to Parallel Computation: P-Completeness Theory*, Oxford University Press (1995) [GHR], summarize these results in Appendix A.2.21, printed p.143, and explicitly put the degree-at-most-five case in Open Problem B.1.8, printed p.226. Their wording in that latter entry contains an apparent slip about cycles of size three or more. The precise definition in A.2.21, and the original title and cycle-specific classification, show that the target is *forbidding cycles of exactly length three*, not forbidding all cycles. Greedy all-cycle avoidance would instead be the ordinary greedy spanning forest algorithm. We solve the triangle problem as precisely defined in A.2.21.

The modern paper of Z. R. Hassan and E. Hemaspaandra, *The Complexity of Edge-Induced Greedy Subgraph Building Algorithms Within P*, MFCS 2026 [HH], Problem 1, defines the same greedy \(H\)-free edge-subgraph decision problem, credits Miyano's cycle hardness, and obtains a tree-pattern trichotomy. It does not state the degree-five threshold for triangles.

**Theorem 1.** \(LFT_5\) is P-complete under logarithmic-space many-one reductions. In particular the same holds for the problem of determining the complete greedy edge set (in the sense that computing it provides a P-hard decision function). Alongside the existing NC² algorithm for \(\Delta\le4\), this closes the degree-five gap from [GHR, B.1.8]. No unconditional separation of NC from P is being asserted.

Membership in P is immediate: maintain the accepted-edge adjacency matrix and, for each input edge, test whether its endpoints have a common neighbor in that matrix. We prove hardness by reducing a topologically ordered Boolean NAND circuit value instance with assigned input bits and one designated output. This is a standard P-complete problem under logarithmic-space reductions [L,GHR]. We will allow arbitrary fanout and repeated use of a value, and explicitly duplicate edge states within the degree budget.

## 2. Ordered partial graphs, live ports and a relay

We describe a construction that at intermediate stages has a finite simple graph and an edge-processing order on all edges built so far. Each built edge has a Boolean status: one if the greedy triangle-free algorithm accepts it, zero otherwise. We arrange the construction so that moving to a later stage does not retrospectively alter the status of any earlier edge. Appending new edges automatically has that property provided no old vertices are identified. We address controlled identifications in Section 4.

A normalized port is an ordered pair of distinct vertices \((a,b)\) joined by an already processed edge \(ab\), with degrees exactly three and two respectively in the current full graph. The value carried by the port is the status of \(ab\). When a port is used as an input to a gadget we retire it: it may not be reused except through the two outputs of the splitting gadget. Active normalized ports represent all currently available values. We maintain the stronger geometrical invariant
\[
 \operatorname{dist}_G(\{a,b\},\{a',b'\})\ge4
 \quad\text{for every two distinct active ports.}                 \qquad \text{(1)}
\]
Here distances between disconnected components are infinite. The distance uses the full graph built so far, including rejected edges. Thus no reliance on values or statuses enters the graph construction.

We first give a relay that moves a state entirely to fresh vertices, with prescribed sign (identity or negation) and enough residual degree budget for further processing.

**Lemma 2 (fresh normalized relay).** Suppose a processed edge \(ab\) has endpoint degrees at most three and four, respectively, in the current graph. With fresh vertices one can append an ordered graph that produces a normalized port, vertex-disjoint from the old graph, whose value is that of \(ab\) or its Boolean complement, as desired. All vertex degrees stay at most five, provided old degrees already did.

**Proof.** Let \(x\) be the status of \(ab\). Add a fresh vertex \(c\), process \(bc\) first, then \(ac\). The first edge is accepted because \(c\) is new and has no old neighbor. The second edge is accepted exactly when \(ab\) was not accepted, as the only possible common accepted neighbor of \(a,c\) is \(b\). Thus \(ac\) has value \(1-x\).

Add a second fresh vertex \(d\). Process \(ad\) first and then \(cd\). The first is accepted because \(d\) is new, and the second has status \(x\), as it completes a triangle exactly when \(ac\) was accepted. The new output \(cd\) has degrees three and two at \(c,d\), respectively. Indeed \(c\) has neighbors \(a,b,d\), and \(d\) has neighbors \(a,c\). The old endpoint \(a\) gained the two neighbors \(c,d\), and \(b\) gained just \(c\). Thus the final old degrees are at most five. This is the identity relay.

For negation append a third new vertex \(f\). Process \(cf\) first and then \(df\), so \(df\) has status \(1-x\). Its degrees at \(d,f\) are three and two. The previous \(c\) now has degree four, all other bounds are unchanged. The output is again entirely fresh. Each step is a triangle with exactly one fresh vertex and a prescribed old edge. No other triangle can affect the indicated decision since the fresh vertex has only its two indicated incident edges at that step. \(\square\)

An identity relay can be appended to any normalized port, since its degrees are three and two and hence within Lemma 2's bounds. It changes the old port endpoints into internal vertices and produces a completely fresh port. Every path from its new output vertex set to a vertex outside the relay's fresh vertices must go through a vertex of the old input port, so moving along a relay increases distance to disjoint old vertices by at least one. The two- or three-step relay has at least this distance property even when considered in a graph that will be extended by further disjoint private graphs. More precisely for two disjoint ports \(U,V\) and two disjoint fresh relays attached to them, a path between their new ports has length at least \(\operatorname{dist}(U,V)+2\) unless no such path exists. Iterating identity relays increases this lower bound. We will use two consecutive fresh relays to each split output (one with the appropriate sign, then one identity) to ensure a distance of at least five between them.

An initial prescribed bit is easy to realize. For one, take an isolated edge, which must be accepted. For zero, take a triangle on three private vertices, processing two edges first and designating the third, which must be rejected. The designated input edge has degrees at most two at both endpoints. Apply the identity relay to obtain a normalized port with the chosen bit. Each assigned input is realized in a separate component, so (1) initially holds.

## 3. Explicit bounded-degree splitter

Here is the key gadget. Suppose \((0,1)\) is a normalized active port, with current degrees \(3,2\) at 0 and 1. Its already processed edge has value \(x\). Add four private vertices numbered \(2,3,4,5\) and the following nine edges in exactly the displayed order:
\[
 45,\quad03,\quad02,\quad12,\quad15,\quad25,\quad13,\quad24,\quad35.
                                                               \qquad \text{(2)}
\]
No other edges of the gadget are added. The edges \(24\) and \(35\) are the two raw output edges.

**Lemma 3 (splitter).** The greedy statuses of the edges in (2), from left to right, are
\[
\begin{array}{c|rrrrrrrrr}
x&45&03&02&12&15&25&13&24&35\\\hline
0&1&1&1&1&1&0&1&1&0\\
1&1&1&1&0&1&1&0&0&1 .
\end{array}                                                     \qquad \text{(3)}
\]
The raw outputs are disjoint and have values \(1-x,x\), respectively. Their unordered endpoint degree pairs are \(\{4,2\},\{4,3\}\), and the degrees of the original endpoints after adding the gadget are at most five.

**Proof.** All edges of (2) involve at least one fresh vertex. As a consequence, a common accepted neighbor for an edge being processed can only be one of the gadget vertices: a fresh vertex has no adjacency to any outside vertex. The only old edge between the two shared vertices is \(01\). The table therefore holds uniformly over all outside graphs.

For an explicit check, the first three displayed edges are accepted. At \(12\) the only previously available triangle is \(012\), so its status is \(1-x\). Edge \(15\) is accepted, since its endpoints at this step have no common accepted neighbor. At \(25\) the only possible earlier triangle is \(125\); hence its status is \(x\). At \(13\) the only previously available triangle is \(013\), giving status \(1-x\). At \(24\) the only available triangle is \(245\), giving status \(1-x\). At \(35\) the only available triangle is \(135\), giving status \(x\). This proves (3).

The complete adjacency lists within the gadget, including \(01\), are
\[
\begin{array}{c|l}
0&1,2,3\\
1&0,2,3,5\\
2&0,1,4,5\\
3&0,1,5\\
4&2,5\\
5&1,2,3,4 .
\end{array}                                                     \qquad \text{(4)}
\]
Thus 0 gains two neighbors and 1 gains three. Their old degrees were three and two, so both new degrees are exactly five. Vertices \(2,3,4,5\) have degrees \(4,3,2,4\), respectively. The output degree pairs are as stated. \(\square\)

To split an active normalized port into two active normalized ports both carrying its original bit \(x\), apply the negation relay of Lemma 2 to the raw output \(24\), orienting it with lower-degree endpoint 4 first, and the identity relay to \(35\), with lower-degree endpoint 3 first. Append another identity relay to each of these new ports. The raw outputs are vertex-disjoint, so the attachments consume degree budgets independently. Fresh vertices are separate for the two branches. Each old raw output's higher degree is four, lower is at most three, so both applications are legal. The final outputs are normalized with the correct value \(x\).

The initial raw output sets are disjoint, so their distance is at least one. Applying two successive relays to each branch yields distance at least \(1+4=5\) between the final port sets. Any path that could reach another active port must leave the new gadget through the retired input endpoints; their original distance to any other active port was at least four. There cannot be a shorter path between two old outside ports through this gadget: such a path enters and leaves via endpoints of the existing edge \(01\), and can be replaced by a walk using that edge or a length-zero stay. Thus this construction preserves invariant (1) and does not change other active ports' degrees or statuses. It produces two distinct usable copies, not merely two edges on the same constrained endpoints.

## 4. Safe NAND by identifying separated endpoints

For two distinct active normalized input ports shall write \((a,b)\) and \((c,d)\), with degrees
\[
 \deg a=\deg c=3,\qquad \deg b=\deg d=2.
\]
Their values are \(x,y\). Invariant (1) guarantees their distance is at least four in the entire current graph. Identify \(b\) with \(c\), calling the resulting vertex \(w\). Then append the new edge \(ad\) to the processing order.

We first establish a graph fact that makes this operation legitimate in a reduction to a single static input graph.

**Lemma 4 (triangle-preserving distant vertex identification).** If two vertices \(b,c\) of a simple graph have distance at least four or are disconnected, identifying them produces a simple graph, with no edge duplications, and induces a bijection on its set of triangles (old edges correspond bijectively to new edges).

**Proof.** No edge joins them, and they have no common neighbor; hence no loops or parallel edges arise. A triangle in the quotient avoiding the merged vertex already existed. A triangle using the merged vertex consists of an edge \(uv\) between two unmerged vertices and two incident edges \(wu,wv\). If the latter edges both came from the same original vertex, that triangle existed. If they came one from each, there was a path of length three from \(b\) to \(c\), impossible. Conversely every old triangle survives, and two old triangles cannot become identical since an identical pair would entail common neighbors of \(b,c\). \(\square\)

In particular, all earlier-edge statuses survive such an identification: the greedy algorithm tests only whether a triangle is completed by the newest edge and two earlier accepted edges, and the entire triangle relation on earlier edges is unchanged. This statement applies to the full earlier graph, not just to accepted edges.

In the quotient the vertex \(w\) has degree \(2+3=5\). The endpoints \(a,d\) were originally nonadjacent and still are before the insertion. Their unique common graph neighbor is \(w\): any other common neighbor would give an old path of length two from one active port to the other, contrary to (1). Thus the new edge \(ad\) is accepted if and only if the two input edges \(aw,wd\) are not both accepted, i.e.
\[
 \text{value}(ad)=\operatorname{NAND}(x,y)=1-xy .                 \qquad \text{(5)}
\]
After adding \(ad\), the degrees at \(a,d\) are four and three. The identity relay, with \(d\) first and \(a\) second, normalizes the output to degrees three and two, without exceeding five anywhere.

This NAND operation consumes the two input ports. Neither is active afterwards. It changes no other active port's degrees. To see that it preserves their separation, note that any path from an outside active port to a vertex of the two retired input ports was originally of length at least four. In the quotient and after adding the edge \(ad\), all new transitions between these two retired port sets occur inside their union, now with one identified vertex. A path from an outside active port entering this union must still take at least four steps to its first entry, since until entry it uses only old vertices and edges. For two outside active ports, any path through that union must take at least four steps at each end. Paths avoiding it are unchanged. The private relay has no connections other than the two retired vertices \(a,d\), so it cannot shorten these distances. Any path from its fresh output to an outside active port must first exit into the retired input union and then take at least four more steps. This proves (1) again.

There is one further reason for using the distance four, rather than merely disjoint endpoints. Our graph is constructed in abstract chronological order with identifications, but it must ultimately be a single graph with a single edge order. Every identification in the construction is between vertices that at that time have distance at least four in the full built graph. Lemma 4 proves that all triangle incidences among edges built so far remain exactly unchanged. All appended edges have a strictly later position in the total order. Therefore by induction on construction stages, if the final graph is run from its empty edge set through the final order, the statuses of all earlier edges agree with those computed at their original stage. No later vertex identifications can create an unnoticed earlier triangle.

## 5. Circuit simulation and logarithmic space

Take a circuit whose gate list is already topologically ordered, with assigned input constants, two-input NAND gates, and designated output. Each occurrence as one of a gate's two operands is treated as its own use, even if the operands are the same gate. Also count the designated final readout as one use of the output gate. Let \(r_j\) be the number of uses of the value of gate \(j\).

Create an initial normalized port for each input bit as in Section 2. Whenever a node's value is produced (whether input or NAND output), if \(r_j\ge2\), apply the splitter \(r_j-1\) times in a chain: one split output is reserved for the first as-yet-unassigned use, and the other becomes the next port to split, until there are \(r_j\) distinct ports. Assign these ports to uses in the fixed order of the operand occurrences in the circuit input, followed, if applicable, by the final readout occurrence. If \(r_j=1\), use the original port directly. If \(r_j=0\), simply retire it unused. All uses have equal value by Lemma 3 and its normalization. Each is a distinct normalized port and may only be consumed once. During this chain the active-port separation invariant is maintained, including separation from every previously reserved port.

In topological order for every NAND gate combine its two assigned active operand ports by the construction of Section 4. The ports are distinct even when the two operands originate in the same circuit node. By induction the value of its resulting normalized port is precisely the circuit value at that node, and the logical values of all live ports agree with their designated circuit uses. Carry out its own splitter chain and reserve output ports for its future uses. At the end, the port reserved for the final readout still exists, is normalized, and carries the designated bit. Its edge is the target edge in the constructed graph.

The final graph is simple and has maximum degree five by all degree and identification checks in Sections 2–4. The greedy computation in this graph, with edges in their exact construction order, has the statuses computed in the circuit simulation, by the preservation argument after Lemma 4. Thus the target edge is accepted if and only if the designated circuit bit is one.

We now spell out why this is a logarithmic-space many-one reduction, not merely polynomial time. The input is an explicit topologically ordered circuit on \(N\) nodes. There are at most \(2N+1\) uses in total, counting a final readout, so there are \(O(N)\) NAND and splitter modules. Each module has a fixed number of edges and fresh vertices. We can label every private vertex by a tuple of its creating node number, module number within that node, relay index, and vertex index inside that constant-size module. This uses \(O(\log N)\) bits. Labels identifying input-port endpoints of a module are references to the appropriate earlier labels, not new vertices.

For each node \(j\), the number \(r_j\), and the rank of any occurrence of \(j\) among its uses, can be computed by scanning the circuit with two counters, storing the node and the occurrence under consideration. Thus a port assigned to a given use is directly a named output of a particular splitter (or of the gate's producing module when there is only one use). In a splitter chain each continuing port is the output of the immediately previous module. Every module can therefore obtain its input port labels by simple counters and scans; no evaluation of circuit gates is involved. The sign and orientation in a relay are fixed by its template and the fixed endpoint degrees, independent of the Boolean value.

The only operation identifying two existing vertices is the NAND identification of \(b,c\). Both are endpoints of distinct normalized active ports, and both are permanently retired when used in this operation. The output normalized port of a NAND is entirely fresh. A port that is reserved for a circuit use is never reused as an input to a splitter or another use. Thus no original vertex label belongs to two nontrivial identification pairs. Each nontrivial quotient class contains exactly two labels, not a chain of labels of potentially hard-to-compute connectivity. Input endpoints of a splitter module and intermediate relays are mere references to the same labels, not new labels subsequently being identified. To emit the final graph, a logarithmic-space transducer may enumerate the module list and all edges within each module in chronological order. For any endpoint label it scans the full list of prescribed NAND identification pairs, computed as above, replacing the label by the lexicographically smaller of the two labels if a pair contains it. If no pair contains it, the label remains unchanged. This is the final quotient representative. It can translate the readout edge in the same way. It can emit the vertex list by analogous enumeration of canonical labels, with logarithmic-space counters only. This completely implements the reduction with deterministic logarithmic workspace and linear output graph size (up to the bit representation of vertex names).

For completeness, the topologically ordered NAND basis is P-hard under logspace many-one reductions. The classical circuit-value simulation of a deterministic polynomial-time Turing machine builds the time-space tableau Boolean circuit in chronological order using logarithmically many counter bits; each local transition is a constant-size Boolean function. Replace each local Boolean gate with a constant-size NAND circuit, also listed in topological order. Assigned input constants encode the machine's actual input bits. This is the standard Ladner circuit-value construction [L], as detailed in [GHR, Chapter 6 and Appendices A.1.2/A.1.5], and does not presuppose the solution of a graph problem. Our graph transducer composes with this standard reduction. This proves the claimed P-hardness and finishes Theorem 1.

## 6. Consequences and exact scope

The degree-five proof supplies an explicit sharp transition between the known degree-four parallel upper bound and P-completeness. The decision language remains in P on arbitrary ordered graphs; unlike NP-hardness, P-completeness is a statement about the parallel computational complexity of this *particular greedy construction*, not about existence of a maximum triangle-free subgraph or approximation of its maximum size.

The proof is unconditional. Assuming P unequal to NC, no polylogarithmic-time polynomial-processor algorithm computes this exact greedy decision on graphs of maximum degree five; this last statement is the usual conditional implication of P-completeness. The source also asks about planar graphs. The splitter has a small graph, but the arbitrary circuit interconnections in Section 5 are not proven planar. We do not claim to settle the planar restriction. The minimum degree bound, on unrestricted simple graphs, is resolved as a complexity-class threshold in the precise sense above.

The accompanying finite diagnostic independently enumerates the two input cases of (2) and the four cases of (5), then checks 1,128 full circuit instances (all assignments on 60 deterministic pseudo-random circuit structures). It tests the exact relay values, live-port degrees and graph distances, full static graph simplicity, all earlier-edge statuses, and output bits. The run passed, with at most 330 created vertices and 682 edges per circuit. The proof itself is the explicit table and structural invariants; no random search or experiment is needed to infer a theorem.

## References and prior scope

[M] S. Miyano, *The lexicographically first maximal subgraph problems: P-completeness and NC algorithms*, Mathematical Systems Theory 22 (1989), 47–73. DOI 10.1007/BF02088292. [Bibliographic record](https://dblp.dagstuhl.de/rec/journals/mst/Miyano89.html). The degree-six P-completeness and degree-four NC² upper bound are credited via [GHR]'s direct handbook statement; no new credit for them is sought.

[GHR] R. Greenlaw, H. J. Hoover, W. L. Ruzzo, *Limits to Parallel Computation: P-Completeness Theory*, Oxford University Press, 1995. [Direct author-hosted monograph PDF](https://homes.cs.washington.edu/~ruzzo/papers/limits.pdf), printed pp. 143 and 226, Appendix A.2.21 and B.1.8; also Chapter 6 and Appendix A.1.2/A.1.5 for the topologically ordered circuit value problem. These actual pages were directly consulted. The degree-five gap is explicit at B.1.8. The phrase in B.1.8 about cycles of size three or more is reconciled with the exact cycle-length definition in A.2.21; our proof concerns triangles only.

[L] R. E. Ladner, *The circuit value problem is log space complete for P*, SIGACT News 7(1) (1975), 18–20. Classical source, also credited directly by [GHR].

[HH] Z. R. Hassan and E. Hemaspaandra, *The Complexity of Edge-Induced Greedy Subgraph Building Algorithms Within P*, MFCS 2026, LIPIcs 386, 92:1–92:17, [DOI 10.4230/LIPIcs.MFCS.2026.92](https://doi.org/10.4230/LIPIcs.MFCS.2026.92), [actual text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.92/LIPIcs.MFCS.2026.92.html), §1 Problem 1 and Theorem 2. Their current tree-pattern trichotomy and citation of Miyano's cycle hardness are explicitly credited; the degree-five triangle threshold is not part of that theorem.

Current targeted author/source and exact degree-five triangle-free greedy searches found the explicit 1995 problem and the 2026 tree-pattern paper, with no matching degree-five result. The modern online P-completeness compendium at https://yancouto.github.io/p-completeness-compendium/problems/lf3edge/ still lists B.1.8, citing Miyano and the 1995 book. Broad WRS/AIRR metadata searches found no exact result, and cached full own-tree aliases found no match. Independent internal mathematical cold reviews (discovery and root) checked the complete proof, and the exact diagnostic passed. Fresh own recursive tree 4554a0cd found no matching result; the prior reviewer independently checked current primary and raw WRS 14,045/AIRR 5,212 records. This completes the scoped gate without an absolute priority claim.
