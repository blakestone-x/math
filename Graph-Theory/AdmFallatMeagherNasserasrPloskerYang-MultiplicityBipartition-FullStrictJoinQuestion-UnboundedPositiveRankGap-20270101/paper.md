# Exact multiplicity bipartition gaps and strict decrease under graph joins

## Connected graphs of girth-five incidence expansions and an explicit five-to-three counterexample

Blake Stone — January 1, 2027

### Abstract

We answer two open questions in Adm, Fallat, Meagher, Nasserasr, Plosker and Yang's 2019 paper on achievable multiplicity partitions of graphs, including its 2020 corrigendum. There are connected graphs \(G\) with exactly two achievable distinct eigenvalues and arbitrarily large ratio between their minimum multiplicity bipartition \(\operatorname{MB}(G)\) and their minimum positive semidefinite rank \(\operatorname{mr}_+(G)\). There is also a connected ten-vertex graph \(G=C_5[K_2]\) with \(\operatorname{MB}(G)=5\), \(\operatorname{mr}_+(G)=3\), and \(\operatorname{MB}(G\vee G)=3\), disproving the proposed equality of multiplicity bipartition under joins with equal parameters. We show more generally that replacing each vertex \(v\) of a simple graph \(F\) of girth at least five by a clique of size \(\deg_F(v)\) forces every exact-support orthogonal projection to have rank \(|E(F)|\). This follows from the orthogonality of incident block row spaces and their saturation of the local coordinate dimension. Conversely an explicit edgewise reflection and generic local rotations realize the required support. The strict join is exhibited by a rational three-dimensional reflection with an exact finite Gram certificate. For arbitrary graphs without isolated vertices we further prove that at most \(p(p+1)/2\) copies suffice to reach the exact minimum PSD rank \(p\) by repeated joins, and the equality persists at all larger numbers of copies. We also explain that the separate unequal-parameter Conjecture 5.3 fails by the previously known hypercube bordering obstruction.

## 1. The precise earlier questions

For a finite simple graph \(G\) on \(n\) vertices, write \(\mathcal S(G)\) for the real symmetric matrices satisfying, off the diagonal, \(A_{ij}\ne0\) exactly when \(ij\in E(G)\); diagonal entries are unconstrained. The parameter \(q(G)\) is the minimum number of distinct eigenvalues of matrices in \(\mathcal S(G)\). For a graph with at least one edge and \(q(G)=2\), its minimum multiplicity bipartition \(\operatorname{MB}(G)\) is the smallest possible smaller multiplicity of a two-eigenvalue realization, as in [1]. An affine spectral transformation of any such realization gives an orthogonal projection \(P=P^{\mathsf T}=P^2\) with the same support; replacing \(P\) by \(I-P\) exchanges its rank and nullity and changes no off-diagonal support. Thus \(\operatorname{MB}(G)\) is exactly the minimum rank of any projection in \(\mathcal S(G)\). Write \(\operatorname{mr}_+(G)\) for the minimum rank of a positive semidefinite matrix in \(\mathcal S(G)\), without the projection condition. It follows immediately that
\[
 \operatorname{mr}_+(G)\le\operatorname{MB}(G) \qquad(q(G)=2).
\tag{1}
\]

The actual original [1, §5, p.289] asks Question 5.2, whether this inequality can be strict for a graph with \(q(G)=2\). The same section asks whether the equal-parameter join upper bound of its Theorem 3.9 is always equality. The 2020 corrigendum [2] moves that theorem to Theorem 3.8 and explicitly retains the uncertainty of strict inequality for \(k\ge4\) immediately following the theorem's proof. Here \(G\vee H\) means the graph with both original induced graphs and all cross edges between them.

We answer these two questions, including connected examples. Distinguish the original Conjecture 5.3, which instead assumes each individual minimum PSD rank equals its multiplicity bipartition, but permits unequal parameters. That statement is discussed separately in §5; our strict equal-parameter counterexample does not meet its additional hypothesis.

## 2. Exact edge-slot expansion theorem

Let \(F\) be a nonempty simple graph with no isolated vertices, of girth at least five (forests are allowed). For each \(v\in V(F)\), let \(d_v=\deg_F(v)>0\). Form \(X(F)\) by replacing \(v\) with a clique \(C_v\) of size \(d_v\), and putting every possible edge between \(C_u,C_v\) if \(uv\in E(F)\), and no edges otherwise. Set \(m=|E(F)|\), \(n=|V(F)|\). Then \(X(F)\) has \(2m\) vertices.

