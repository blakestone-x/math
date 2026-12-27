# Exact equality in the graph-energy neighborhood deletion inequality, and a signed weighted extension

Internally audited priority-aware theorem. Kumar and Pragada, *Energy and independence number*, arXiv:2607.19817v1 (22 July 2026), https://arxiv.org/pdf/2607.19817, prove the 1980s Fajtlowicz conjecture E(G)≥2(n−α(G)); their decisive Lemma2.2 gives 4m+Σ_v E(G−N[v])≤n E(G). Seyed Ahmad Mojallal, *Extremal Graphs for the Energy-Independence Number Inequality*, arXiv:2608.04367v1 (5 August 2026), https://arxiv.org/pdf/2608.04367, Theorem1.3 already completely classifies equality E(G)=2(n−α(G)): isolated vertices, balanced complete multipartite graphs, and graphs H_r(a,b) defined below. His proof derives local edge rigidity from global equality, and uses equality propagation plus a weighted bipartite matching LP. No claim of first Fajtlowicz proof or first equality classification in that inequality. Here we obtain the local-premise equivalence: **local edge rigidity by itself characterizes these graphs**, hence exactly characterizes equality in Kumar–Pragada's standalone neighborhood-deletion inequality, without assuming global energy/independence equality. A short Gram-rank argument replaces the LP and independence equality entirely. We also give a real signed/weighted extension of the neighborhood inequality. Current direct arXiv/source searches found the above prior and the further signed-graph work credited below; no matching converse local-rigidity theorem or arbitrary-real-magnitude deletion extension was found. Not an exhaustive search. Priority provisional; no external peer review yet.


