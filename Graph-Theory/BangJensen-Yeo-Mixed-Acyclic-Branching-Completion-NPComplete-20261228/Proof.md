# Complexity of both mixed acyclic branching-completion questions: exact NP-completeness on simple mixed graphs

Candidate complete answers to Bang–Jensen–Yeo Problem 5.4 and immediately following mixed-graph question, three independent mathematical/source audits passed. Jørgen Bang-Jensen and Anders Yeo, Acyclic orientations of mixed graphs, arXiv:2609.32403v1 (26 September 2026), https://arxiv.org/html/2609.32403v1 §5 lines158–185. The unversioned abstract still v1 and states question; SSRN 7615265, posted 15 October, https://ssrn.com/abstract=7615265 likewise retains question. Exact primary source definition is connected in the underlying undirected sense, not strong directed residual connectivity (a nontrivial acyclic directed graph cannot be strongly connected). Problem 5.4 asks complexity of an acyclic completion containing a non-separating out-branching. The following paragraph separately asks complexity of acyclic mixed completion containing a pair of arc-disjoint out- and in-branchings. The paper establishes P for initially fully directed acyclic digraphs (Theorem 5.3, fixed-DAG matroid intersection) and credits earlier 2012 arbitrary digraph nonseparating NP-completeness (Theorem 5.2). Its Theorem 3.2 gives NP-completeness of bipolar acyclic completion with prescribed roots via BETWEEnNESS; that earlier result is explicitly used in our second proof. No claim for purely undirected graphs or the source's unresolved good orientations of undirected 2T-graphs.

Current conventional exact source ID, author/title and problem text searches returned source and mirrors, recent 2026 publication lists, related earlier 2021/2022 good orientation theory, no later result resolving either mixed question. Repository default-branch exact ID search returned zero; broad Bang/Jensen/Yeo/acyclic/mixed and nonseparating/out/branching search returned unrelated papers, observed commit 8db7649538499d8ba5fbbee28fc1a0539c6def0b. Current indexed Diderot/WRS/AIProofWatch/certXiv/trureturing searches no matching proof. Priority provisional; direct live registry follow-up returned no exact matching paper, and independent mathematical/source audits passed. No first external acceptance claim.

## 1. Statements and definitions

A simple mixed graph has at most one adjacency of either kind between each pair of distinct vertices, no loops, some adjacencies fixed directed arcs and others unoriented edges. The input is acyclic when the fixed-arc digraph is acyclic. A completion assigns a direction to each unoriented edge; an acyclic completion has no directed cycle. An out-branching is a spanning directed tree whose root reaches every vertex; an in-branching is a spanning directed tree every vertex can use to reach its root. A non-separating out-branching leaves the full vertex set connected in the underlying undirected graph after deleting its arcs.

Theorem A. Deciding whether an acyclic simple mixed graph admits an acyclic completion with a non-separating out-branching is NP-complete. Hardness holds even with a distinguished vertex s having no initial incoming arc or unoriented incident edge, so that the root is necessarily prescribed.

Theorem B. Deciding whether an acyclic simple mixed graph admits an acyclic completion with an arc-disjoint spanning out-branching and in-branching is NP-complete, with or without prescribed distinct roots. Hardness holds with a distinguished vertex s having no initial incoming arc or unoriented incident edge and another distinguished vertex t having no initial outgoing arc or unoriented incident edge.

Both decisions lie in NP: provide an orientation and indicated branchings; verify topological ordering, each branching's directed spanning-tree property, and underlying residual connectivity or arc disjointness in polynomial time. We prove hardness separately.

## 2. Problem 5.4: the nonseparating condition supplies the missing reverse betweenness inequality

BETWEENNESS is NP-complete (Garey and Johnson [MS1], as cited and used in the source Theorem 3.2). Input finite set W and triples (a,b,c) of distinct elements. Ask whether a linear order has a<b<c or c<b<a for every triple. Degenerate repeated-entry constraints can be excluded in the usual strict problem, or preprocessed as no-instances. Assume W nonempty. Add one global root s, and keep one original vertex per element of W.

### 2.1 Base gadget

For each original v independently add two private vertices p_v,q_v; use all six adjacencies of K4 on (s,p_v,q_v,v), each fixed forward in this displayed order. This ensures s reaches v and the private vertices in a candidate branching via s→p_v→q_v→v. The three unused arcs s→q_v, s→v, p_v→v form a spanning tree of the same local K4, so all such vertices connect to s in the residual underlying graph. No other adjacency touches p_v,q_v.

### 2.2 Early endpoint gadget

