# Level-poset Eulerianness and shellability are not determined by adjacency similarity

Internally audited companion, December 27 2026. Two independent mathematical/source audits passed ([A](spectral-audit-a.md), [B](spectral-audit-b.md)); no first-priority or external acceptance assertion. Same source program as rational cd-series theorem, separate exact last question.

## Source and statement

Attribution: the Eulerian matrix A below is exactly source Figure 1 / Example 4.7, after simultaneous relabeling with new indices to old (2,4,1,3). Its Eulerian property and exponent are prior. Distinct contribution is its rationally similar non-Eulerian partner B and cyclic extensions, and the separate shellability pair. This attribution is independently reconstructed in audit B.

Ehrenborg–Hetyei–Readdy, *Level Eulerian posets*, Graphs and Combinatorics 29 (2013), 857–882, arXiv1009.3585 https://arxiv.org/pdf/1009.3585, §9 last paragraph printed p24 asks whether eigenvalues or other classical matrix invariants carry information about level posets, e.g. Eulerianness or shellability. We resolve a precise negative determination aspect: these properties are not determined even by the entire rational similarity class of the binary adjacency matrix. This does not mean eigenvalues carry no information whatsoever; that much broader interpretation is neither stated nor claimed.

1. For every integer r≥1 there exist two strongly connected binary adjacency matrices of size 4r, rationally similar, each with 11r ones and period r, whose level posets differ in Eulerianness. For r=1 both are primitive of exponent3. More generally their Boolean reachability patterns reach the full permitted cyclic block pattern at exactly step3.
2. There are two weakly connected binary adjacency matrices of size16, rationally similar, equal edge count, both defining level Eulerian posets, but all intervals shellable in the first and one rank3 interval nonshellable in the second. Thus shellability is not a spectral invariant even restricted to Eulerian level posets. These examples for shellability are reducible, not a strongly connected counterexample.

Recall source Definition3.1 and its matrix interpretation: level poset of binary matrix M on V×Z orders (i,s)≤(j,t) for t≥s iff Bin(M^{t−s})_{ij}=1. Every interval is finite. Source Lemma4.2 says Eulerianness iff for every positive p, ∑_{k=0}^p(−1)^k B_k B_{p−k}=0 where B_k=Bin(M^k), B_0=I. Matrix products in this identity are ordinary integer products, since they count intermediate elements; Bin denotes entrywise support only. It suffices to check even p (source §4), since Eulerian proper intervals imply Eulerian odd-rank intervals.

## 1. Exact strongly connected similar pair

Take
A=[[0,1,1,1],[0,1,1,1],[1,0,1,1],[1,1,0,0]],
B=[[1,1,0,1],[1,1,1,1],[1,1,0,1],[1,0,0,0]].
Both have 11 ones. The ordinary squares calculated entrywise are
A²=[[2,2,2,2],[2,2,2,2],[2,2,2,2],[0,2,2,2]],
B²=[[3,2,1,2],[4,3,1,3],[3,2,1,2],[1,1,0,1]].
Thus both have Boolean square J minus one entry and Boolean cube J (for A, missing (4,1); for B, missing (4,3)). To see cube explicitly, multiply Boolean square by original matrix: every full row yields positive all columns; the incomplete fourth row of A omits row1, whose removal still leaves every column positive among rows2–4, and similarly fourth row of B omits row3, with rows1,2,4 spanning every column. Both primitive exponent3. All subsequent Boolean powers J because every column nonzero.

Both trace sequences for powers1,2,3,4 are (2,8,20,56), verified by ordinary multiplication (or direct characteristic determinant). Newton identities over Q give e1=2,e2=−2,e3=0,e4=0, hence common characteristic polynomial x²(x²−2x−2). Both rank3: A has repeated rows1,2 and minor rows1,3,4 columns1,2,3 determinant2; B repeated rows1,3 and minor rows1,2,4 columns1,2,3 determinant1. Thus zero eigenvalue has algebraic multiplicity2 and geometric multiplicity1 in either; its Jordan block size2. Nonzero eigenvalues 1±√3 distinct, so real Jordan forms equal. Over Q, the same rational similarity follows because the minimal polynomial is full characteristic polynomial for both (x² required by zero block and irreducible quadratic required by nonzero eigenvalues), so each is cyclic, rationally similar to common companion matrix. Explicit conjugating matrix not needed.

A's level poset Eulerian: let J all ones and E=E_{41}. Then B^A_2=J−E and B^A_k=J for k≥3, while A²=2(J−E). Also row/column sums give AJ=3J−EJ and JA=3J−JE. E²=0. For p2 the identity is 2(J−E)−A²=0. For p4, it is
2J−AJ−JA+(J−E)² = 2J−(3J−EJ)−(3J−JE)+4J−EJ−JE=0.
For even p≥6, the terms k=0,p yield2J; k=1,p−1 yield −AJ−JA; k=2,p−2 yield (J−E)J+J(J−E); remaining middle k=3,...,p−3 all have J² and alternating coefficients with sum−1 (odd number of terms, first negative). Total
2J−(3J−EJ)−(3J−JE)+(4J−EJ)+(4J−JE)−4J=0.
All even identities hold, and hence all intervals Eulerian as above. This is an independent explicit verification, not merely a computational certificate.