**Theorem 1.** For every such \(F\),
\[
 q(X(F))=2,\qquad
 \operatorname{MB}(X(F))=m,\qquad
 \operatorname{mr}_+(X(F))=\operatorname{mr}_+(F).
\tag{2}
\]
In fact every projection in \(\mathcal S(X(F))\) has rank \(m\). There is a rational projection realizing the required support.

### 2.1 All projections split into edge pairs

Suppose \(P\in\mathcal S(X(F))\) is an orthogonal projection. Partition its coordinate spaces as
\[
 \mathbb R^{2m}=\bigoplus_{v\in V(F)}\mathbb R^{d_v}.
\]
Use \(P_{uv}\) for the \(C_u\times C_v\) block. For a neighbor \(u\) of \(v\), \(P_{vu}\) has no zero entry and is nonzero. For nonadjacent distinct base vertices the off-diagonal block is zero.

Take distinct neighbors \(u,w\) of \(v\). Because \(F\) has no triangles, \(u,w\) are nonadjacent. Because it has no four-cycles, they have exactly one common neighbor, \(v\). The block equation \(P^2=P\) at \((u,w)\) consequently reads
\[
 0=(P^2)_{uw}=P_{uv}P_{vw}.
\tag{3}
\]
Since \(P_{uv}=P_{vu}^{\mathsf T}\), this says that the nonzero subspaces \(\operatorname{ran}(P_{vu})\) and \(\operatorname{ran}(P_{vw})\) of \(\mathbb R^{d_v}\) are orthogonal. There are exactly \(d_v\) incident neighbors. Their subspaces must all be one-dimensional and form a complete orthogonal decomposition of the local space. For \(d_v=1\) this conclusion also follows directly.

Choose a unit vector \(a_{v,u}\) in each such range. For every edge \(uv\), symmetry and the rank-one conclusion give a nonzero real number \(s_{uv}=s_{vu}\) such that
\[
 P_{uv}=s_{uv}a_{u,v}a_{v,u}^{\mathsf T}.
\tag{4}
\]
There is no common neighbor across an edge \(uv\), by absence of triangles. The block equation at that edge therefore reads
\[
 P_{uu}P_{uv}+P_{uv}P_{vv}=P_{uv}.
\tag{5}
\]
Multiplying on the right by \(a_{v,u}\), and on the left by the orthogonal projection onto the perpendicular complement of \(a_{u,v}\), makes the last two terms of (5) vanish. By (4) and \(s_{uv}\ne0\), this proves that \(P_{uu}a_{u,v}\) lies in the line of \(a_{u,v}\). Similarly \(P_{vv}a_{v,u}\) lies in the line of \(a_{v,u}\). Thus each diagonal block is diagonal in its local incident basis.

The full space now decomposes into \(m\) mutually orthogonal two-dimensional spaces, one for each edge \(uv\), generated by \(a_{u,v}\) and \(a_{v,u}\). Equations (4)–(5) and the local diagonalization show that \(P\) is their orthogonal direct sum of two-dimensional symmetric projections. Each has a nonzero off-diagonal entry and therefore has rank one, since rank zero or two projections are respectively zero or identity. This proves
\[
 \operatorname{rank}P=m.
\tag{6}
\]
No positivity assumption on individual off-diagonal entries or genericity assumption was used.

### 2.2 Existence, including rational support

Use one coordinate slot at \(v\) for each incident edge. Orient all edges arbitrarily. On the two slots belonging to edge \(e=uv\), with \(u\) its chosen tail, use a symmetric orthogonal reflection
\[
 Q_e=\begin{pmatrix}c_e&s_e\\s_e&-c_e\end{pmatrix},
 \qquad 0<c_e<1,\quad s_e>0,\quad c_e^2+s_e^2=1.
\tag{7}
\]
Choose all \(c_e\) pairwise distinct and rational, and all \(s_e\) rational; for example a finite list of distinct rational numbers \(t\in(0,1)\) gives \(c=(1-t^2)/(1+t^2)\), \(s=2t/(1+t^2)\). Let \(Q\) be the direct sum of these reflections, grouped into the vertex slots. It is symmetric orthogonal. Each diagonal block \(Q_{vv}\) is diagonal with entries equal to the signed \(c_e\) for its incident edges. These signed entries are pairwise distinct. For adjacent vertices the block has one nonzero entry \(s_e\) on the two corresponding slots; all other cross blocks vanish.