For each triple (a,b,c), add private x with two unoriented edges a-x,c-x, and fixed arc x→b. No further adjacency touches x. Since s has no initially incoming arc or unoriented incident adjacency, any spanning out-branching must root at s. Thus x needs an incoming branch arc from a or c. In any topological order of a feasible completion, at least one endpoint therefore precedes x, and x precedes b: at least one endpoint precedes b.

### 2.3 Late endpoint gadget

Use seven new private vertices: S={y0,y,h,u_a,u_c} and external z_a,z_c. All these names are private to the triple (even if an original endpoint repeats in another triple). The exact fixed arcs are

b→y0,
y0→y, y0→h, y→h,
s→u_a, s→u_c,
u_a→z_a, u_c→z_c,
z_a→a, z_c→c.

The four unoriented edges are y-u_a,y-u_c,h-u_a,h-u_c. There are no further adjacencies touching the seven private vertices. The three directed arcs b→y0,u_a→z_a,u_c→z_c must belong to any spanning out-branching rooted at s because y0,z_a,z_c each have exactly one possible incoming arc (no unoriented edges incident).

The cut δ(S) of the underlying graph consists of exactly those three forced branching arcs and the two root arcs s→u_a,s→u_c. The complementary graph after deleting the branching must be connected; hence at least one of those two root arcs is unused. For such an index i∈{a,c}, the nonroot vertex u_i needs an incoming branching arc from y or h (its own arc to z_i is outgoing, and these are all its other adjacent vertices). Because b→y0→y and b→y0→h are fixed, a topological ordering of the completion then yields

b<y0<y or h<u_i<z_i<i.

Hence at least one endpoint lies after b. Combined with the early gadget, the restriction of that topological ordering to W is a strict betweenness order. This necessity uses only connectivity of the residual cut and each private vertex's local incident set, not a hypothetical orientation of the residual tree.

### 2.4 All inputs are simple and initially acyclic

Every adjacency appears in one local gadget only, with all private vertices distinct; base adjacency s-v appears once per global vertex. The only undirected edges are the two early and four late per triple. The fixed digraph is acyclic: place s first, all p_v,q_v and u_i,z_i next in their required local order, then all x (which have no fixed incoming arc), then all original vertices W, then all y0,y,h in required local order. No fixed arc runs from any y or h toward u_i; those four adjacencies are unoriented. This explicit topological order exists regardless of betweenness feasibility. Size: 1+3|W|+8|C| vertices, 6|W|+17|C| adjacencies (early 3 plus late 10 fixed and 4 unoriented per triple). The underlying graph is connected; no isolated gadgets.

### 2.5 Sufficiency

Given a strict satisfying order on W, place s first. For every base gadget insert p_v<q_v in the interval (s,v). For each triple let e be its earlier endpoint and l its later endpoint, so e<b<l. Insert x strictly between e and b. In the late gadget insert b<y0<y<h<u_l<z_l<l. Insert s<u_e<z_e<e. All constraints are compatible with the original order, as the private vertices have only the indicated relations across original vertices. For example assign real coordinates to originals after coordinate0 for s and pick distinct auxiliary reals in the specified open intervals, inserting finitely many vertices. Orient every unoriented edge forward in the resulting order; fixed arcs already forward. This is acyclic.

Select the following branching arcs:
- each base path s→p_v→q_v→v;
- each early e→x;
- each late b→y0, y0→y, y→h, y→u_l, s→u_e, u_l→z_l, u_e→z_e.

All are forward in the order and every vertex except s receives exactly one selected incoming arc; s receives none. A finite acyclic directed graph with this indegree pattern is a spanning out-branching (follow predecessors to the unique indegree-zero root). No other selected arcs.

Verify residual weak connectivity explicitly. Base residual arcs s→q_v,s→v,p_v→v connect every base vertex to s. Each early x connects to b by unused x→b. Each external z_i connects to original i by unused z_i→i. The late set S is connected in the residual through unused edges y0-h,h-u_l,h-u_e,y-u_e, and connects to s through unused s→u_l. These five edges connect all five vertices S plus s: y0 to h, h to both u_i, u_e to y, u_l to s. Direction does not matter by the source definition. All residual vertices connect to s, proving nonseparation. This proves Theorem A.

## 3. Second mixed question: arc-disjoint out- and in-branchings

The source's own Theorem3.2 is NP-complete bipolar completion with fixed source s and sink t (lines90–107). Its hardness instances contain fixed arc s→v and v→t for each original W vertex, and no other adjacency incident to s,t; the Betweenness auxiliary vertices elsewhere only enforce local constraints. In particular s has no incoming or unoriented incident adjacency, t has no outgoing or unoriented incident adjacency. We may reduce directly from this hard family, which is acyclic and simple.