B's level poset fails already at rank2: entry (1,3) of B² equals1, so the corresponding comparable endpoints rank difference2 have exactly one intermediate element, not two. Equivalently B²≠2 Bin(B²). Distinct Eulerianness holds despite strong connectivity and rational similarity.

For r≥1 let P_r be cyclic permutation matrix of r-cycle, and define A_r=A⊗P_r, B_r=B⊗P_r. Each has 4r vertices and 11r ones. Rational similarity preserved by tensoring the invertible conjugator with I_r. Each underlying digraph strongly connected because for any start/end base vertices all sufficiently large path lengths available in primitive A or B, and we can choose such length with desired phase modulo r. Every closed walk length multiple of r; sufficiently large multiples of r are all possible at each vertex, hence period exactly r. Boolean powers equal Bin(A^k)⊗P_r^k or Bin(B^k)⊗P_r^k, so full allowed reachability at k≥3 exactly, not k=2. Every comparable pair of vertices in a level interval has a uniquely forced cyclic phase at every rank, so forgetting that phase is an interval isomorphism with the corresponding base level poset interval. Thus A_r Eulerian and B_r nonEulerian. This supplies an infinite strongly connected family, not merely a single tiny matrix.

## 2. Exact similar Eulerian pair with opposite shellability

Index base vertices 1,2,3,4. Let M be adjacency of edges 1→2,1→3,2→3,2→4; let N be adjacency of diamond edges 1→2,1→3,2→4,3→4. Both strictly upper triangular, weakly connected, four edges. Explicit matrices
M=[[0,1,1,0],[0,0,1,1],[0,0,0,0],[0,0,0,0]],
N=[[0,1,1,0],[0,0,0,1],[0,0,0,1],[0,0,0,0]].
Ranks both2, square ranks both1 (M² first row [0,0,1,1], N² first row [0,0,0,2], others zero), cube zero. Thus both rationally similar to nilpotent Jordan blocks of sizes3 and1, by standard nilpotent canonical form over Q.

Apply the source vertical doubling and then horizontal doubling. Define V(T)=[[0,I_4],[T,0]], size8, and E(T)=[[V(T),V(T)],[V(T),V(T)]], size16. These correspond to source Corollary5.7 (their block order exactly this construction). The source proves the resulting poset is Eulerian for every binary T: vertical double gives half-Eulerian, horizontal double gives Eulerian. We use this known result directly, not claiming a new doubling principle.

Rational similarity: if S^−1 M S=N, then diag(S,S)^−1 V(M)diag(S,S)=V(N), and repeating the block diag conjugator gives same for E(M),E(N). Both have 4(+4)=8 entries equal1 in V (four identities, four base edges), then four copies so32 ones in E. Weak underlying connectivity because V connects each base vertex's two phases by identity edges, and base weak graph connected; horizontal clones connected to each other through a common neighbor since no isolated V vertex. Not strongly connected; explicitly scope.

For level poset with adjacency V(M), phases 0→1 are identity, 1→0 are M steps (choose row convention). Any directed path of fixed length and endpoints corresponds bijectively to a path in M with determined length and endpoints, deleting identity steps. In M every fixed-length path between prescribed endpoints is unique when one exists: length0 trivial, length1 binary, length2 only 1→2→3 or 1→2→4 to distinct endpoints, no longer paths. Hence V(M) has unique type path for every fixed length and endpoints. For E(M) the horizontal copies introduce freely selectable two clones at each internal rank, each adjacent pair along the unique type path fully connected. Thus every interval of positive rank has exactly two elements in each internal rank, all elements comparable across ranks; it is a butterfly interval. Its proper part order complex is the join of one two-point discrete set per internal rank, hence a cross-polytope sphere (including empty complex for rank1) and shellable. For explicit shelling, maximal faces choose one of two vertices in each internal rank; binary choices lexicographically ordered give a shelling because each earlier differing bit can be changed singly from 1 to 0 to provide an earlier maximal face meeting in a codimension-one face containing the intersection with the given earlier face. Thus no convention about sphere shellability is needed.

For V(N), take start base1 at phase1, end base4 phase0 and rank difference3. Paths consist of N first edge 1→j, identity of j, N edge j→4, with j=2 or3. After horizontal doubling choose arbitrary fixed clones at endpoints. The proper part order complex in E(N) has two rank1 clones of each middle j and two rank2 clones of each middle j, adjacency across ranks only within same j (identity stage), so precisely a disjoint union of two K_{2,2} cycles, a pure one-dimensional simplicial complex with two connected components. Pure one-dimensional shellable complex with edges is connected: each new maximal edge must meet prior union in a pure codimension-one complex (at least one vertex), so induction connected. Hence this interval is nonshellable. This verifies opposite shellability while both posets Eulerian by the actual source general doubling theorem.

## 3. Priority and scope

Direct primary §9 and source Corollary5.7 verified. Current exact source repo 1009.3585, 2406.10080 and author triple searches all zero before freezing our companion program. Direct certXiv documented API in normal HTTPS returned total0 for Ehrenborg, cd-index and these two IDs. WRS public research/index.json returned HTTP403; no bypass, indexed source-specific searches no exact match. Fresh conventional targeted searches for level posets cospectral/Eulerian/shellability, adjacency eigenvalues, and spectral invariants retrieved the original open question and 2024 author followup, not an identical solution; repeat at release. No first-priority claim, no separate assertion of determining information for all possible spectral invariants, no claim that shellability is non-spectral among primitive level Eulerian matrices. No external communication or publication.