Now conjugate by a block diagonal orthogonal matrix with factors \(R_v\in SO(d_v)\). Each desired edge block is the nonzero scalar \(s_e\) times the outer product of two rotated basis vectors. We require the entries of these vectors to be nonzero. For \(d_v=1\) this is automatic, and in higher dimension every basis-coordinate entry is a real analytic function on the connected group \(SO(d_v)\) not identically zero. We also require that \(R_v^{\mathsf T}Q_{vv}R_v\) have every off-diagonal entry nonzero. For any prescribed pair of coordinates one can rotate two distinct diagonal eigenvalues into those coordinates, giving a nonzero entry there. This is another non-identically-zero real analytic function. Consequently all desired nonzero conditions hold simultaneously on a nonempty open dense subset of the finite product of these groups. One may use rational rotations: Cayley transforms of rational skew-symmetric matrices are dense in a neighborhood of identity, and the complement of the finite analytic zero sets meets that neighborhood. For \(SO(1)\) the only rotation is identity.

After these rotations the symmetric orthogonal matrix has precisely the graph \(X(F)\) as off-diagonal support. Its spectrum has both signs, with multiplicities \(m,m\) because (7) contributes one of each. Its affine transform \((I+Q)/2\), using the rotated \(Q\), is a rational projection with rank \(m\). As \(X(F)\) contains edges, \(q\) is not one. This proves the first two assertions of (2) and their rational version.

### 2.3 Minimum positive semidefinite rank

A principal submatrix on one representative from every \(C_v\) of any PSD matrix with exact support \(X(F)\) is PSD with exact support \(F\). Hence
\[
 \operatorname{mr}_+(X(F))\ge\operatorname{mr}_+(F).
\]
Conversely let \(A\in\mathcal S(F)\) be PSD of minimum rank, and write \(A=(\langle z_u,z_v\rangle)_{u,v}\). Each \(z_v\ne0\), since \(v\) has a neighbor. Assign the same vector \(z_v\) to every member of \(C_v\). Their Gram matrix is PSD, has the same rank as \(A\), has nonzero entries within each clique, and has exactly the required cross-block support. This proves equality and completes Theorem 1.

### 2.4 Unbounded gap, even for connected regular base graphs

Every \(F\) has a positive definite exact-support matrix, for example a sufficiently large scalar multiple of identity plus its ordinary adjacency matrix. Therefore \(\operatorname{mr}_+(F)\le n\). If \(F\) is connected, so is \(X(F)\). By (2),
\[
 \frac{\operatorname{MB}(X(F))}{\operatorname{mr}_+(X(F))}
 \ge\frac{m}{n}=\frac{\overline d(F)}2.
\tag{8}
\]

For a prime power \(q\), take \(F\) to be the bipartite point-line incidence graph of the finite projective plane \(\mathbb P^2(\mathbb F_q)\). It is simple and connected: any two points have a common line, any two lines a common point, and this also joins the two parts. It is \((q+1)\)-regular, with \(2(q^2+q+1)\) vertices and \((q+1)(q^2+q+1)\) edges. It has no triangles, and no four-cycles because two distinct points determine precisely one line. Thus Theorem 1 applies, and (8) gives ratio at least \((q+1)/2\), which tends to infinity through primes. This is a connected, explicit unbounded-ratio positive answer to [1, Question 5.2], rather than just one strict example.

## 3. A ten-vertex graph whose self-join lowers the bipartition from five to three

Let \(G=C_5[K_2]\), i.e. \(X(C_5)\). Theorem 1 gives \(q(G)=2\) and \(\operatorname{MB}(G)=5\). We next prove
\[
 \operatorname{mr}_+(G)=3,\qquad
 \operatorname{MB}(G\vee G)=3.
\tag{9}
\]
All certificates are explicit.

The five (column) vectors
\[
 z_1=(1,0,0)^{\mathsf T},\quad z_2=(0,1,0)^{\mathsf T},\quad
 z_3=(1,0,1)^{\mathsf T},\quad z_4=(-1,-1,1)^{\mathsf T},\quad
 z_5=(0,1,1)^{\mathsf T}
\tag{10}
\]
have zero off-diagonal inner products exactly for cyclic consecutive index pairs \(12,23,34,45,51\). Their nonzero off-diagonal support is the complementary five-cycle, itself isomorphic to \(C_5\). Thus duplication of each vector realizes the graph \(G\) in rank three.

