# Exact finite signed-kernel reduction for line-graph signature at fixed cyclomatic number

## 1. Main result and scope

For a finite simple connected graph \(G\) write \(n=|V(G)|\), \(m=|E(G)|\), \(c=m-n+1\), and let
\[
 s(L(G))=n_+(A(L(G)))-n_-(A(L(G)))
\]
be the signature of its line-graph adjacency matrix. In the notation of Andrea and Marco Paone [1, §5], set \(f(c)=\sup_{G:c(G)=c}s(L(G))\). Their Conjecture 5.4 proposes \(f(c)=\lfloor(c+1)/2\rfloor\) for \(c\ge1\). They prove \(\lfloor(c+1)/2\rfloor\le f(c)\le c\) and identify an exact rooted-pendant-tree response formula. Our result gives, for every \(c\), an exact finite signed-kernel optimization, with input size linear in \(c\) and a singly-exponential-in-\(c\log c\) exhaustive algorithm.

**Theorem 1.** For every integer \(c\ge2\), the supremum defining \(f(c)\) is attained on a finite simple connected graph with at most \(31(c-1)\) vertices. More precisely it equals the following finite maximum:

1. Choose a connected multigraph \(K\), loops and parallel edges permitted, with \(1\le h=|V(K)|\le2(c-1)\), \(e=h+c-1\) edges, minimum degree at least three, loops counted twice in degrees.
2. Mark any subset of its vertices (a mark will represent one pendant leaf).
3. Give every edge one of four types: direct of sign \(+1\) or \(-1\), or once-subdivided with total sign \(+1\) or \(-1\). Each subdivided edge has its own new degree-two unmarked vertex. The signed adjacency uses both endpoint incidences of a loop, so a direct signed loop contributes \(2s\) to its diagonal, and parallel signed entries add.
4. On this signed expanded core \(H\), with the ordinary unsigned degrees counted with multiplicity, form
\[
 M_H=\operatorname{diag}(d_H(v)-2+2\mathbf1_{\{v\ {\rm marked}\}})+A_{\rm signed}(H).
\]
Then maximize
\[
                    \boxed{\ \operatorname{sig}M_H-\#\{\text{marks}\}-(c-1)\ }.       \tag{1}
\]

In particular \(f(c)\) is computable exactly in \(2^{O(c\log(c+1))}\) bit operations. Further,
\[
 f(0)=0,\quad f(1)=1,\quad f(2)=1,\quad f(3)=2,\quad f(4)=2,\qquad
             f(c)\le c-2\quad(c\ge4).                       \tag{2}
\]
The values at \(c=2,3,4\) combine the new upper bound with the explicit lower constructions of [1, Theorem 5.3], which we credit. No exact all-\(c\) closed formula is asserted here, and the full sharp-bound conjecture remains outside our claim for \(c\ge5\).

A second conclusion, used as a key reduction, answers the finite rooted-tree observation in [1, Remark 3.9] affirmatively at every order. In their exact notation, for an arbitrary rooted tree \(T\) with root \(r\) set \(C_T=Q(T)-2I+e_re_r^T\), \(\sigma=\operatorname{sig}C_T\), and \(\rho=(C_T^{-1})_{rr}\). We prove
\[
 \sigma\le0,\qquad \sigma=0\ \Longrightarrow\ \rho=1,\qquad
 \sigma=-1,\ \rho<0\ \Longrightarrow\ \rho=-1.               \tag{3}
\]
Every attached rooted tree can therefore be replaced, for the maximum-signature problem, by either no attachment or a single leaf at its attachment site. Multiple leaves at one site can also be removed when there are two or more.

The original connected line-graph bound \(s(L(G))\le1\) of Akbari et al. [2, Conjecture 4.12] is already disproved, and unboundedness already proved, by Francis–Uptain and the Paones [1,3,4]. We do not claim either as new. The present theorem addresses the subsequent explicitly parameterized extremal question and the rooted-tree invariant, not the earlier conjecture.

## 2. Signless Laplacian and rooted-pendant-tree induction

Let \(B_G\) be the ordinary unoriented vertex-edge incidence matrix of a simple graph \(G\), with one at each endpoint of an edge. Thus
\[
 B_G^TB_G=2I+A(L(G)),\quad B_G B_G^T=Q(G),\quad
 M(G)=Q(G)-2I.
\]
The positive eigenvalues of \(B_G^TB_G\) and \(B_G B_G^T\) agree with multiplicity. Their nullities differ by \(m-n\); after shifting by \(-2I\), their differing zero eigenvalues are all negative. Consequently
\[
                     s(L(G))=\operatorname{sig}M(G)-(m-n)
                              =\operatorname{sig}M(G)-(c-1).       \tag{4}
\]
This holds also for a one-vertex tree by the empty line graph convention. It is precisely [1, Lemma 2.2].

We reproduce the elementary recurrence of [1, Lemma 3.5 and Proposition 3.7] to fix conventions. A leaf-rooted singleton has \(C_T=(-1)\), hence \((\sigma,\rho)=(-1,-1)\). If the root has \(k\) children carrying rooted subtrees with states \((\sigma_i,\rho_i)\), eliminate all those independent child blocks by ordinary symmetric Schur congruence. Their inverses exist by induction, and the remaining root pivot is
\[
 a=k-1-\sum_{i=1}^k\rho_i,\qquad
 \sigma=\sum_i\sigma_i+\operatorname{sgn}a,\qquad \rho=1/a.    \tag{5}
\]
Each \(\rho_i\) has odd numerator and denominator in reduced form, initially \(-1\). Over a common odd denominator \(Q\), the numerator of \(a\) is odd since modulo two it equals \((k-1)-k=-1\). Therefore \(a\ne0\), \(C_T\) is invertible, and \(\rho=1/a\) again has odd numerator and denominator. This is the published recurrence and parity lemma, not a new one.

We now prove all three assertions in (3) simultaneously by induction. Suppose they hold on the child subtrees. If every \(\sigma_i=0\), each \(\rho_i=1\), so \(a=-1\), \(\sigma=-1\) and \(\rho=-1\). This includes \(k=0\). Otherwise the sum of child signatures is at most \(-1\); adding a sign of magnitude one gives \(\sigma\le0\). If \(\sigma=0\) now, the child signatures sum to \(-1\) and \(a>0\). Exactly one child has signature \(-1\), every other child has signature zero and response \(1\). Thus \(a=-\rho_j>0\) for that unique child. Its response is negative, so by induction \(\rho_j=-1\), giving \(a=1,\rho=1\). Finally, if \(\sigma=-1\) and \(\rho<0\), then \(a<0\) and (5) forces the sum of child signatures to be zero. That is the first case above and gives \(\rho=-1\). This completes the induction without any assumption on degree, depth or size.

For completeness, (3) gives a direct tree bound. Root any nonempty tree and write \(M(T)=C_T-e_re_r^T\); decreasing a symmetric matrix by a positive semidefinite term cannot increase its signature. If \(\sigma<0\), this already gives \(\operatorname{sig}M(T)\le-1\). If \(\sigma=0\), then \(\rho=1\) and \(C_T-e_re_r^T\) has nullity one by the determinant lemma, with kernel spanned by \(C_T^{-1}e_r\) (the kernel equation immediately gives this). For \(0\le t\le1\), \(C_T-t e_re_r^T\) is nonsingular until \(t=1\), again by the determinant lemma. Its signature is zero before the endpoint, and the eigenvalues are nonincreasing in \(t\). Thus the one new zero at the endpoint comes from a positive eigenvalue, and the endpoint signature is \(-1\). By (4), \(s(L(T))\le0\). The two-vertex tree has line graph a singleton and signature zero, proving \(f(0)=0\).

Assume now \(c\ge1\). The 2-core \(H\) of a connected graph \(G\) is nonempty and connected; removing each leaf and its edge leaves the cyclomatic number unchanged. For each pendant rooted tree attached to a core vertex \(x\), eliminate its block \(C_T\). This adds \(\sigma\) to signature and gives the diagonal correction \(1-\rho\) at \(x\): the edge first increased the root-core diagonal by one, then elimination subtracts \(\rho\). Thus [1, Proposition 3.6] gives the exact formula
\[
 \operatorname{sig}M(G)=\sum_j\sigma_j+
   \operatorname{sig}\left(M(H)+\sum_j(1-\rho_j)e_{x_j}e_{x_j}^T\right).   \tag{6}
\]
We use the following direct consequence of eigenvalue interlacing: a rank-one symmetric update of either sign changes signature by at most two, and a positive semidefinite update cannot decrease signature. For the first assertion each positive and negative count changes by at most one; for the second, order eigenvalues by the min-max theorem. Both assertions remain true for singular matrices.

If a branch has \(\sigma=0\), (3) gives zero diagonal correction, so discard the branch. If \(\sigma\le-2\), discard it regardless of the sign or size of its diagonal correction: removing that one rank-one term can lower the residual signature by at most two, while the penalty \(\sigma\le-2\) is removed. If \(\sigma=-1\), then either \(\rho=-1\) or \(\rho>0\) by (3). The correction \(1-\rho\le2\). Replacing the branch with a single leaf, whose state is \((-1,-1)\), leaves its penalty unchanged and increases the residual matrix in Loewner order. Perform these replacements one branch at a time; the argument does not require the attachment-site responses of the core to remain fixed. If two or more leaves are attached to one core vertex, delete all these leaves: after leaf elimination, this removes one rank-one diagonal term, lowering residual signature by at most two while avoiding the penalty of at least two leaves. The new graph still has the same core and cycle rank.

Consequently, for maximizing line-graph signature at any fixed \(c\ge1\), it suffices to consider a connected 2-core with at most one leaf attached per vertex. After eliminating those leaves, the objective is
\[
 \operatorname{sig}\big(\operatorname{diag}(d_H-2+2\mu)+A(H)\big)
                         -\sum_v\mu_v-(c-1),\qquad \mu_v\in\{0,1\}.       \tag{7}
\]
Every replacement so far is nondecreasing for this objective for every starting \(G\).

## 3. Signed core arithmetic and path shortening

We enlarge the algebraic class temporarily to signed multigraph cores. Each edge has sign \(s=\pm1\). On distinct endpoints its contributions to adjacency are the two symmetric entries \(s\). A loop contributes \(2s\) on its endpoint diagonal. Ordinary degrees count loops twice; they do not depend on signs. The expression (7), with signed adjacency, is our objective on this class. This is an auxiliary algebraic representation, not a claim that a signed loop is an edge of the original simple graph. Section 4 proves every representation we use can be realized by a simple graph with exactly the same objective.

For \(c\ge2\), let the anchors of \(H\) be its vertices of degree at least three, and let \(h\) count them. There is at least one, since a connected graph all of whose degrees are two is a cycle and has \(c=1\). The identity
\[
 \sum_{v\in V(H)}(d_H(v)-2)=2(c-1)
\]
implies \(h\le2(c-1)\). Suppressing every maximal path of degree-two interior vertices gives a connected multigraph with \(h\) vertices and \(e=h+c-1\le3(c-1)\) edges, including self-returning paths as loops and parallel paths as parallel edges. The graph has no connected component consisting solely of degree-two vertices because it is connected and has an anchor. Degrees at the anchors are exactly their core degrees. Every other core vertex lies on exactly one of these paths, which can be viewed as a directed sequence for algebraic elimination. A loop has two incidences at the same anchor, but its interior vertices are distinct and separate from all other paths. For \(c=1\), use one arbitrary cycle vertex as an artificial anchor and the rest as one loop path; the same algebra below applies with \(h=e=1\), though its anchor degree is two.

Each interior vertex on such a path has algebraic diagonal \(2\mu\), with \(\mu=0\) or \(1\). It is unmarked (diagonal zero) or marked (diagonal two). Only simple nearest-neighbor path entries occur at its two incident positions. Signs may change during elimination. A path with no interior is simply a signed edge by the convention above. Marks represent pendant leaves, so have already been charged \(-1\) each in (7).

### 3.1 Zero pairs and transfers

If two adjacent interior vertices \(u,v\) are both unmarked, their block is
\[
                        C=\begin{pmatrix}0&b\\b&0\end{pmatrix},
                                    \quad b\in\{+1,-1\}.
\]
It is invertible with signature zero and inverse itself. Let the exterior neighbors along this path be \(x,y\), with incident signs \(a,d\in\{\pm1\}\) to \(u,v\) respectively. They may be the same anchor for a short loop path. Schur elimination of \(u,v\) replaces their three-edge path from \(x\) to \(y\) by a single signed edge of sign \(-abd\), with no other change. If \(x=y\), the two off-diagonal incidence contributions are on the same diagonal and sum to \(2(-abd)\), exactly the declared loop convention. More formally the Schur correction is obtained by mapping the two exterior incidence coordinates to the actual remaining vertices; coincident coordinates are added, which preserves the formula. Degrees of all other vertices, counted with loop incidences, remain unchanged. Two vertices and two edges are lost, so \(c\) is unchanged. Signature and its mark penalty are also unchanged.

If two adjacent interior vertices consist of a marked \(u\) followed by an unmarked \(v\), the block and inverse are
\[
 C=\begin{pmatrix}2&b\\b&0\end{pmatrix},\qquad
 C^{-1}=\begin{pmatrix}0&b\\b&-2\end{pmatrix}.
\]
Again the block has signature zero, and elimination replaces the three-edge path by one signed edge of sign \(-abd\). It also raises the diagonal of the exterior neighbor \(y\), on the side of the unmarked vertex \(v\), by two. Thus the one mark formerly at \(u\) transfers to \(y\), with no change of the total mark cost and with exactly the stated diagonal update. The reverse ordering is the same operation after reversing the path. When \(x=y\) the two diagonal contributions at that anchor add, just as in the previous operation. The endpoint degree still stays fixed, and the change in signature beyond the declared transfer is zero.

A transfer into a vertex already carrying one mark makes a temporary double mark, with diagonal correction \(+4\) and total cost two. Delete both marks. This lowers the residual matrix by a single positive rank-one matrix of rank at most one, so its signature falls by at most two and the removed cost is exactly two. Thus the objective does not decrease and every vertex can again be treated as either marked or unmarked. This operation is valid whether the destination is interior or an anchor, and whether or not other edge couplings are present.

Apply these eliminations whenever a path has two adjacent interior vertices of which at least one is unmarked. Each elimination strictly shortens that path and neither changes its anchor incidences nor creates other degree-two paths. Therefore the process terminates. At termination each path either (i) has no interior; (ii) has exactly one unmarked interior; or (iii) has a nonempty sequence consisting entirely of marked interior vertices. A path with at least two interior vertices and any unmarked vertex would still have an adjacent interior pair containing that vertex, so these cases exhaust all possibilities. The objective has never decreased.

### 3.2 Entirely marked paths are dominated by one signed edge

Suppose a path has \(L\ge1\) marked interiors, with no other interior vertices. Their block \(C_L\) is tridiagonal, has diagonal exactly two and off-diagonal signs \(\pm1\) between consecutive vertices. Multiplying selected interior variables by \(-1\), which is an orthogonal congruence, makes those inner signs all \(+1\). The resulting path block is positive definite: with diagonal two and off-diagonal \(+1\) its eigenvalues are \(2+2\cos(j\pi/(L+1))>0\), \(j=1,\ldots,L\). We may alternatively use its leading principal determinants \(L+1>0\).

Treat the two exterior incidence coordinates independently for a moment, even for a returning path. Their Schur subtraction matrix \(K_L\), contributed by eliminating the marked interior, is
\[
 K_L=\frac1{L+1}
               \begin{pmatrix} L&s\\s&L\end{pmatrix},
                                  \qquad s\in\{+1,-1\}.             \tag{8}
\]
For \(L=1\), the two exterior incidence columns share a single interior coordinate; (8) follows directly from \(C_1=2\). In general the two endpoint diagonal inverse entries of \(C_L\) equal \(L/(L+1)\) and the endpoint-to-endpoint inverse entry has magnitude \(1/(L+1)\). For example the tridiagonal determinant recurrence \(D_j=2D_{j-1}-D_{j-2}\) with \(D_0=1,D_1=2\) gives \(D_j=j+1\), and the cofactor formula gives the diagonal numerator \(D_{L-1}=L\) and endpoint cofactor of magnitude one (the product of the interposed signs). Multiplying by the exterior incidence signs gives the stated \(s\). Thus (8) holds independently of those signs and of \(L\).

The signature contribution of this interior block is \(+L\), exactly cancelled by its \(L\) mark costs. Let \(J=\begin{pmatrix}0&1\\1&0\end{pmatrix}\). Replace the whole marked path by a direct signed edge of sign \(-s\), with no interiors or marks from this path, instead of retaining its Schur subtraction \(-K_L\). The change to the remaining matrix in the two exterior incidence coordinates is
\[
                   K_L-sJ.                                   \tag{9}
\]
This matrix is positive semidefinite: its eigenvalue on \((1,s)^T\) is \(1-1=0\); on \((1,-s)^T\) it is \((L-1)/(L+1)+1=2L/(L+1)>0\). When the two exterior coordinates are the same anchor, the change on actual coordinates is a congruence (pullback of the quadratic form under \(x\mapsto (x,x)\) at that vertex), so remains positive semidefinite. The replacement direct edge contributes two signed diagonal incidences in the coincident case, exactly as stipulated. Other paths may also have the same endpoints, but all their entries are simply left unchanged. The degrees at the remaining endpoints are preserved (including both incidences of a loop).

Consequently this replacement preserves cycle rank, cancels all its old interior signature against old mark costs, and can only increase the signature of the remaining matrix. Apply it to every entirely marked path. We obtain precisely the four edge types in Theorem 1: no interior or a single unmarked interior, with either total sign. An internal sign switch at an unmarked degree-two vertex puts its first incidence sign \(+1\), and its second sign equal to the old product, without changing its diagonal or any other path. For a once-subdivided loop with coincident endpoints the two parallel contributions to the same off-diagonal entry likewise add; after this switch the column is either \(2\) or \(0\). Thus four types suffice, even for loops and parallel incidences.

This proves that the objective of every original simple connected graph is bounded above by an instance of (1). Importantly, the finite reduction did not need to assume that a maximum was already attained, nor did it assume an inequality about the unknown extremizing 2-core. All steps are nondecreasing replacements.

## 4. Every signed kernel is exactly realizable by a simple graph

Take an arbitrary signed expanded core \(H\) entering (1). To convert it to a simple graph, consider each signed edge separately, including all parallel occurrences and loops. Replace a negative signed edge by an all-positive path with exactly two new degree-two unmarked interiors. Its net sign after eliminating the two zero-diagonal interiors is \(-1\), by §3.1. Replace a positive edge by an all-positive path with exactly four new such interiors. Eliminating zero pairs successively gives net sign \(+1\). Use disjoint new interiors for every edge. For a loop these are closed paths of length three or five through its endpoint; they are simple cycles. For distinct endpoints, they are simple paths. Replacing every signed edge in this manner, even positive nonparallel edges, guarantees that the resulting graph is simple: all new internal vertices are distinct, no direct old-to-old edge is present, and every path has at least two interiors. In particular no multiple edge remains. Connectedness, cycle rank and degrees at all original vertices are preserved. Attach one fresh leaf at each marked vertex, leaving every new path interior unmarked.

Now eliminate the pendant leaves, obtaining exactly the diagonal mark corrections and \(-1\) per mark in signature as in (6). Eliminate the zero pairs introduced above, whose signature contributions are zero. These operations recover precisely the signed core matrix \(M_H\), with its marked diagonal and its multigraph incidence conventions. By (4), the original simple graph has line-graph signature exactly (1), not merely at least it. Hence the maximum in (1) equals \(f(c)\).

The size bound follows directly. For \(c\ge2\), the \(h\le2(c-1)\) anchors plus at most one subdivision per original \(e\le3(c-1)\) edges give at most \(h+e\le5(c-1)\) old core vertices. The expanded core has at most \(2e\le6(c-1)\) signed edges. At most four new interiors per such edge add at most \(24(c-1)\) vertices. There are at most \(h\le2(c-1)\) marked-anchor leaves. Thus the total order is at most
\[
                   (5+24+2)(c-1)=31(c-1).
\]
For \(c=1\) the same argument with one anchor and one path uses at most 11 vertices, though the exact maximum is proven below by direct inspection and realized by \(C_5\).

An exact algorithm is immediate: enumerate \(h=1,\ldots,2(c-1)\), all ordered lists of \(e=h+c-1\) unordered endpoint pairs (including equal endpoints) from \([h]\), and retain connected minimum-degree-three multigraphs. This may enumerate the same graph repeatedly, which does not affect the value. There are at most \(h^{2e}\) lists. Enumerate \(4^e\) edge type assignments and \(2^h\) mark flags. Each candidate matrix has order at most \(h+e=O(c)\) and integer entries \(O(c)\). Its signature is determined exactly by rational symmetric Gaussian congruence: pivot at any nonzero diagonal, otherwise at a nonzero off-diagonal \(2\times2\) principal block with zero diagonals, and terminate when the remaining matrix vanishes. Each pivot is of order one or two and its Schur complement is exact. Standard rational determinant bounds give polynomial bit complexity for this small matrix, e.g. the Schur complements are ratios of minors of the integer original matrix and Hadamard bounds their numerator/denominator bit sizes by \(O(c\log(c+1))\). Alternatively one may compute the integer characteristic polynomial by polynomial-time interpolation of determinants and count positive/negative roots by exact Sturm theory including multiplicity. Thus the total exact bit cost is \(2^{O(c\log(c+1))}\), not an enumeration over an unbounded family of graphs. An attaining kernel directly yields an actual simple graph by the stated path replacements.

## 5. Sharper upper bound, exact first values, and a smaller matrix formula

For every signed kernel in (1), collect its anchor coordinates first, followed by the once-subdivided (unmarked) degree-two vertices. Their matrix has block form
\[
 M_H=\begin{pmatrix}R&B\\ B^T&0\end{pmatrix},\quad
 R=\operatorname{diag}(d_K(v)-2+2\mu_v)+ A_{\rm direct}.
                                                                \tag{10}
\]
Here \(A_{\rm direct}\) contains only direct signed edges (loops contribute twice). A column of \(B\) contains the two signed incidences of its subdivided edge, added if its endpoints coincide. Subdivided vertices have no couplings to each other. Ordinary degrees on anchors equal those of the underlying multigraph \(K\), regardless of whether its edge is subdivided. If \(B\) has rank \(r\), an elementary congruence gives
\[
             \operatorname{sig}M_H
                   =\operatorname{sig}\big(R\big|_{\ker B^T}\big).       \tag{11}
\]
Here the restriction means its quadratic form, equivalently the compressed symmetric matrix in any orthonormal basis of the indicated subspace. To verify (11), choose bases in the anchor and subdivided coordinate spaces so that the coupling is \(B=\begin{pmatrix}I_r&0\\0&0\end{pmatrix}\). The corresponding paired block on the first \(r\) anchor and first \(r\) subdivision coordinates is \(\begin{pmatrix}R_{11}&I\\ I&0\end{pmatrix}\), with inertia \((r,0,r)\) by congruence to \(\begin{pmatrix}0&I\\I&0\end{pmatrix}\) (subtract half of \(R_{11}\) in the subdivision coordinate). Its inverse has zero upper-left block, so eliminating it does not change the restriction of \(R\) to the remaining anchor coordinates, which couple only into that upper-left block. Remaining uncoupled subdivision coordinates are zero and do not contribute signature. This proves (11) even when \(B\) or the restricted form is singular. In particular the signature is at most \(h-r\le h\).

For \(c\ge2\), (1),(11) immediately yield
\[
                          f(c)\le h-(c-1)\le c-1.               \tag{12}
\]
The earlier Paone lower bound gives \(f(2)=1\) and \(f(3)=2\).

For \(c=1\) the one-anchor multigraph has degree two and one loop. The direct type of sign \(s\) gives a single anchor matrix \(R=(2\mu+2s)\), with cost \(-\mu\) and \(c-1=0\). Its objective is at most one, achieved by \(\mu=0,s=+1\). The once-subdivided type either couples the anchor and interior through \(B=(2)\) (up to a sign) or has \(B=0\); (11) gives objective at most one here as well (in fact at most zero). Thus \(f(1)=1\), realized by \(C_5\) or by the positive-loop construction in §4. Together with §2 this proves \(f(0)=0\) too.

Finally we exclude equality in (12) for every \(c\ge4\). If \(f(c)=c-1\), a maximizing kernel must have \(h=2(c-1)\), rank \(B=0\), no marked vertices, and \(R\) positive definite. Indeed all the inequalities leading to (12) must be equalities, including \(\operatorname{sig}R=h\). The degree identity forces every vertex of \(K\) to have degree three. A once-subdivided nonloop edge would give a nonzero column of \(B\) and is impossible. Permitted subdivided edges are thus only loops of the cancelling-sign type. Every vertex has either no loop or one loop, since degree three cannot contain two. A loop vertex has exactly one nonloop incidence and therefore is a leaf in the ordinary graph with loop edges ignored (and parallel nonloop occurrences counted); no loop vertex is an intermediate vertex linking two distinct others. At a loop-free vertex, the diagonal of \(R\) is \(3-2=1\). Between two distinct loop-free vertices all their edges are direct, so the off-diagonal entry of \(R\) is a sum of their signs, an integer of the same parity as their edge multiplicity. Positive definiteness of every \(2\times2\) principal matrix with diagonals \(1,1\) forces this integer to vanish. Hence every nonloop adjacency between two loop-free vertices has even multiplicity, at least two.

If the graph has any loop-free vertices, the multigraph induced by them is connected after discarding multiplicities: connectedness of \(K\) gives a path between them that cannot use a loop vertex internally, since such a vertex has only one nonloop incidence. Every loop-free vertex has at most one distinct loop-free neighbor, because any such neighbor consumes at least two of its three incidences. A connected graph of maximum degree one has at most two vertices. Thus there are at most two loop-free vertices. If just one, at most three degree-one loop vertices may attach to it, so \(h\le4\). If two, their mutual multiplicity is at least two, leaving at most one attachment incidence to a loop vertex at either, again \(h\le4\). If there are no loop-free vertices, every vertex is a degree-one vertex after loops are ignored; connectedness gives \(h\le2\). All cases contradict \(h=2(c-1)\ge6\). Therefore \(f(c)\le c-2\) for \(c\ge4\). Using the published lower construction \(f(4)\ge\lfloor5/2\rfloor=2\) proves \(f(4)=2\).

This also gives a more economical exact finite criterion in (11): subdivided nonloop columns impose linear constraints \(x_u=\pm x_v\) on the anchor variables, whereas subdivided loop columns either impose \(x_u=0\) or give no constraint. In each component of that signed constraint system all variables agree up to prescribed signs, or are forced zero by a conflict. One may compute a basis of \(\ker B^T\) with entries \(0,\pm1\) by ordinary graph traversal and compute the exact compressed form using only anchor variables. This is optional for the stated algorithm; no positivity assumption on that form is made.

## 6. Attribution and limits

[1] Andrea Paone and Marco Paone, *Line-Graph Signature Beyond the 2-Core: Counterexamples, Pendant Attachments, and Bounds at Fixed Cyclomatic Number*, version 1.3, 30 July 2026. Actual full text directly read at https://mta-sts.aletheia-technologies.it/en/research/line-graph-signature-beyond-the-2-core/reader/ . Precise source: Lemma 2.2 incidence conversion; Lemma 3.5 and Proposition 3.7 parity and response recurrence; Proposition 3.6 pendant reduction; Remark 3.9 finite observed implication \(\sigma=0\Rightarrow\rho=1\) and counterexample to its converse; Proposition 5.2 and Theorem 5.3 bounds; Conjecture 5.4 sharp floor formula. Their examples refuting naive 2-core monotonicity are consistent with our optimization: a leaf can increase the signature, so leaves cannot all be dropped at the very beginning. We prove exact uniform branch simplification and then a global finite kernel optimization, not the monotone inequality that [1] already refutes.

[2] S. Akbari, C. Elphick, H. Kumar, S. Pragada and Q. Tang, *A new conjecture on the inertia of graphs*, Discrete Math. 349 (2026), 114953, arXiv:2508.01163v2, https://arxiv.org/html/2508.01163v2, Conjecture 4.12. The original line-graph signature bound is no longer open, as [3,4] establish.

[3] Luke Francis and Trevor Uptain, *The signature of connected line graphs is unbounded*, arXiv:2607.22874, https://arxiv.org/abs/2607.22874 . The 14-vertex counterexample and unbounded family are antecedents, not new results here.

[4] Andrea Paone, *Unbounded Signature of Line Graphs: Counterexamples and Transfer Principles*, DOI https://doi.org/10.5281/zenodo.21737348 ; web edition https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/ . The exact rooted-module transfer and real-inertia period-four context are credited. The current reduction uses the same elementary Schur machinery but optimizes all attached trees and all marked paths inward to a uniform bounded signed kernel, rather than preserving the signature on a particular graph family. Our replacements may increase signature, so do not claim an exact spectral or determinant preservation theorem for an arbitrary original graph.

[5] Andrea and Marco Paone, *Response Protection for Line-Graph Equality Families: Transfer under Edge Subdivision and Rooted Attachment*, August 4, 2026, DOI https://doi.org/10.5281/zenodo.21793638 , actual web edition https://aletheia-technologies.it/en/research/response-protection-line-graph-equality-families/reader/ . This subsequent paper gives a four-inequality response invariant preserved under four-subdivision and rooted-module attachment for particular equality families, while keeping the universal fixed-cyclomatic sharp bound open. Its transfer results are distinct from the exact all-core maximization and rooted-tree implication established here.

The exact finite maximum is a complete algorithmic characterization of the extremal function \(f(c)\), and gives exact small values and improved upper bounds. It does not settle the conjectured sharp closed form for \(c\ge5\) or all extremal-core stability assertions of [1, §6]. The mathematical core (30,492 bytes) received independent complete reconstruction by two peers, each finding no gap (January 1, 2027). A focused current source check included [1]–[5], the full raw WRS 14,045 and AIRR 5,277 records at 20:22 UTC, and own repository normalized aliases in the prior snapshot eb5c316; no matching fixed-cyclomatic kernel or universal rooted-state implication was identified in that bounded check.