**Additional substantial prior.** Samanta–Deepshikha–Das, [arXiv:2610.24146v1](https://arxiv.org/abs/2610.24146) (October 16, 2026), already establish the unit-signed energy–vertex-cover inequality, classify its global equality by signed additive rook graphs, and exhibit the failure for complex unit gain triangles. In particular the signed-unit bound and complex triangle are not claimed as new here. What remains distinct in this manuscript is the unsigned local-rigidity characterization without assuming global equality and the standalone neighborhood-deletion inequality for arbitrary real magnitudes; the unit-sign case follows from the earlier theorem as well. Their signed classification uses global equality and independence/matching arguments. Further priority remains provisional.

## 1. Statement

For a finite simple graph G, let A be adjacency, B=|A|=(A²)^1/2, E=tr B, n order, m edges, α independence. For every edge uv form x=B_uu, y=B_vv, z=B_uv. Define edge rigidity to be x=y=1+|z| for every edge (vacuous on isolated vertices).

The following are equivalent:
(a) E=2(n−α);
(b) 4m+Σ_v E(G−N[v])=nE;
(c) edge rigidity;
(d) every connected component is an isolated vertex, a balanced complete multipartite graph with ≥2 parts, or H_r(a,b) for r≥3 and positive integers a,b. Here H_r(a,b) has two families X_1,…,X_r and Y_1,…,Y_r of independent cells of sizes a and b respectively; all edges between distinct cells within each family, and exactly corresponding X_i−Y_i complete joins across families. H_2(a,b) is already K_{a+b,a+b}.

The implication (a)⇒(b) follows from the original inequality and induction as in Mojallal; (b)⇒(c) follows via saturation of the local nonnegative edge terms in Kumar–Pragada's proof. The new assertion is (c)⇒(d) without any extra α or global energy equality, and consequently (b)⇔(c)⇔(d). We give details to avoid relying on implicit equality of spectral SDPs.

## 2. Local equality and spectral Gram structure

Write A=P−Q for its positive/negative parts, B=P+Q, P,Q⪰0, PQ=0. For nontrivial connected graph B_vv>0, since B_vv=0 forces zero row of PSD B, so deg(v)=(B²)_vv=0. On any edge, both 2×2 principal minors of B±A are PSD; hence sqrt(xy)≥1+|z|. The edge term
 F=(x−1)^2/x−z²/x+(y−1)^2/y−z²/y
  = (x+y)(xy+1−z²)/(xy)−4
  ≥ 2[(sqrt(xy)−1)^2−z²]/sqrt(xy) ≥0.
Since xy+1−z²>0, equality iff x=y=1+|z|. For each v, Schur complement P_v=P[S]−P[S,v]P[v,S]/P_vv with S=V\N[v] is PSD, and P_v−A[S] likewise because Q[S,v]=P[S,v] and Q_vv=P_vv. Thus E(A[S])≤2tr P_v. Direct trace sum using (B²)_vv=deg(v) yields 2Σ_v tr P_v=nE−4m−Σ_edge F, as in source Lemma2.2. This proves (b)⇒(c). For disconnected graph both the neighborhood deletion gap and edge condition split by connected components (each anti-neighborhood contains all other components), so it suffices connected nontrivial.

Assume only (c). Connectivity yields B_vv=t≥1 constant; P_vv=Q_vv=t/2. Choose Gram vectors p_v,q_v in respective real eigenspaces, both norm sqrt(t/2). Their row matrices may be taken full-column-rank from spectral square roots; PQ=0 implies Σ_v p_v q_v^T=0 (indeed columns associated to disjoint positive and negative eigenspaces). For t=1, all edges have B_uv=0, hence p_u=p_v and q_u=−q_v. Connectivity gives single p and q_v=±q_0, so G complete bipartite; spectral orthogonality Σ_v p_v q_v^T=0 forces equal part sizes. Hence assume t>1. Put s=1−t/2 (not yet assumed positive).

For every edge uv there are exactly two cases:
 positive edge B_uv=t−1: p_u=p_v and q_u·q_v=t/2−1=−s;
 negative edge B_uv=1−t: q_u=−q_v and p_u·p_v=1−t/2=s.
Here positive/negative are auxiliary edge types from B, not signs of adjacency. For nonedge p_u·p_v=q_u·q_v.

Partition vertices into P-classes of equal p, then cells of equal q within each P-class. In fact equal q automatically implies equal p: if q_u=q_v, then Q_uv=t/2 so edge A_uv=1 would force P_uv>t/2, impossible; nonedge implies p_u·p_v=t/2, hence p_u=p_v. A pair with q_u=−q_v is necessarily an edge: if nonedge then p_u=−p_v by equality in Cauchy–Schwarz, impossible since in connected graph positive Perron eigenvector gives one strictly positive coordinate of every p_v when Gram vectors chosen spectrally. Thus every cell is a true identical-open-neighborhood twin class, since equality of p and q makes their A rows equal. Distinct cells within same P-class are completely adjacent: nonedge would force q equality. Between distinct P-classes there is adjacency iff q vectors are opposite, hence each cell has at most one neighboring external cell, and these external adjacencies form a matching on cells. Complete joins between matched cells follow row identity.

Define clique graph F on P-classes, joining two if at least one external cell matching edge. F is connected. For class C denote its common p_C and for cell i its q_i, w_i=cardinality>0. For any pair C,D adjacent in F choose matched cells i,j with q_i=−q_j. Then p_C·p_D=s. For every third class E and any cell k there, neither i nor j is matched to k, so q_i·q_k=p_C·p_E and q_j·q_k=p_D·p_E. Consequently
    p_C·p_E=−p_D·p_E    whenever CD is an F edge and E distinct from C,D.       (*)

## 3. Gram rank forces at most two P-classes

Let r be number of P-classes. We first prove s≠0. If s=0 then every adjacent cross inner product is zero, and (*) propagates along any shortest path to all distinct pairs. The p_C are therefore orthogonal nonzero vectors. The relation Σ_C p_C S_C^T=0 with S_C=Σ_{i∈C} w_i q_i implies S_C=0 separately, but for s=0, within C the q_i have norm1 and pairwise inner product0. Positive w_i forbid S_C=0. Thus s≠0.

Any odd cycle C0,C1,…,C_{l−1},C0 in F would imply p_C0·p_Ci=(−1)^{i−1}s for i=1,…,l−1 by repeated (*) using E=C0, yet last adjacent pair requires p_C0·p_C(l−1)=s, contradiction for odd l. Hence F bipartite; take ε_C∈{±1} such that adjacent signs opposite (r=1 arbitrary). By (*) along any shortest path, for C≠D,
 p_C·p_D=−s ε_C ε_D.
Together with diagonal t/2=1−s, the r×r Gram matrix is
     G_p=I_r−s ε ε^T.
Its eigenvalues are 1 (r−1 copies) and 1−sr; PSD gives 1−sr≥0.

If full rank (1−sr>0), p_C independent, so S_C=0 for all C by Σ p_C S_C^T=0. The within-class q Gram matrix has diagonal1−s and off-diagonal−s, hence
    0=q_i·S_C=w_i−s W_C,    W_C=Σ_{i∈C}w_i.
This forces s>0, every C has exactly R=1/s integer cells of equal size w_i=W_C/R. For any i∈C and any D≠C not containing i's external mate, all q_i·q_j=p_C·p_D for j∈D, hence q_i·S_D=W_D p_C·p_D=−s ε_C ε_D W_D nonzero, contrary to S_D=0. Thus every other class contains a mate of i, but only one external mate is possible. Consequently r≤2.

If singular (1−sr=0), s=1/r>0. Since t>1, s<1/2, hence r≥3. The p_C dependence kernel exactly span ε. The tensor relation implies S_C=ε_C S for some vector S (apply each coordinate to the linear relation). Choose C with smallest W_C and any i∈C. Since r≥3 and i has at most one external mate, choose another class D without its mate. Then
    q_i·S_C=w_i−sW_C;
    q_i·S_D=−s ε_C ε_D W_D.
But S_D=ε_C ε_D S_C, so equating gives w_i=s(W_C−W_D)≤0, contradiction. Thus singular case impossible. We have proved r≤2, s>0, R=1/s≥3 integer, all within-class cell sizes equal, with external perfect correspondence when r=2.

For r=1, graph is balanced complete multipartite. For r=2, every cell has one external mate and the two classes each contain R cells, so graph exactly H_R(a,b). This proves (c)⇒(d), using neither independence equality nor anti-neighborhood saturation. It also shows that already the nonnegative sum of local edge gaps vanishes iff (d), a potentially useful starting point for quantitative stability. No numerical small-graph search is used.

## 4. Converse and exact neighborhood gap equality

For balanced complete multipartite with R parts of size a, spectrum a(R−1) once, −a multiplicity R−1, zero otherwise, n=Ra, α=a, so E=2a(R−1). Every anti-neighborhood is edgeless and 4m=nE. For H_R(a,b), on cell-constant vectors normalized by sqrt cell size, matrix has block diagonal a(J−I), b(J−I), offdiagonal sqrt(ab) I. On the span of the two all-one block vectors, two eigenvalues are positive for R≥3 (det ab((R−1)^2−1)>0), sum (R−1)(a+b). On each of R−1 transverse coordinate directions the 2×2 block [[−a,sqrt(ab)],[sqrt(ab),−b]] has eigenvalues 0 and −(a+b); remaining fiber-internal vectors have eigenvalue0. Therefore E=2(R−1)(a+b), α=a+b by at most one cell in each side and any two noncorresponding cells attain it. The anti-neighborhood of a vertex in X_i is the independent X_i\{v} and balanced multipartite on Y_j, j≠i, with no edges connecting the two; energy2b(R−2). Likewise Y→ energy2a(R−2). Sum of these energies4abR(R−2). With m=R(R−1)(a²+b²)/2+Rab and n=R(a+b), direct evaluation yields nE−4m=4abR(R−2). Isolated vertices trivial. Thus (d)⇒(a),(b); (a)⇒(b) also follows immediately from original theorem applied to every anti-neighborhood and α(G−N[v])≤α(G)−1, as in Mojallal. All four equivalent.

## 5. Real symmetric signed weighted extension of the source deletion inequality

Let A be any real symmetric n×n matrix with zero diagonal, support graph G (edge iff a_uv≠0), B=|A|, E=tr B, and W=Σ_{u<v}|a_uv|. Then
    4W+Σ_v E(A[V\N_G[v]])≤nE.                              (**)
Proof: all steps of §2 work for A since on support nonedges P_uv=Q_uv and diagonal zero. For edge use a=|a_uv|>0 and determinant inequalities xy≥(z±a)^2 (switching sign of a just swaps the two). Thus F_a=((x−a)^2−z²)/x+((y−a)^2−z²)/y≥0 by exactly the same AM-GM, now subtract4a and final numerator (sqrt(xy)−a)^2−z². Summing row identities (B²)_vv=Σ_{u∈N(v)}a_uv² gives
    2Σ_v tr P_v=nE−4W−Σ_edge F_a.
Schur feasibility unchanged; disconnected or isolated rows split as before. This proves (**). It extends Kumar–Pragada Lemma2.2, explicitly credited as mechanism. In particular any signed graph A_uv∈{0,±1} satisfies E(A)≥2(n−α(G)) by the identical induction on support vertices; more generally if every nonzero |a_uv|≥c>0, scaling and induction yield E(A)≥2c(n−α(G)). No general signed equality classification asserted. Real symmetry essential: complex Hermitian triangle with flux π/2 (unit modulus entries A12=A23=1,A31=i and conjugates) has eigenvalues 0,±sqrt3, so E=2sqrt3<4=2(n−α(K3)); determinant bounds do not reduce to sqrt(xy)≥a+|z| for complex phase. This is an explicit scope counterexample, not a claim about original real graph conjecture.

No claim of new global unsigned theorem or original equality family. Distinct new results are local-edge-rigidity sufficiency without assuming global equality, exact equality class in neighborhood deletion, shorter Gram-rank proof, and real signed weighted extension. Two independent cold mathematical/source audits passed. External review and worldwide priority remain provisional.