For each adjacency with endpoints a,b in the source instance M, add two private vertices p,q so the four vertices a,b,p,q form a K4. Retain the original direct adjacency exactly as fixed or unoriented; all other five edges are initially unoriented, except that if s or t is an endpoint, orient all its newly incident edges away from s or toward t respectively. This enforces the root property and preserves acyclicity of the initially directed part: no private vertex has a directed continuation except the possible path s→private→t, and in the source there is no fixed path into s or out of t. More directly source fixed arcs are acyclic and any such new arcs enter/leave private vertices only as above, so none is on a directed cycle. Simple graph, exactly two new vertices and five additional adjacencies per original adjacency.

### 3.1 Forward implication

Suppose M has a bipolar acyclic completion D with unique source s and sink t. Every vertex is reachable from the unique source and reaches the unique sink (follow predecessor/successor in a finite DAG). Thus choose any spanning out-branching B+ of D rooted at s and any spanning in-branching B− rooted at t; they need not be arc-disjoint.

Take a topological ordering of D. On each adjacency, rename endpoints as a before b in this order and place private p,q in the order a<p<q<b, consistently by choosing distinct real values in the corresponding open interval. Complete the K4 edges forward in this global order. This respects all preoriented arcs, including incident s/t arcs, and is acyclic.

Each such local DAG K4 has disjoint directed patterns

out pattern O={a→p,a→q,p→b},
in pattern I={a→b,p→q,q→b}.

Always select a→p,a→q for the global out-branching, and p→q,q→b for the global in-branching. Select additionally p→b for the global out-branching if and only if the original completed arc a→b belongs to B+. Select additionally a→b for the global in-branching if and only if that original completed arc belongs to B−. Thus the two selected sets are arc-disjoint locally and globally, even when an original arc belongs to both B+ and B−.

Every private vertex receives exactly one incoming selected out-arc and has exactly one outgoing selected in-arc, always. For every original v other than s, its unique original B+ incoming arc was replaced by a two-step path through its corresponding p; hence v receives one selected incoming out-arc, and s receives none. Similarly every original v other than t has one selected outgoing in-arc corresponding to its original B− arc (direct), and t has none. Both selected directed graphs are acyclic as subgraphs of the completion; the unique-root degree patterns prove each is the required spanning branching. Connectedness of private vertices is not lost when the original adjacency is absent from either B+,B−: private vertices still get their assigned local arcs from a and toward b, and a,b are already connected by the global unique-root condition.

### 3.2 Reverse implication

Suppose the enlarged graph has an acyclic completion with arc-disjoint out-/in-branchings, not necessarily specified roots. The enforced no-incoming s and no-outgoing t imply those are the respective roots; the same holds trivially when roots prescribed. Restrict any topological order to original vertices, orient every original edge forward, and preserve original arcs (retained direct adjacencies respect them). For any original vertex v≠s, follow the out-branching path from s to v backwards until the preceding original vertex a is encountered (at least s). If the final step is a direct original arc, then a is an original neighbor before v. Otherwise the segment between consecutive original vertices a and v consists entirely of private vertices; because private vertices of distinct adjacency gadgets are never adjacent, that segment lies in a single K4 with endpoints a,v. Thus there is an original adjacency a-v and a precedes v. By the same argument following the in-branching forward from any original v≠t, the next original vertex b is a neighbor after v. The restricted orientation has every nonroot v≠s with an incoming arc and every nontarget v≠t with an outgoing arc; s,t have no opposite arcs in the hard source family. Therefore it is a bipolar acyclic completion of M. This proves the reverse implication (disjointness not even necessary for this direction).

Theorem B follows, for both prescribed and unprescribed root variants. No claim is made that a purely undirected graph with two edge-disjoint spanning trees always has a good acyclic orientation; the source highlights this separate problem as difficult, and the fixed arcs are essential to our reduction.

## 4. Verification/scope

The proofs are explicit local certificates, not empirical hardness or arbitrary directed cyclic reduction. The first exploits the nonseparating requirement to impose a reverse betweenness inequality without imposing an in-branching. The second uses a disjoint local K4 double routing to lift overlapping branchings, while restricting any feasible enlarged order back to a bipolar original one. Both are linear-size reductions and settle the exact mixed completion decisions at NP-completeness even for simple initially acyclic instances. No external announcement or first priority claim pending dual independent reviews.