No faithful PSD Gram representation of \(C_5\) has rank at most two. Indeed its orthogonality cycle has odd length. All five vectors are nonzero because the graph has no isolated vertices. In dimension two the orthogonal line of a nonzero vector is unique; walking around the orthogonality cycle alternates between two perpendicular lines, and odd closure is impossible. The same conclusion is immediate in dimension one. This proves \(\operatorname{mr}_+(C_5)=3\) and then \(\operatorname{mr}_+(G)=3\) by Theorem 1.

For the self-join define the rational reflection
\[
 R=\frac19\begin{pmatrix}
 1&-8&4\\ -8&1&4\\4&4&7
 \end{pmatrix},\qquad R=R^{\mathsf T},\quad R^2=I.
\tag{11}
\]
Use weights \(w_1=w_2=23,\ w_3=w_5=11,\ w_4=4\). For each clique in the first copy of \(G\), use two equal vectors \(\sqrt{w_i/2}\, z_i\); their combined frame contribution is \(w_i z_i z_i^{\mathsf T}\). In the second copy use \(\sqrt{w_i/2}\, Rz_i\) in its corresponding clique. Orthogonality of \(R\) preserves the support within the second copy.

For cross support, the exact matrix of unweighted pairings \(9\langle z_i,Rz_j\rangle\), in the displayed order (10), is
\[
 \begin{pmatrix}
 1&-8&5&11&-4\\
 -8&1&-4&11&5\\
 5&-4&16&10&7\\
 11&11&10&-23&10\\
 -4&5&7&10&16
 \end{pmatrix}.
\tag{12}
\]
All entries are nonzero, so the full twenty-vector Gram matrix has exactly the support \(G\vee G\).

Their frame operator is \(S+RSR^{\mathsf T}\), where
\[
 S=\sum_{i=1}^5 w_i z_i z_i^{\mathsf T}
   =\begin{pmatrix}38&4&7\\4&38&7\\7&7&26\end{pmatrix}.
\tag{13}
\]
Its eigenvalue on \(a=(1,-1,0)^{\mathsf T}/\sqrt2\) is \(34\). On the orthogonal plane with ordered basis \(b=(1,1,0)^{\mathsf T}/\sqrt2\), \(e_3\), its centered matrix \(S-34I\) is
\[
 \begin{pmatrix}8&7\sqrt2\\7\sqrt2&-8\end{pmatrix}.
\]
The reflection \(R\) fixes \(a\), and on that plane has matrix
\[
 \frac19\begin{pmatrix}-7&4\sqrt2\\4\sqrt2&7\end{pmatrix}.
\]
These two planar matrices anticommute, as one also verifies directly from their entries. Consequently
\[
 S+RSR^{\mathsf T}=68 I_3.
\tag{14}
\]
Equivalently, write \(U\) for the \(20\times3\) matrix whose rows are those twenty weighted vectors, transposed. Then \(U^{\mathsf T}U=68I_3\), so
\[
 P=\frac1{68}UU^{\mathsf T}
\]
is a rank-three symmetric orthogonal projection in \(\mathcal S(G\vee G)\). It follows that \(q(G\vee G)=2\) and \(\operatorname{MB}(G\vee G)\le3\).

The opposite inequality follows already by restriction of a PSD Gram representation to one copy of \(G\), since its minimum PSD rank is three. This proves (9), and
\[
 \boxed{\operatorname{MB}(G\vee G)=3<5=\operatorname{MB}(G).}
\tag{15}
\]
In particular both graphs in the equal-parameter join upper-bound theorem [2, Theorem 3.8] can be taken equal and connected. This is a strict example of decrease by two.

## 4. General stabilization under sufficiently many self-joins

The fact that two copies of any graph admit a two-eigenvalue join is already a consequence of Levene–Oblak–Šmigoc [4, Theorem 3.4], which treats corresponding components with sizes differing by at most two. The question here is the exact minimum multiplicity, rather than first existence of a two-eigenvalue realization. The strict example raises a natural broader question: how far can repeated joining with copies of the same graph reduce the minimum multiplicity bipartition? It can always reach the minimum PSD rank, even if the original graph is not orthogonalizable.

