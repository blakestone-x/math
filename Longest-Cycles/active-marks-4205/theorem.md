# Active shared marks and spanning endpoint extensions in the core-only ST normal form

Consider Du–Zhan, *The ST conjecture on longest paths and its revised version*, [Conjecture 4](https://arxiv.org/html/2612.21926v1#S3), with the core-only minimum-counterexample normal form of batch 4194 (no stars or pendant decorations). In each incidence component a loopless connected multigraph K has shared path vertices as vertices; a core edge e=uv has an outside center seeing exactly u,v and its own private path leaf \(\ell_e\). Parallel edges are allowed. The displayed path P is induced and has at least three vertices. The following is a sufficient condition for an x-to-y extension retaining every original path vertex, not the full conjecture.

Choose an arbitrary set Z of internal shared vertices (marks), a subset A of Z (potentially active marks), and a set N of neutral private vertices. Impose:
1. Any pair of consecutive shared path vertices consists of marks. In each maximal consecutive block of marks, A meets that block in at most two consecutive positions.
2. A neutral private vertex has no unmarked shared path neighbor and is not immediately before or after any maximal mark block.
3. Orient every core edge so unmarked shared vertices have odd indegree and marked shared vertices have even indegree. No edge may be directed into a mark outside A. A mark in A can receive e only if \(\ell_e\in N\).

If these conditions hold there is a strictly longer endpoint path retaining every vertex of P. In particular the set of marks need not contain just one per odd core: any number is allowed if the stated parity restrictions are met, including a positive even number in an even core. Some marked vertices can be forced to have positive degree in every allowed parity selector of the orientation form.

## Proof and exact orientation test

For each oriented edge keep at its center the incidence to its head and to its private leaf. In this incidence selector F all outside degrees are even, each private leaf has degree one, and the odd set is \(V(P)\setminus Z\), nonempty. Assign weight \(0\) to marks and neutral private vertices, \(-1\) to all unmarked shared vertices and \(+1\) to the other private vertices. Each detour has weight at most zero: if the head is unmarked its weight is \(-1\), and if it is marked the edge's private leaf must be neutral. Every consecutive original pair has weight at least zero by (1) and (2).

An omitted run in an alternate path through the odd set consists entirely of marks and lies within a maximal mark block. A retained mark immediately flanking the omitted run must have positive degree in F: an internal retained vertex with F-degree zero must use both original path edges. In particular such a flank lies in A. If both flanks were marks in the block they would be two nonconsecutive positions of A, since the run has positive length. This contradicts (1). Consequently at least one flank is outside the maximal mark block. It is private by (1) and is not neutral by (2), so has weight \(+1\); the other flank has weight at least zero. Thus every possible omitted run has a positive bracket. The weighted run proof in [4201](../isolated-mark-runs-4201/theorem.md), using Cameron–Thomassen parity, now yields a strict extension retaining all path vertices. In brief, add the endpoint edge and obtain another endpoint path containing the odd set. Weight counted at detour ends equals the sum of brackets of omitted runs and weights of all unused original edges whose endpoints survive. This is positive if any run is omitted, impossible. If nothing is omitted, an alternate path uses at least one outside vertex since the induced path has no alternative internally.

The orientation feasibility condition for fixed Z,A,N is exact and decidable by ordinary graph search. For each edge reject if both heads are forbidden, fix its direction if exactly one head is allowed, and leave it free otherwise. Subtract forced indegrees modulo two from prescribed indegrees. On a connected component of the undirected graph of free edges (including isolated vertices), the sum of residual prescribed parities must equal its edge count modulo two. This is necessary by summing indegrees, and sufficient because one may orient arbitrarily and reverse a spanning-tree join of the even number of parity mismatches. This is a test for the certificate at fixed sets, not a claim of an efficient algorithm for choosing Z,A,N.

## Fixture separating from the isolated-mark core criterion of 4201

The first core is the cycle \(z,u,w,v,z\), with private leaves \(p,a,b,q\) on its edges \(zu,uw,wv,vz\), respectively. Two other cores, indexed j=1,2, each have shared vertices \(u_j,v_j\) joined by four parallel edges with private leaves \(p_{j,0},\ldots,p_{j,3}\). Write the displayed induced path as
\[
p,v,p_{1,0},z,w,q,u,p_{1,1},u_2,p_{1,2},v_2,p_{1,3},a,b,p_{2,0},u_1,p_{2,1},v_1,p_{2,2},p_{2,3} .
\]
Take \(Z=\{z,w\}\), \(A=\{w\}\), \(N=\{a,b\}\). Orient both edges out of z and both into w; orient each four-parallel component to indegrees 1 and 3. The conditions hold. There is no adjacent insertion by one center: every consecutive pair lies in distinct incidence components or has no common center in the first core or consists of private leaves of distinct centers. Every core has even path-order, whereas z,w must both be marked to handle their adjacency. Moreover, they cannot both be isolated in an orientation selector: the two other cycle vertices would each have indegree two if both z,w had indegree zero. The same holds for any parity selector with both z,w isolated and all four private leaves odd, since each outside center must then keep its sole available shared neighbor. Thus the active allowance is genuine, not just redundancy in choosing orientations.

For a direct check, let outside centers t0,t1,t2,t3 correspond to triples (z,u,p), (z,v,q), (w,u,a), (w,v,b), then t4,...,t7 to the four groups of component 1 in leaf order, and t8,...,t11 to component 2. A spanning endpoint extension has 29 vertices:
\[
 p,t_{0},z,p_{1,0},v,t_{1},q,w,t_{2},u,p_{1,1},t_{5},u_1,t_{6},p_{1,2},u_2,t_{8},p_{2,0},b,a,p_{1,3},t_{7},v_1,p_{2,1},t_{9},v_2,t_{10},p_{2,2},p_{2,3}.
\]
Concatenate any number of disjoint copies using the last-first displayed path edges, leaving incidence neighborhoods unchanged. This supplies arbitrarily many active marks and repeated even components, with no adjacent insertion; splice the displayed extensions to obtain a spanning extension for the concatenation.

**Prior-art boundary.** 4198 handles nonadjacent marks or clean separated shared vertices. 4201 already proves the general weighted omission-run lemma and a core-only application to zero-indegree marks, one per odd endpoint-free core. This note supplies a different, positive-indegree core certificate using neutral private leaves and a head-restricted orientation, plus a separating example. No claim that every earlier ST certificate fails on the example, and no external priority or peer-review claim.

**Independent internal audit.** Independently reconstructed the positive omitted-run bracket, the exact parity orientation test and the separating even-core fixture. Replayed 1,500 restricted orientation systems, 226 bracket checks and the explicit 29-vertex extension of the 20-vertex path. No external peer review.

Run `node check.cjs` for the orientation, omission-bracket and fixture certificates.
