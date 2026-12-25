# Directed distance-count matrices and network-portrait inverse feasibility are strongly NP-complete

**Manuscript candidate for independent mathematical review (25 December 2026).** No external priority or acceptance claim.

## 1. Questions and definitions

Boldi, Prezioso, Furia and Stewart, *Recognizing distance-count matrices*, PLOS ONE 21 (2026), e0352427, DOI [10.1371/journal.pone.0352427](https://doi.org/10.1371/journal.pone.0352427), earlier arXiv:2508.18857, establish strong NP-completeness for recognition of undirected distance-count matrices in Theorem 5.5 and Corollary 5.6. Their final paragraph on p. 26 explicitly leaves the general directed case open. They also explain why the undirected reduction does not itself imply the directed result; indeed the same target matrix can have a nonsymmetric realization even for a negative three-partition instance. We give a different reduction that forces the entire directed realizing graph.

For a finite loopless simple directed graph G on n vertices, let d(u,v) be the directed shortest-path length, infinite if there is no path. Write
```
D_{v,k} = #{u : d(u,v)=k},        0<=k<=n-1.
```
This is the inbound DCM, exactly the convention of Boldi et al., Definition 4.1 and page 4. (With the outbound convention the results follow by reversing arcs.) The cumulative DCM (CDCM) has entries sum_{j<=k}D_{v,j}. The incremental and cumulative forms are equivalent by integer differencing. We recognize a given nonnegative integer matrix of dimensions n times n as a DCM, allowing its rows to be prescribed on labeled vertices or only up to permutation (the two formulations are equivalent by relabeling).

The network portrait
```
B_{k,h}=#{v : D_{v,k}=h}
```
retains only the multiset of each shell-count column, not the relationships between the entries in one row. Bagrow, Bollt, Skufca and ben-Avraham, *Portraits of complex networks*, EPL 81 (2008), 68004, [cond-mat/0703470v2](https://arxiv.org/abs/cond-mat/0703470), p. 5 (printed p-5) explicitly ask the inverse question of constructing random networks represented by a given portrait. We settle a computational feasibility prerequisite, not an exact sampler for a known realizable portrait. For both general directed and general undirected graphs, we show even recognition is strongly NP-complete. Undirected distances are ordinary shortest paths, infinite between components. We use the version with zero counts recorded in every shell and empty rows beyond the maximum finite distance. This agrees with the padded convention in Bagrow–Bollt, *An information-theoretic, all-scales approach to comparing networks*, Applied Network Science 4 (2019), 45, DOI [10.1007/s41109-019-0156-x](https://doi.org/10.1007/s41109-019-0156-x).

We prove hardness for explicit integer count tables with polynomially bounded entries (indeed all entries at most n). One can also store the tables by listing the n counts in each shell, or omit the trailing all-zero DCM columns and deterministic portrait rows concentrated at zero. The explicit formats are polynomially equivalent.

**Theorems.** (A) The directed DCM and directed CDCM recognition problems are strongly NP-complete. This holds even for candidate tables with all positive finite distances at most three whose every realization, if any, is a single sink-directed tree of depth three.

(B) Directed inbound network portrait recognition is strongly NP-complete under the same restrictions. In particular forgetting the associations between shell counts at one vertex does not remove computational hardness.

(C) Undirected network portrait recognition is strongly NP-complete even for candidate tables with all positive finite distances at most four whose every realization, if any, is a forest consisting of trees of diameter four. We do not assert the connected-only version.

In all cases a realization certificate is an adjacency matrix; breadth-first searches starting from every vertex in the reversed digraph (or the original undirected graph) verify all entries in polynomial time. For CDCM, use cumulative counts. Thus only strong NP-hardness needs proof.

## 2. Shared source problem

Use strongly NP-complete 3-PARTITION. An instance consists of 3m positive integers a_1,...,a_{3m} with sum mt and t/4<a_i<t/2; it asks whether they can be split into m disjoint triples of sum t. Strong hardness permits working with instances whose numeric magnitudes are polynomially bounded in their input size (or equivalently unary-encoded instances). See Garey and Johnson, *Computers and Intractability*, 1979, problem SP15. For the undirected portrait proof below, use the distinct-integer restriction, strongly NP-complete as explicitly recorded and justified in Boldi et al., Theorem 5.3; we credit that source's prior distinct 3-PARTITION restriction. For either reduction we may take m>=4: fewer bins give at most nine items, and are directly decidable by enumerating a fixed finite set of partitions. If a formal many-one reduction receives such an instance, output a fixed realizable or nonrealizable count table accordingly. We can scale every a_i and t by the same positive integer polynomial in m without changing the answer or strong hardness. In sections 3–4 choose the scale so each a_i>4m+1 and t>4m+1.

## 3. Directed recognition: a forced sink

Put n=mt+4m+1. The n DCM rows, with trailing zeros omitted, are:
- mt rows (1,0,0,0), called leaves L;
- for each i one row (1,a_i,0,0), called item I_i;
- m rows (1,3,t,0), called bins P_j;
- one row (1,m,3m,mt), called sink s.

The names only indicate prescribed counts, not any assumed adjacency. If a partition exists, divide the mt leaves into labeled disjoint sets L_i of size a_i, add arcs L_i→I_i, add an arc from each I_i to its assigned bin, and from every bin to s. The resulting graph is a tree oriented toward its root s, with all leaves of depth three. All the above DCM rows follow by inspection.

Conversely, suppose an arbitrary loopless digraph realizes the table. Write S_k(v)={u:d(u,v)=k}, so S_1(v) is the set of immediate predecessors. The elementary inclusion for every k>=2 is
```
S_k(v) subseteq union_{u in S_1(v)} S_{k-1}(u).                 (1)
```
Indeed the penultimate vertex on a shortest path of length k is a predecessor u, and the prefix is a shortest path to u, or there would be a shorter path to v. No directed acyclicity is assumed in (1).

The mt vertices at distance three from s each come from a distance-two shell of one of its m predecessors. Among all vertices other than s itself, only the m bins have a nonempty distance-two shell, with exactly t vertices each. A loop at s is prohibited. Thus
```
mt <= sum_{u in S_1(s)} |S_2(u)| <= mt.
```
Equality forces S_1(s) to consist of all m bins.

Next the 3m vertices at distance two from s must lie in the union of the immediate predecessor sets of these bins. These are m sets of cardinality three, so (1) is an equality in the cardinality bound. Those sets are pairwise disjoint and their union is exactly S_2(s). In particular none is a bin or s, as those have distances one or zero to s. They consist solely of items and leaves.

For a bin b, its t vertices at distance two lie in the union of the immediate predecessor sets of its three predecessors. A leaf has none; an item has a_i<t/2. If one predecessor were a leaf the union could contain at most two sets of sizes strictly less than t/2, an impossibility. Hence every predecessor is an item. They exhaust all 3m items, each used once.

Finally each distance-three vertex of s has a penultimate bin and a distance-two predecessor item along a shortest path, and is therefore a member of an immediate predecessor set of an item. The union of all these sets has cardinality at most sum_i a_i=mt; the distance-three shell has cardinality mt, so equality forces the sets pairwise disjoint, with union S_3(s). This is exactly the set of all leaves, the other vertices being s, the bins, and the items, already in shells zero, one and two. Thus each item's predecessors are exactly a disjoint set of a_i leaves.

The only incoming arcs at any vertex have now been enumerated. In particular no extra arcs, including directed cycles, are possible. For each bin, its distance-two set consists of the disjoint leaves of its three item predecessors, so its size t says their a_i sum to t. This yields the required partition.

This proves (A) in both DCM and cumulative formats, since n is polynomial in the size of the strongly restricted 3-PARTITION instance and all entries of the explicit n-by-n table are at most n. Membership in NP was noted above.

## 4. Directed portrait recognition without row association

Take the column histograms of the table in section 3. A positive instance again has the tree realization. We prove that *every* graph with those histograms has exactly the DCM rows prescribed there, up to relabeling.

There is a unique vertex s with mt predecessors at distance exactly three. The histogram of third-shell counts has mt once and zero elsewhere. The union of its first and second shells is disjoint from its third shell and itself, so their combined cardinality is at most n-1-mt=4m. Its possible first-shell counts, by the histogram, are 0,3,m,a_i, and each a_i>4m+1. By (1), mt<=|S_1(s)| t, because every second-shell count in the prescribed histogram is at most t (we scaled t>4m+1>3m). Hence |S_1(s)|>=m>3. Its only permissible first-shell count is m; moreover exactly one vertex has count m. Its second shell is nonempty, since a nonempty third shell implies a nonempty second shell. Its second-shell count is at most 3m, and the allowed counts are 0,3m,t. Thus it is 3m.

The other vertices with positive second shell are exactly m vertices with count t. The cardinality chain in section 3 forces these to be precisely the immediate predecessors of s. Each of their own immediate predecessors has distance at most two to s (or is s itself). Their total number is therefore at most 1+m+3m=4m+1. Such a vertex with t as its second count has nonzero first count, cannot have first count a_i>4m+1, and cannot have first count m because s is the only such vertex. Its first count must be 3. These are all m vertices of that degree.

All remaining vertices now have second and third counts zero, and the remaining degree counts are exactly mt zeros and the multiset of a_i. Hence the full row associations are reconstructed. Section 3 applies verbatim. This proves (B) for either inbound or outbound directed portraits.

## 5. Undirected network portraits

Here use the distinct-integer form of 3-PARTITION. Take all a_i and t divisible by an integer K>2m+2, with a_i>=K (for example multiply the distinct input by K=2m+4). They satisfy the same strict three-partition interval and are pairwise distinct. Let n=mt+4m. Our target portrait lists the following multisets of shell counts; a number followed by a multiplicity indicates that many entries in the length-n column histogram. Multiplicities with equal displayed values are added:
```
shell 0: 1 repeated n times;
shell 1: 1 repeated mt times; a_i+1 once each; 3 repeated m times;
shell 2: a_i repeated a_i times each; 2 repeated 3m times; t repeated m times;
shell 3: 2 repeated mt times; t-a_i once each; 0 repeated m times;
shell 4: t-a_i repeated a_i times each; 0 repeated 4m times;
shell k>=5: 0 repeated n times.
```
The encoding is polynomial as before.

For a positive partition, create m components, each with one degree-three center joined to the three item hubs for the triple, each item i joined to a_i distinct private leaves in addition to its center. These are diameter-four trees. The individual counts by vertex type are:
- leaf of item i: (1,1,a_i,2,t-a_i);
- item hub i: (1,a_i+1,2,t-a_i,0);
- center: (1,3,t,0,0).
So the portrait is exactly as prescribed.

For the converse, assume an arbitrary simple undirected realization. From shell one it has exactly mt degree-one leaves, 3m item vertices of the distinct degrees a_i+1, and m degree-three centers. These names initially encode degrees only.

At each vertex v of an arbitrary simple undirected graph, denoting d(v)=degree(v) and q(v)=|S_2(v)|, one always has
```
q(v) <= sum_{u adjacent to v} (d(u)-1).                        (2)
```
Every vertex at distance two can be reached by a non-backtracking two-step walk from v; the right-hand side counts all such walks, potentially with redundancy or endpoints adjacent to v. Summing (2) gives the bound sum_v q(v)<=sum_v d(v)(d(v)-1). In our prescribed multisets the two sides are equal:
```
sum q(v) = sum_i a_i^2 + 6m + mt
         = sum_i (a_i+1)a_i + 6m = sum d(v)(d(v)-1).
```
Hence equality holds at each individual vertex in (2), regardless of any cycles it might initially appear to have. In particular, if C(v) is the number of adjacent degree-three centers and J(v) is the set of adjacent item indices, then
```
q(v) = 2 C(v)+sum_{i in J(v)} a_i.                             (3)
```

The only allowed q values are 2, the distinct a_i, and t. All a_i and t are multiples of K, and 0<=2C(v)<=2m<K. Consequently:
- If q(v)=2, then C(v)=1 and J(v) is empty, since every positive a_i>=K>2.
- If q(v)=a_i or t, then C(v)=0 by reduction modulo K.
- If q(v)=a_i, exactly one item is adjacent: two item weights would sum to more than t/2>a_i, whereas zero weights give zero. By distinctness that adjacent item is i.
- If q(v)=t, exactly three items are adjacent, by the strict t/4 and t/2 bounds.

Fix item i. There are precisely a_i vertices with q=a_i in the prescribed histogram, and each must be adjacent to item i, as just proved. These are all distinct. Its degree is a_i+1, so it has exactly one other neighbor. That neighbor cannot have q=2 or q=a_j for j≠i, by the categorization (and all q=a_i neighbors already counted), hence has q=t. Let P be the set of these m vertices having q=t. Every member of P has precisely three item neighbors and no center neighbors.

No member v of P is an item: otherwise its degree a_i+1 is greater than three, so, since it has three item neighbors and no center neighbors, it must be adjacent to a degree-one leaf w. For a leaf w with unique neighbor v, its third shell is exactly the second shell of v: every path out of w begins with the edge wv and distances to other vertices increase by one, and neither w nor v is in the latter second shell. Thus |S_3(w)|=q(v)=t. But the prescribed third-shell histogram has no t, as t>2 and 0<t-a_i<t. This contradiction excludes item vertices from P. Nor can a member of P have degree one, since it has three distinct item neighbors. Therefore P consists precisely of all m degree-three center vertices.

Each center is adjacent to three items and all its degree has been used. Every item is adjacent to precisely one center, as shown above by the exact count of its neighbors in P. By (3), a vertex adjacent to a center must have q=2 and no item neighbors. Applying this to each item vertex shows its remaining a_i neighbors are leaves. Since there are exactly sum_i a_i=mt leaves, each of degree one, these are all the leaves, with no possibility of overlap. All realizing edges have now been forced. Each center's count q=t is the sum of its three distinct item weights in (3), so the resulting partition is a positive 3-PARTITION solution.

This proves (C). In fact the first three positive shells already suffice to force the entire graph; shell four witnesses are fixed by the forced partition geometry and included for the full portrait recognition problem.

## 6. Scope and implications

The results resolve Boldi et al.'s explicit directed recognition conjecture and show computational hardness of the feasibility component of Bagrow et al.'s older network-portrait inverse problem. The latter's proposal includes random graph generation; feasibility does not decide the complexity of exact uniform sampling conditional on a realizable portrait. There is no assertion about that stronger promised-input sampling task. The undirected result is for general graphs or forests, not connected-only graphs. The graph constructions are ordinary unweighted simple graphs. Neither theorem assumes numerical precision or an algebraic decision oracle.

## 7. Provisional priority screening

Primary source: the full July 2026 PLOS ONE paper, pp. 4, 10–13 and 26, was directly checked. Inbound DCM conventions and the exact directed open problem are confirmed, and its already-proved undirected DCM result is explicitly credited. The earlier arXiv identifier is 2508.18857. We also directly read cond-mat/0703470v2, definitions (1) and the final section's inverse generation question, and the 2019 portrait followup. The distinct three-partition strength is known from the Boldi et al. Theorem 5.3; no first claim is made.

WRS direct title/summary catalog (12,447 papers/12,637 versions): exact 2508.18857 and DOI suffix 0352427 returned zero; broad distance count matrices returned unrelated indexed records, and exact fulltext author quartet returned only WRS-P007678-v1 on eccentricity profiles of lexicographic digraph products citing the source's separate product theorem. Hexagon direct title and source ID returned zero over 9515 works. EvidencePress direct index attempted but timed out in page accessibility capture twice; indexed cross-domain search for exact DOI, title and directed matrix phrases produced no matching theorem. AIRR indexed direct site queries also produced no matching result. User's public math repository, exact DOI, title, directed DCM and network-portrait phrases, no matching packet identified. Conventional primary-source searches for directed distance-count recognition and network portrait feasibility returned the above original papers and adjacent different invariants, not these reductions. Priority is provisional pending further fresh review and updated direct checks; no human or machine verification claim.

References:
- Boldi P., Prezioso C., Furia F., Stewart I. Recognizing distance-count matrices. PLOS ONE, 8 July 2026. DOI 10.1371/journal.pone.0352427; arXiv:2508.18857 (earlier version).
- Bagrow J.P., Bollt E.M., Skufca J.D., ben-Avraham D. Portraits of complex networks. EPL 81 (2008), 68004; arXiv:cond-mat/0703470v2.
- Bagrow J.P., Bollt E.M. An information-theoretic, all-scales approach to comparing networks. Applied Network Science 4 (2019), 45. DOI 10.1007/s41109-019-0156-x.
- Garey M.R., Johnson D.S. Computers and Intractability: A Guide to the Theory of NP-Completeness, Freeman, 1979, SP15.