**Theorem 2.** Let \(F\) be any finite nonempty simple graph without isolated vertices, and set \(p=\operatorname{mr}_+(F)\). For every integer \(t\ge p(p+1)/2\), the join \(F^{\vee t}\) of \(t\) disjoint copies of \(F\) satisfies
\[
 q(F^{\vee t})=2,\qquad
 \operatorname{MB}(F^{\vee t})=p.
\tag{16}
\]
If an exact-support rank-\(p\) Gram frame for \(F\) is already tight, the conclusion holds for all \(t\ge1\).

*Proof.* Let \(z_1,\ldots,z_n\) be nonzero real vectors spanning \(\mathbb R^p\), with exact Gram support \(F\), and let \(S=\sum_i z_i z_i^{\mathsf T}\), a positive definite matrix. Nonzero vectors are assured by absence of isolated vertices. A tight rank-\(p\) frame for the join can be obtained by assigning a rotated, rescaled copy of these \(n\) vectors to each factor, as soon as the following two conditions hold:
\[
 \sum_{a=1}^t w_a R_a S R_a^{\mathsf T}=\frac{\operatorname{tr}S}{p}I_p,\qquad
 \langle R_a z_i,R_b z_j\rangle\ne0\quad (a\ne b,\ \text{all }i,j),
\tag{17}
\]
where \(w_a>0,\ \sum_a w_a=1,\ R_a\in SO(p)\). The frame vectors are \(\sqrt{w_a}R_a z_i\). Their within-factor inner products preserve exact support; the second condition produces every required cross edge.

If \(p=1\), every vector is nonzero and \(F\) is complete. The assertion is immediate. If \(S\) is scalar, the first identity holds for arbitrary rotations and weights, and the second is obtained for any \(t\) by independent generic rotations: with all other variables fixed, varying one rotation can move its nonzero vector onto any direction. The analytic nonzero conditions on the finite connected product of \(SO(p)\) hold simultaneously. The same argument covers \(t=1\), when there is no cross condition.

Suppose \(p\ge2\) and \(T=S-(\operatorname{tr}S/p)I_p\ne0\). Put \(D=p(p+1)/2-1\), the dimension of the traceless real symmetric space \(V\). Its conjugation orbit \(\mathcal O=\{RTR^{\mathsf T}:R\in SO(p)\}\) spans \(V\). Indeed, diagonalize \(T\) by an \(SO(p)\) matrix. Its diagonal eigenvalues are not all equal. Permuting two unequal diagonal entries and subtracting the resulting orbit points gives a nonzero multiple of \(E_{ii}-E_{jj}\). Any permutation of diagonal entries can be effected by a signed permutation of determinant one, which has the same conjugation on a diagonal matrix. Conjugating the difference gives every diagonal coordinate difference. A \(\pi/4\) rotation in the \((i,j)\) plane converts that difference to a nonzero multiple of \(E_{ij}+E_{ji}\). The span of the orbit is invariant under rotation, so it contains all these diagonal and off-diagonal basis elements.

The Haar average of the orbit is zero. In fact it is a traceless symmetric matrix invariant under every conjugation by \(SO(p)\); such a matrix is scalar because a rotation can carry any unit vector to any other, making its quadratic form constant on the unit sphere. The convex hull of this compact orbit is compact in finite dimensions and contains its Haar average. Moreover zero is an interior point in \(V\). Otherwise a nonzero supporting linear functional at zero is nonnegative at every orbit point and has Haar mean zero; continuity and full support of Haar measure force it to vanish on the orbit, contrary to the span just proved.

It follows that finitely many orbit points already have zero in the interior of their convex hull. To see this explicitly, take the vertices of a small coordinate cross-polytope around zero contained in \(\operatorname{conv}\mathcal O\), and write each as a finite convex combination of orbit points. The union of their finite lists encloses that cross-polytope. Denote the orientations producing this finite list by \(R_1,\ldots,R_M\). Necessarily \(M\ge D+1\).

Perturb these orientations by arbitrarily small independent rotations, imposing two generic conditions simultaneously: every \(D\)-element subset of their orbit points is linearly independent in \(V\), and every cross pairing in (17) is nonzero. The first condition for a given subset is the nonvanishing of a determinant of its \(D\) coordinate vectors in \(V\); it is not an identically zero analytic function of those rotations, since the orbit spans \(V\) and independent rotations can select a spanning basis. The second consists of finitely many other non-identically-zero real analytic functions, as above. Since \(SO(p)^M\) is connected, the simultaneous nonzero conditions are dense. These perturbations preserve zero in the interior of the convex hull, by choosing the changes in orbit points sufficiently smaller than the radius of a ball initially contained in that convex hull: in every unit dual direction its support function changes by at most the largest such displacement.

By Carathéodory's theorem, zero is a convex combination of at most \(D+1\) of the perturbed orbit points. Every subset of at most \(D\) points is linearly independent (extend it to a \(D\)-subset of the full list), so no such subset can have zero as a convex combination. Hence exactly \(D+1\) points are needed and all their weights are strictly positive. They are affinely independent: their linear coordinate matrix has rank \(D\), its kernel is the one-dimensional space generated by the positive weight vector of sum one, and no nonzero multiple of that vector has sum zero. We have obtained (17) for precisely \(D+1=p(p+1)/2\) copies.

For any larger prescribed \(t\), add \(t-D-1\) rotations, chosen successively with all their cross inner products nonzero against the earlier ones; the same generic analytic argument works for each step. Assign all extra copies strictly positive sufficiently small weights. Because the original \(D+1\) points are affinely independent, their augmented coordinate matrix in \(V\times\mathbb R\) (last coordinate one) is invertible. Their weights can therefore be adjusted continuously and uniquely to compensate the extra weighted orbit sum and keep the total weight one. At zero extra weights the earlier solution is strictly positive, so for sufficiently small positive extra weights all adjusted original weights remain strictly positive. This gives (17) for every \(t\ge D+1\).

The Gram matrix from (17), divided by \(\operatorname{tr}S/p>0\), is a rank-\(p\) projection with exact support \(F^{\vee t}\), since its frame operator is scalar. The graph is nonempty with edges, so its minimum distinct-eigenvalue count is two. Every PSD realization of the join restricts to a PSD realization of a factor, and therefore its minimum projection rank is at least \(\operatorname{mr}_+(F)=p\). This proves (16). \(\square\)

In particular the minimum PSD rank is the exact eventual multiplicity bipartition under repeated self-joins, not merely a lower bound. The number \(p(p+1)/2\) is a universal sufficient bound; the example in §3 reaches the limit with two copies. We make no claim that this sufficient bound is optimal.

## 5. Separate unequal-parameter Conjecture 5.3 and the earlier bordering obstruction

The actual 2019 Conjecture 5.3 in [1] assumes \(q(G)=q(H)=2\), \(\operatorname{MB}(G)=\operatorname{mr}_+(G)=k_1\), \(\operatorname{MB}(H)=\operatorname{mr}_+(H)=k_2\), and proposes that \(q(G\vee H)=2\) with minimum multiplicity bipartition \(\max(k_1,k_2)\). The example (15) does not itself contradict this extra hypothesis.

That separate conjecture nevertheless fails, as a direct consequence of the prior hypercube obstruction in Abiad et al. [3, Theorem 4.5]. One may also see it with a finite elementary example. Let \(G=C_4=K_{2,2}\), and \(H=Q_{10}\) be the ten-dimensional hypercube. Both admit symmetric orthogonal exact-support realizations: for cubes, start with the \(2\times2\) swap and iterate
\[
 A_{j+1}=\begin{pmatrix}(3/5)A_j&(4/5)I\\(4/5)I&-(3/5)A_j\end{pmatrix},
\]
which is symmetric orthogonal with zero diagonal and correct support by induction. The \(2\)-cube is \(C_4\). Their two eigenvalue multiplicities are equal, and their independent bipartition classes imply that every faithful PSD Gram realization has rank at least half their vertex count (every vector is nonzero and the vectors indexed by one bipartition class are mutually orthogonal). Hence \(k_1=2\), \(k_2=512\), and both meet the exact equality hypotheses.

The Hamming code of length seven defined as the kernel of the \(3\times7\) binary parity-check matrix with its seven columns all the distinct nonzero vectors of \(\mathbb F_2^3\) has 16 words and minimum Hamming distance at least three. Appending three zero coordinates embeds those words in the ten-cube. If \(G\vee H\) had \(q=2\), an affine spectral change would give a symmetric orthogonal matrix written in blocks as
\[
 \begin{pmatrix}B&C\\ C^{\mathsf T}&D\end{pmatrix},
 \qquad B\in\mathcal S(H),\quad C\in\mathbb R^{1024\times4}.
\]
Squaring gives \(CC^{\mathsf T}=I-B^2\). For distinct vertices of \(H\) at distance at least three, \((B^2)_{xy}=0\), because there is no direct edge or common neighbor. Therefore the sixteen rows of \(C\) indexed by those codewords are nonzero (the join makes every cross entry nonzero) and mutually orthogonal in \(\mathbb R^4\), a contradiction. This is the elementary common-neighbor bordering obstruction credited to [3], with a standard Hamming packing. Thus \(q(G\vee H)>2\). We include this as an explicit connection between the two sources, not a first hypercube obstruction or an independent novelty claim for Conjecture 5.3.

## 6. References and scope

[1] Mohammad Adm, Shaun Fallat, Karen Meagher, Shahla Nasserasr, Sarah Plosker and Boting Yang, *Achievable multiplicity partitions in the inverse eigenvalue problem of a graph*, Special Matrices 7 (2019), 276–290, DOI 10.1515/spma-2019-0022, https://www.degruyterbrill.com/document/doi/10.1515/spma-2019-0022/html. Actual §2 defines the graph parameters, Lemma 2.5 gives (1), §5 gives Conjecture 5.3 and Question 5.2, and the paper proposes equality in the equal-parameter join upper bound.

[2] Same authors, *Corrigendum to “Achievable Multiplicity partitions in the Inverse Eigenvalue Problem of a graph” [Spec. Matrices 2019; 7:276–290.]*, Special Matrices 8 (2020), 235–241, DOI 10.1515/spma-2020-0117, https://www.degruyterbrill.com/document/doi/10.1515/spma-2020-0117/html. Actual Theorem 3.8 retains the equal-parameter join upper bound with corrected preceding results and explicitly discusses the unresolved strict inequality \(k\ge4\) immediately after its proof.

[3] Aida Abiad, Shaun M. Fallat, Mark Kempton, Rupert H. Levene, Polona Oblak, Helena Šmigoc, Michael Tait and Kevin Vander Meulen, *Bordering of Symmetric Matrices and an Application to the Minimum Number of Distinct Eigenvalues for the Join of Graphs*, arXiv:2303.07949v2 (2023), https://arxiv.org/pdf/2303.07949v2. Actual §4.2, Theorem 4.5 and proof give the hypercube small-clique obstruction and the known two-eigenvalue cube representation. The last section derives the stated application of their mechanism; it is not a first bordering lower bound.

[4] Rupert H. Levene, Polona Oblak and Helena Šmigoc, *Distinct eigenvalues are realizable with generic eigenvectors*, DOI 10.1080/03081087.2023.2232090, https://www.tandfonline.com/doi/full/10.1080/03081087.2023.2232090. Actual Theorem 3.4 gives the two-eigenvalue join upper bound whenever the two graphs have paired connected components whose sizes differ by at most two, including the self-join of any graph. Related compatible multiplicity matrix theory is developed in their *Orthogonal symmetric matrices and joins of graphs*, Linear Algebra Appl. 652 (2022), 213–238, https://arxiv.org/abs/2012.12694, and *Orthogonalisability of joins of graphs*, https://arxiv.org/abs/2503.20582. The present repeated-join theorem concerns the exact eventual minimum multiplicity rank, not first orthogonalizability of self-joins.

The new claims are the exact edge-slot expansion structure for every allowed base graph, its connected unbounded-ratio consequence for Question 5.2, the strict connected self-join with explicit exact numerical values in (15), and the universal eventual self-join rank theorem (16). The original conjecture about inclusion between all general multiplicity bipartition classes is a different question and is not resolved here. The ordinary support convention, affine projection equivalence, and generic orthogonal rotation methodology are prior. Current broad direct source searches found [1], [2], and adjacent graph inverse eigenvalue work including [4], but no matching strict join, unbounded connected multiplicity-gap theorem, or exact eventual self-join minimum rank. Fresh broad WRS 14,045-record and AIRR 5,212-record catalogue searches found no corresponding result, and our own full 86,168-path repository tree at ddcffedc likewise found no exact antecedent after author and synonymous-term screening. Two independent peer mathematical cold audits reconstructed the entire structural proof, including the explicit Gram calculation and the universal convex-orbit perturbation argument. This is a scoped source and proof audit, not an externally refereed priority claim.
