# A universal polynomial clique-number bound for Hadamard critical exponents of arbitrary graphs

Blake Stone — January 2, 2027.

## Abstract

The problem of understanding which entrywise powers preserve positivity on sparse positive semidefinite matrices asks in particular whether the critical exponent is controlled by graph structure. The known exact chordal formula depends on clique and almost-clique size, but recent counterexamples show that critical exponents need not be integral and that their sharp structure is more complicated. We prove a dimension-independent polynomial bound solely in the clique number, with no coloring, planarity, minor, or treewidth hypothesis. For a graph of clique number at most \(s\), every nonnegative real entrywise power beyond an explicit \(O(s^4\log s)\) threshold preserves positivity. The mechanism separates high-correlation clusters of at most \(s\) Gram vectors and uses a tensor-span separation lemma that is uniform even when the local Gram blocks are arbitrarily ill-conditioned or singular. A Ramsey–Bessel bound on entrywise row moments then turns pairwise tensor-span contraction into block diagonal dominance. The same polynomial bound, up to one unit, holds for the signed and absolute powers on arbitrary real PSD inputs. More generally we prove a local-to-global monomial-shift theorem for arbitrary entrywise functions on complex correlation matrices, reducing bounded-clique positivity to order at most 2s with a fixed integer degree shift. These results include perfect graphs as a special case but do not classify their exact individual critical exponents.

## 1. Setup, source, and statement

For a finite simple graph \(G\) on \([n]\), let
\[
 {\cal P}_G^+=\{A\in\mathbb R^{n\times n}:A=A^{\mathsf T}\succeq0,\ 
          a_{ij}\ge0,\ a_{ij}=0\text{ if }i\ne j,\ ij\notin E(G)\}.
\]
For \(p>0\), write \(A^{\circ p}=(a_{ij}^{p})\), with \(0^p=0\). The admissible set is \({\cal H}_G=\{p>0: A^{\circ p}\succeq0\ \forall A\in{\cal P}_G^+\}\) and the critical exponent is
\[
 \operatorname{CE}(G)=\inf\{q\ge0:(q,\infty)\subseteq{\cal H}_G\}.
\]
This agrees with the standard positive-power convention of [GKR], since for each fixed matrix its powered entries are continuous at all \(p>0\). The classical FitzGerald–Horn theorem [FH] gives \([n-2,\infty)\cap(0,\infty)\subseteq{\cal H}_G\); the Schur product theorem gives every positive integer.

The actual problem source is Guillot–Khare–Rajaratnam [GKR], *Critical exponents of graphs*, JCTA 139 (2016), 30–58, §5 Question (3), which asks for exponents in broader graph families, specifically perfect graphs. The same target is retained as Problem 3 of Belton–Guillot–Khare–Putinar [BGKP, §4.1] and the NLA catalogue MF-35. The exact chordal theorem [GKR, Theorem 1.4] says the exponent is \(r-2\), where \(r\) is the largest order of a complete or almost-complete subgraph. Their bipartite result gives exponent one if a connected bipartite graph has at least three vertices. We also credit the 2026 work [B] (arXiv:2612.09089), which finds fractional exponents (including the house), computes theta and wheel cases, proves \(\operatorname{CE}(G)\le3\) on planar graphs, \(\operatorname{CE}(G)\le\operatorname{tw}(G)\) generally, and \(\operatorname{CE}(G)\le2\) sharply on triangle-free graphs. These results are antecedents, not claimed here.

The following theorem concerns arbitrary graphs, including graphs of fixed clique number and unbounded chromatic number.

**Theorem 1.** Let \(s\ge2\) be an integer and let
\[
 t_s=\cos\frac{\pi}{2s}\in(0,1),\qquad
 R_s=\frac{(s+1)^{s-1}}{(s-1)!}.
\]
Define three positive integers
\[
 \begin{split}
 L_s^{(1)}&=2^{s-1}+
     \left\lceil\frac{\log(s(s-1))}{-\log t_s}\right\rceil,\\
 L_s^{(2)}&=2s+
     \left\lceil\frac{\log(s^2R_s)}{-\log t_s}\right\rceil,\\
 L_s^{(3)}&=\max\left\{\left\lceil\frac{\log(2s(s-1))}{-\log t_s}\right\rceil,
       2s+\left\lceil 2\log_2(2s^2R_s)\right\rceil\right\},\\
 L_s&=\min(L_s^{(1)},L_s^{(2)},L_s^{(3)}),\\
 P_s&=s^2 L_s+2s-2.
 \end{split}                                                      \tag{1}
\]
Every finite graph \(G\) with clique number at most \(s\) satisfies
\[
                        [P_s,\infty)\subseteq {\cal H}_G .
                                                                    \tag{2}
\]
In particular \(\operatorname{CE}(G)\le P_s=O(s^4\log s)\), independently of the number of vertices, chromatic number, treewidth, or any other graph parameter. For \(s=1\) every matrix in the cone is diagonal and the exponent is zero. For \(s=2\) the earlier sharp uniform bound two in [B, Lemma 4.4 and Theorem 4.1] is much stronger than (1).

The quantitative polynomial bound in (1) is deliberately not asserted sharp. It answers the dimension-independent bounded-clique aspect of the graph critical-exponent program; it does not give the exact exponent of every perfect graph. For perfect graphs, a more immediate linear bound \(2s-3\) for \(s\ge2\) follows from two results of [B], as explained in §6; the distinctive content of (2) is the bound for **all** graphs with bounded clique number, including those whose chromatic number is arbitrarily large.

## 2. Two uniform row moment bounds

We first normalize any \(A\in{\cal P}_G^+\) to a correlation matrix. A zero diagonal forces its entire row and column to vanish by the \(2\times2\) principal minors, so such rows may be omitted and later restored. On all positive-diagonal rows let
\[
 a_{ij}'=\frac{a_{ij}}{\sqrt{a_{ii}a_{jj}}}.
\]
Then \(A'\in{\cal P}_G^+\), with unit diagonal, and \(A^{\circ p}\) is a positive diagonal congruence of \((A')^{\circ p}\). We henceforth write \(A\) for a correlation matrix. There are real unit vectors \(u_1,\ldots,u_n\) with \(a_{ij}=\langle u_i,u_j\rangle\in[0,1]\). A nondiagonal positive Gram entry implies the corresponding graph edge. Graph nonedges imply orthogonality.

**Lemma 2.** If \(\omega(G)\le s\), then for every \(i\)
\[
       \sum_{j\ne i}a_{ij}^{2^{s-1}}\le s-1.                    \tag{3}
\]
Proof. Induct on \(s\), with \(s=1\) immediate since all offdiagonal entries vanish. Fix \(s\ge2\) and let \(N\) be the graph neighborhood of \(i\). The induced graph \(G[N]\) has clique number at most \(s-1\), since a clique of size \(s\) in \(N\) plus \(i\) would be a clique of size \(s+1\) in \(G\). Set \(b=2^{s-2}\). By induction the matrix \(B=(A[N])^{\circ b}\) has diagonal one and each offdiagonal row sum at most \(s-2\). The largest eigenvalue of \(B\) is at most the largest absolute row sum, hence at most \(s-1\). The matrix on \(\{i\}\cup N\), powered entrywise to the positive integer \(b\), is PSD by the Schur product theorem. Its Schur complement of the unit diagonal at \(i\) gives
\[
 B-yy^{\mathsf T}\succeq0,\qquad y=(a_{ij}^b)_{j\in N}.
\]
Thus \(\|y\|_2^2\le \|B\|_2\le s-1\); indeed \(B\succeq yy^{\mathsf T}\) and the latter largest eigenvalue is \(\|y\|_2^2\). All other entries in row \(i\) vanish. This proves (3). If \(N\) is empty, the same bound is trivial. ∎

For polynomial dependence on the clique size, the moment exponent can instead be made linear at the cost of a still controlled coefficient.

**Lemma 3.** If \(\omega(G)\le s\), \(s\ge2\), then for every \(i\)
\[
                    \sum_{j\ne i}a_{ij}^{2s}\le sR_s.           \tag{4}
\]
Proof. For \(0<\tau<1\), consider \(N_i(\tau)=\{j\ne i:a_{ij}>\tau\}\). This set is contained in \(N_G(i)\), so its induced graph contains no clique of size \(s\). Any independent set of \(h\) vertices in \(N_i(\tau)\) has mutually orthogonal unit vectors. Bessel's inequality gives
\[
                          h\tau^2 <\sum_{j\text{ in set}}a_{ij}^2\le1.
\]
In particular it contains no independent set of size \(m=\lfloor\tau^{-2}\rfloor+1\). The elementary Ramsey recurrence \(R(s,m)\le R(s-1,m)+R(s,m-1)\) (divide into neighbors/nonneighbors of one vertex), starting with \(R(1,m)=R(s,1)=1\), gives \(R(s,m)\le\binom{s+m-2}{s-1}\). Here \(R(s,m)\) denotes the two-color Ramsey number, distinct from the scalar \(R_s\) in (1). Consequently
\[
 \#N_i(\tau)<R(s,m)\le\binom{s+\lfloor\tau^{-2}\rfloor-1}{s-1}
 \le \frac{(s+\tau^{-2})^{s-1}}{(s-1)!}
 \le R_s\tau^{-2(s-1)} .
\]
The last inequality uses \(0<\tau<1\). Summing powers by the elementary layer-cake formula therefore yields
\[
 \sum_{j\ne i}a_{ij}^{2s}
 =2s\int_0^1 \tau^{2s-1}\#N_i(\tau)\,d\tau
 \le 2sR_s\int_0^1\tau\,d\tau=sR_s .
\]
This proves (4). ∎

We will use either row bound in the following notation:
\[
                  \sum_{j\ne i}a_{ij}^{q}\le M,\qquad
                  (q,M)=(2^{s-1},s-1)\ \text{or}\ (2s,sR_s).
                                                                    \tag{5}
\]
Both hold for every row without any assumptions on degrees.

## 3. High-correlation clusters

Define an auxiliary graph on the original vertices by putting an edge between distinct \(i,j\) precisely when \(a_{ij}>t_s=\cos(\pi/(2s))\). Let its connected components be the clusters. Each cluster contains at most \(s\) vertices.

Indeed, otherwise one can select a connected subset \(U\) of exactly \(s+1\) vertices of that component, by growing a connected vertex set one vertex at a time. The induced auxiliary graph on \(U\) is connected, so any two vertices are joined by a simple path in \(U\) of at most \(s\) edges. The spherical distance \(\arccos\langle u_i,u_j\rangle\) on the Euclidean unit sphere is a metric (great-circle angle; triangle inequality follows by following successive geodesic arcs). Every path edge has spherical distance strictly less than \(\pi/(2s)\). Thus the two endpoints have distance strictly less than \(\pi/2\), which implies \(a_{ij}>0\). Their corresponding graph vertices are adjacent in \(G\). Since this is true of every distinct pair in \(U\), \(G[U]\) is a clique of size \(s+1\), contradiction.

By the component definition, if \(C,D\) are different clusters, then
\[
                       0\le a_{ij}\le t_s\qquad(i\in C,\ j\in D).
                                                                    \tag{6}
\]
The proof has used neither an assumption of nonsingular Gram blocks nor a separation of vectors within a cluster; coincident vectors and arbitrary near-coincident configurations are allowed.

## 4. Uniform tensor-span separation

Here is the main new quantitative lemma. It isolates the normalization issue that would be missed by simply estimating the individual cross entries of a powered matrix.

**Lemma 4 (tensor span contraction).** Fix positive integers \(s,L\) and put \(k=s^2L\). In real or complex Hilbert spaces let \(u_1,\dots,u_h\) and \(v_1,\dots,v_g\) be unit vectors in a common Hilbert space \(H\), where \(h,g\le s\). Let \(a_i,b_j\) be arbitrary unit vectors in a second common Hilbert space \(K\). Form subspaces of \(H^{\otimes k}\otimes K\):
\[
 \mathcal U=\operatorname{span}\{u_i^{\otimes k}\otimes a_i:1\le i\le h\},
 \qquad
 \mathcal V=\operatorname{span}\{v_j^{\otimes k}\otimes b_j:1\le j\le g\}.
\]
For every \(x\in\mathcal U,\ y\in\mathcal V\),
\[
 |\langle x,y\rangle|
 \le \left(\sum_{i=1}^h\sum_{j=1}^g
                 |\langle u_i,v_j\rangle|^L\right)\|x\|\,\|y\|.
                                                                    \tag{7}
\]
In particular this is uniform in dependence, multiplicity, or conditioning of either generating family; the second Hilbert-space factors need satisfy no overlap bound.

Proof. Partition the \(k\) tensor factors of \(H^{\otimes k}\) into \(s\times s\) blocks indexed by \((i,j)\), each of length \(L\). Tensor permutation identifies the space with this blocked product. For \(1\le i\le h\) let \(P_i\) be the orthogonal projection that projects the tensor factors in the **entire row \(i\)** of blocks onto their common unit vector \(u_i^{\otimes sL}\), acting as the identity on all other factors and \(K\). Similarly for \(1\le j\le g\), \(Q_j\) projects the tensor factors in column \(j\) onto \(v_j^{\otimes sL}\), acting as the identity elsewhere. Different \(P_i\) commute because their nonidentity tensor factors are disjoint, and likewise different \(Q_j\) commute.

The projection onto the sum of the ranges of the \(P_i\)'s is
\[
             P=I-\prod_{i=1}^h(I-P_i),
 \qquad       Q=I-\prod_{j=1}^g(I-Q_j)
\]
for the \(Q_j\)'s. These are orthogonal projections because the factors commute within their respective products. Each generator \(u_i^{\otimes k}\otimes a_i\) lies in the range of \(P_i\), hence \(\mathcal U\subseteq\operatorname{ran}P\), and similarly \(\mathcal V\subseteq\operatorname{ran}Q\).

Expand the union projections by a telescoping product:
\[
 P=\sum_{i=1}^h P_i\prod_{r<i}(I-P_r)=\sum_i U_iP_i,
 \qquad
 Q=\sum_{j=1}^g Q_j\prod_{r<j}(I-Q_r)=\sum_j Q_j V_j,
\]
where \(U_i,V_j\) are products of commuting orthogonal projections, hence contractions. The order of \(P_i\) and \(U_i\), or \(Q_j\) and \(V_j\), can be interchanged within each product. Therefore
\[
                         \|P Q\|\le\sum_{i,j}\|P_iQ_j\|.
\]
The tensor row of \(P_i\) and tensor column of \(Q_j\) intersect in exactly the block \((i,j)\) of \(L\) tensor positions. The rank-one projections onto tensor powers factor as tensor products over the individual positions, so on that shared block their product is the product of rank-one projections onto \(u_i^{\otimes L}\) and \(v_j^{\otimes L}\). Its norm is \(|\langle u_i^{\otimes L},v_j^{\otimes L}\rangle|=|\langle u_i,v_j\rangle|^L\). On every remaining position, at most one of the two projections is nonidentity, hence contributes operator norm one. The operator is the identity on \(K\). Thus \(\|P_iQ_j\|\le|\langle u_i,v_j\rangle|^L\) (indeed equality holds). Finally \(x=Px,\ y=Qy\), so \(|\langle x,y\rangle|=|\langle x,PQ y\rangle|\le\|PQ\|\|x\|\|y\|\). This proves (7). ∎

The tensor-product projections act on the whole tensor product, not on the symmetric tensor subspace alone. This is harmless since the two relevant finite-dimensional generating spans are contained in their ranges. No inversion of a local Gram matrix or estimate of its smallest eigenvalue is involved.

## 5. From pairwise tensor separation to global positivity

Fix either pair \((q,M)\) of (5). Put
\[
     L=q+\left\lceil\frac{\log(sM)}{-\log t_s}\right\rceil,
     \qquad k=s^2L,\qquad p\ge k+2s-2.
\]
Then \(L\ge q\) and \(sM t_s^{L-q}\le1\). We also allow \(L=L_s^{(3)}\) from (1), whose row bound is verified separately after (9). In each case put \(k=s^2L\) and take \(p\ge k+2s-2\). We prove positivity of \(A^{\circ p}\) for this arbitrary *real* \(p\). Write \(\beta=p-k\), so \(\beta\ge2s-2>0\). By the FitzGerald–Horn theorem, every principal block \(A[C\cup D]^{\circ\beta}\) on the union of any two different clusters is PSD: its size is at most \(2s\), and \(\beta\) is at least that size minus two. Each such powered Gram block has unit diagonal, hence admits a real unit-vector Gram representation \(w_i\) for \(i\in C\cup D\). The representation may depend on the pair \(C,D\); this is sufficient for the ensuing pairwise inequalities. The powered Gram block for a single cluster is likewise PSD. 

On the union \(C\cup D\), the vectors \(u_i^{\otimes k}\otimes w_i\) have Gram matrix exactly \(A[C\cup D]^{\circ p}\), since their inner products multiply as
\[
     \langle u_i^{\otimes k},u_j^{\otimes k}\rangle
           \langle w_i,w_j\rangle=a_{ij}^k a_{ij}^{\beta}=a_{ij}^{p}.
\]
Here the integer tensor exponent \(k\) and the real local exponent \(\beta\) are separate. The Gram representation for \(\beta\) uses only blocks of order at most \(2s\).

Given an arbitrary real column vector \(z=(z_i)\), define
\[
 e_C=\bigl(z_C^{\mathsf T} A[C]^{\circ p} z_C\bigr)^{1/2}\ge0,
 \qquad
 \lambda_{CD}=\sum_{i\in C,j\in D}a_{ij}^L\quad(C\ne D).
\]
Apply Lemma 4 to the two coefficient sums in the pairwise tensor representation above. Their norms are exactly \(e_C,e_D\), even if either local quadratic form vanishes; their inner product is the cross quadratic form. We obtain
\[
           |z_C^{\mathsf T}(A^{\circ p})_{C,D}z_D|
                       \le\lambda_{CD} e_C e_D .                \tag{8}
\]
This estimate is the precise block-normalized contraction, not merely smallness of the individual offblock entries.

For either of the first two choices of \(L\), by (6), (5), and \(L\ge q\),
\[
 \begin{split}
 \sum_{D\ne C}\lambda_{CD}
 &=\sum_{i\in C}\sum_{j\notin C}a_{ij}^L\\
 &\le t_s^{L-q}\sum_{i\in C}\sum_{j\notin C}a_{ij}^q
 \le |C|M t_s^{L-q}
 \le sM t_s^{L-q}\le1 .
 \end{split}                                                       \tag{9}
\]
For the third choice \(L=L_s^{(3)}\), split each row into high entries \(a_{ij}>1/\sqrt2\) and low entries \(a_{ij}\le1/\sqrt2\). Any two high neighbors of \(i\) have spherical distance strictly less than \(\pi/2\), because each has distance strictly below \(\pi/4\) from \(u_i\). Their Gram entry is positive, so the high neighbors form a clique together with \(i\), and there are at most \(s-1\) of them. On intercluster entries the high ones are also at most \(t_s\). By (4), the low entries of row \(i\) have \(L\)-power sum at most \(sR_s\,2^{-(L-2s)/2}\), since \(L\ge2s\). Therefore
\[
 \sum_{D\ne C}\lambda_{CD}\le
 s(s-1)t_s^L+s^2R_s\,2^{-(L-2s)/2}\le\frac12+\frac12=1
 \tag{9a}
\]
by the two defining terms of \(L_s^{(3)}\). This proves the same row-sum estimate for all three choices of \(L\).

All \(\lambda_{CD}\) are nonnegative and symmetric. The sum is over all other clusters, regardless of their number. Finally,
\[
 \begin{split}
 z^{\mathsf T}A^{\circ p}z
 &\ge\sum_C e_C^2-2\sum_{C<D}\lambda_{CD} e_C e_D\\
 &\ge\sum_C e_C^2-\sum_{C<D}\lambda_{CD}(e_C^2+e_D^2)\\
 &=\sum_C\left(1-\sum_{D\ne C}\lambda_{CD}\right)e_C^2\ge0 .
 \end{split}                                                       \tag{10}
\]
The second inequality is \(2ab\le a^2+b^2\). Thus \(A^{\circ p}\succeq0\). The argument has no dependence on \(n\), and diagonal normalizing congruence returns the result for every matrix in \({\cal P}_G^+\). Choosing the smallest of the three integer \(L\) values gives (1)–(2).

To bound the displayed integer \(P_s\) polynomially, observe that for \(0\le x<\pi/2\), \(-\log(\cos x)\ge x^2/2\), by integrating \(\tan x\ge x\). Hence \(-\log t_s\ge\pi^2/(8s^2)\). Also the elementary factorial lower bound \(m!\ge(m/e)^m\) (from \(\sum_{j=1}^m\log j\ge\int_1^m\log x\,dx\)) gives
\[
 R_s\le e^{s-1}\left(1+\frac2{s-1}\right)^{s-1}
 \le e^{s+1}.
\]
In particular the first term defining \(L_s^{(3)}\) is at most \(1+(8s^2/\pi^2)\log(2s(s-1))=O(s^2\log s)\), and its second term is at most \(2s+1+2(\log 2+2\log s+s+1)/\log 2=O(s)\). Thus
\[
                    P_s\le s^2L_s^{(3)}+2s-2=O(s^4\log s).
\]
This completes the proof of Theorem 1.

## 6. Relation to the more immediate coloring bound and prior results

For clarity, we distinguish the clique-number theorem from a simpler consequence of the already-proved 2026 graph-power results. Suppose \(\chi(G)\le s\) and \(s\ge2\). Enlarge \(G\) to the complete \(s\)-partite graph of some proper coloring (empty classes can be omitted, or a singleton vertex can be added in an empty class without affecting the upper bound by graph inclusion). A tree-decomposition of a complete multipartite graph into bags consisting of every vertex of the other parts and one vertex from a selected part is immediate: connect the bags by any tree. All vertices of the other parts occur in every bag; each selected-part vertex occurs in only one; every edge has both endpoints in some bag. Lemma 2.1 of [B] therefore bounds the exponent by one plus that of the graph with the selected part shrunk to a singleton. Repeat for \(s-2\) parts, always retaining earlier singletons in every bag; after these steps the graph is a join of a clique \(K_{s-2}\) with a bipartite graph. [B, Remark 2.7] gives its admissible powers from \(s-1\) upwards. Consequently
\[
                 \operatorname{CE}(G)\le 2s-3
                      \quad(\chi(G)\le s,\ s\ge2).              \tag{11}
\]
At \(s=2\) the bipartite theorem of [GKR] directly gives one, including disconnected graphs by blocks. The monotonicity under graph inclusion used here is immediate: a matrix supported on the smaller graph belongs to the permitted class of the larger graph (extra edges may also carry zero entries). If a vertex set is enlarged, use zero extra rows and columns. We record (11) only as a direct combination of [B]'s theorems, not as a separate proof mechanism for arbitrary bounded-clique graphs.

For a perfect graph one can set \(s=\omega(G)=\chi(G)\) in (11). Thus (11) gives a sharper upper estimate than (1) on that family, but does not settle exact individual exponents. The main theorem (2), in contrast, cannot follow from (11) by controlling chromatic number in terms of clique number: even triangle-free graphs can have arbitrarily large chromatic number. Neither can it follow from a bounded treewidth or a planar hypothesis. The new mechanisms are the high-correlation clique clusters, uniform tensor-span cross bound (7), and its row-moment summation (9)–(10), with the more general local-to-global shift (12) proved in §7. Row moment (3) reuses the local orthogonality idea of [B, Lemma 4.4]; it does not itself suffice for global PSD, since its bound exceeds one when \(s>2\). The new block comparison is what resolves that obstacle without conditioning assumptions.

## 7. Signed and absolute powers, and a general monomial-shift theorem for complex correlations

The theorem extends to all three graph critical exponents of [GKR, Definition 1.3], and more generally to arbitrary local entrywise preservers. We state the correlation-matrix transfer separately because general functions need not commute with diagonal normalization.

**Theorem 5 (local-to-global shift).** Fix \(s\ge2\) and let \(k_s=s^2L_s\), with \(L_s\) as in (1). Let \(f\) be a complex-valued function on the closed complex unit disk satisfying \(f(\bar z)=\overline{f(z)}\). Suppose that \(f[A]\succeq0\) for every complex Hermitian correlation matrix \(A\) of order at most \(2s\). Then, for every pair of nonnegative integers \(r,t\) with \(r+t\ge k_s\), the entrywise function
\[
                         z\longmapsto z^r\bar z^{\,t} f(z)      \tag{12}
\]
preserves positive semidefiniteness on all complex Hermitian correlation matrices of arbitrary order whose offdiagonal support is contained in a graph of clique number at most \(s\). As usual a factor with exponent zero is one, including at zero; because \(r+t\ge k_s>0\), the function (12) vanishes at zero. No hypothesis of analyticity or continuity of f is needed. There is a real variant: assume f real-valued on \([-1,1]\) and local positivity on real correlation matrices of order at most \(2s\), and replace (12) by \(x^{r+t} f(x)\).

**Corollary 6 (all three real exponents).** If \(\omega(G)\le s\), then for every real PSD matrix A with the graph's zeros (its nonzero entries need not be nonnegative), both
\[
             \phi_p[A]=(|a_{ij}|^p),\qquad
             \psi_p[A]=(\operatorname{sgn}(a_{ij})|a_{ij}|^p)
\]
are PSD for every \(p\ge 2\lceil k_s/2\rceil+2s-2\), with the functions taken to be zero at a zero entry. Together with Theorem 1,
\[
             \operatorname{CE}_H(G),\ 
             \operatorname{CE}^{\phi}(G),\
             \operatorname{CE}^{\psi}(G)
              \le 2\lceil k_s/2\rceil+2s-2
              \le P_s+1=O(s^4\log s).                         \tag{13}
\]
The fixed-order signed and absolute-power theorem used here is exactly [GKR, Theorem 1.2], which gives the known real \(n\)-by-\(n\) admissible sets \(\mathbb N\cup[n-2,\infty)\) for positive entries, \((2\mathbb N-1)\cup[n-2,\infty)\) for odd extension \(\psi\), and \(2\mathbb N\cup[n-2,\infty)\) for the even extension \(\phi\) (positive exponents understood). In particular both latter functions preserve arbitrary real PSD matrices whenever \(p\ge n-2>0\). This is a classical antecedent, not claimed here.

**Proof of Theorem 5.** Let A be a complex Hermitian correlation matrix with the indicated graph zeros. Use the complex Hilbert-space inner product conjugate-linear in its first argument, and let \(u_i\) be its unit Gram vectors, so \(a_{ij}=\langle u_i,u_j\rangle\). We first check all prerequisites of the earlier argument with \(a_{ij}\) replaced by \(|a_{ij}|\).

For (3) the proof by induction works verbatim with absolute powers, with one minor base convention: when \(s=2\), the neighbors are mutually orthogonal and their Gram block is the identity, so the Schur complement of the original matrix gives \(\sum_{j\ne i}|a_{ij}|^2\le1\). For \(s\ge3\), \(b=2^{s-2}\) is an even positive integer: the matrix \((|a_{ij}|^b)=(A\circ\bar A)^{\circ(b/2)}\) is PSD by the complex Schur product theorem. Thus the same Schur complement and largest-row-sum argument on the neighborhood proves \(\sum_{j\ne i}|a_{ij}|^{2^{s-1}}\le s-1\). The base \(s=1\) has no nonzero offdiagonal entry. For (4), change \(N_i(\tau)\) to the indices with \(|a_{ij}|>\tau\); complex Bessel still gives \(h\tau^2<1\) on an independent set, and the same Ramsey estimate and layer cake prove the identical absolute-power bound.

For clustering, use the projective angle \(d_{\rm pr}(u,v)=\arccos|\langle u,v\rangle|\in[0,\pi/2]\) between unit vectors. It satisfies the triangle inequality: choose phases of the first and third vectors, relative to the middle vector, so both inner products with the latter are nonnegative real. The angles with the middle then equal the projective angles, and the ordinary real spherical metric on the realification of the complex Hilbert space bounds the real spherical angle of the phaserotated first and third vectors by their sum. Their projective distance is no larger than that real spherical angle, because the absolute inner product is at least its real part. Thus the path proof of §3 applies to high edges \(|a_{ij}|>t_s\), yielding clusters of at most s vertices and \(|a_{ij}|\le t_s\) between different clusters. Similarly the neighbors with \(|a_{ij}|>1/\sqrt2\) are pairwise at projective angle strictly below \(\pi/2\), so form a clique with i; the same count and low-entry estimate give (9a). All row-sum constants used in §5 therefore hold unchanged for the absolute entries.

The assumption on f gives \(f(1)\ge0\). If it is zero, the \(2\times2\) correlation matrices with arbitrary offdiagonal \(z\) of modulus at most one force \(f(z)=0\), since a PSD matrix with zero diagonal has zero rows. Thus (12) is then zero and there is nothing to prove. Otherwise normalize f by the positive number \(f(1)\), so \(f(1)=1\) and each local f-powered PSD block is itself a correlation matrix. Restoring that scalar at the end is harmless.

Put \(k=r+t\ge k_s=s^2L_s\). In a tensor product of k copies of the ambient Hilbert space (with fixed coordinate conjugation), choose r of the factors to carry \(u_i\) and t to carry \(\bar u_i\), in the same predetermined positions for every vertex i. For a given pair of clusters, the local matrix \(f[A[C\cup D]]\) is PSD by the assumption, since its order is at most \(2s\). Write it as the Gram of unit vectors \(w_i\) in a local auxiliary Hilbert space. Then the tensor vectors
\[
                    U_i=u_i^{\otimes r}\otimes\bar u_i^{\otimes t}
                            \otimes w_i
\]
have Gram matrix (12) on the pair of clusters. The same product-factor argument as Lemma 4 bounds the cross-span norm by
\[
                   \lambda_{CD}=\sum_{i\in C,j\in D}|a_{ij}|^{L_s}.
\]
For precision, form the \(s\times s\) grid of L_s-slot blocks from any \(k_s\) of the k original tensor factors, leaving the remaining \(k-k_s\) factors idle for the projections. Each row projection fixes a product of \(u_i\)'s or \(\bar u_i\)'s according to those slots' predetermined choices. Each column projection fixes the corresponding \(u_j\)'s or their conjugates with the same choices. Row projections commute among themselves, and column projections commute among themselves, as before. Their intersection consists of L_s positions, and the norm of the product there equals the product of the absolute overlaps, each \(|a_{ij}|\), hence is \(|a_{ij}|^{L_s}\) regardless of the conjugation choices. On the idle factors and the auxiliary space the projections are identities. The union-projection telescoping proof and containment of the generators' spans are unchanged. This proves (8) for complex coefficient vectors and the pairwise product-powered blocks, with \(e_C^2=z_C^* (A_{C,C}^{\circ r}\circ\bar A_{C,C}^{\circ t}\circ f[A_{C,C}])z_C\). The local block PSD makes this real nonnegative, including singular cases.

The row sums of \(\lambda_{CD}\) are at most one by the absolute version of (9) or (9a). In the Hermitian quadratic form the offblock terms enter with twice their real parts, and thus the absolute-value comparison (10) gives the same nonnegative result. This proves (12) after undoing the scalar normalization. Over the reals complex conjugation is the identity; use real Gram representations and the same argument, proving the real variant.

For Corollary 6 choose the real variant with even degree \(k=2\lceil k_s/2\rceil\). If \(p\ge k+2s-2\), take \(f=\phi_{p-k}\) or \(f=\psi_{p-k}\). The fixed-order theorem of [GKR] just cited guarantees local positivity on all real correlation matrices of orders up to \(2s\). Multiplication by the even integer power \(x^k\) changes these functions exactly to \(\phi_p,\psi_p\) respectively, including the zero value. A general sparse real PSD matrix is reduced to a correlation matrix by dropping its zero rows and positive diagonal scaling as in §2. Both functions have positive-real scalar homogeneity \(\phi_p(cx)=c^p\phi_p(x)\), \(\psi_p(cx)=c^p\psi_p(x)\) for \(c>0\), so their output is the corresponding diagonal congruence of the correlation result. This proves (13). No analogous diagonal-scaling claim is made in Theorem 5 for an arbitrary nonhomogeneous function f. ∎

## References and scope

[FH] Carl H. FitzGerald and Roger A. Horn, *On fractional Hadamard powers of positive definite matrices*, Journal of Mathematical Analysis and Applications 61(3) (1977), 633–642. Classical fixed-order positivity theorem, used only on powered blocks of order at most \(2s\).

[GKR] Dominique Guillot, Apoorva Khare, Bala Rajaratnam, *Critical exponents of graphs*, Journal of Combinatorial Theory, Series A 139 (2016), 30–58, https://arxiv.org/abs/1504.04069 (actual §5 Question (3), Theorem 1.4 and bipartite results); corrigendum JCTA 223 (2026), 106222. Their exact chordal/bipartite formulas and preserved-power program are credited. We do not assert a formula from largest almost-clique size for nonchordal graphs.

[BGKP] Alexander Belton, Dominique Guillot, Apoorva Khare, Mihai Putinar, *A panorama of positivity. II: Fixed dimension* (2020), §4.1 Problem 3, printed p. 138, DOI 10.1090/conm/743/14958. The NLA catalogue MF-35 points to this structural perfect-graph problem. Our result is a bounded-clique uniform theorem, not a complete solution of all exact perfect-graph values.

[B] Ludovick Bouthat and Dominique Guillot, *Nonintegral critical exponents of graphs: five vertices, theta graphs, and triangle-free counterexamples*, arXiv:2612.09089v1, December 5, 2026, actual Lemma 2.1, Corollary 2.2, Remark 2.7, Theorem 2.8 and Lemma 4.4/Theorem 4.1, https://arxiv.org/abs/2612.09089 . Exact recent graph critical-exponent antecedents credit included above.

The Ramsey recurrence, Bessel, spherical angle triangle inequality, tensor-product projection identities, and elementary block quadratic comparison are standard facts with the relevant arguments included. No external referee review or formal proof verification is asserted. The full homogeneous scope is finite graphs of arbitrary order, nonnegative real symmetric PSD matrices for ordinary powers and arbitrary real symmetric PSD matrices for their signed/even extensions, with the displayed real exponent thresholds. The complex result (12) concerns arbitrary functions on correlation matrices, not unnormalized general input unless homogeneity supplies a diagonal scaling. We do not assert sharp dependence on clique number or the exact critical exponent of a specified nonchordal graph. Independent cold proof reviews of the mathematical version (32,349 bytes) by the director and both separate graph/number-theory reviewers independently reconstructed all of §§1–7 without finding a gap. Earlier versions (21,890 and 23,118 bytes) likewise passed the core and sharpened estimate reviews. Current-prior and diagnostic scope is recorded below.

## Verification and prior scope

The complete current own-repository tree at immutable `a8304ab0911ba1255a4c211e7a7a65dd4ef69bca` was searched across categories without truncation under the Guillot–Khare–Rajaratnam, Bouthat critical/Hadamard, graph critical exponent, entrywise power/clique, tensor-span separation, and monomial-shift positivity aliases; no matching result was present. A current live title/abstract prior gate (January 2, 2027, 09:20 UTC; WRS 14,045 records, AIRR 5,368) found the cited source and adjacent complex entrywise powers and real cycle/bipartite results, not an arbitrary-graph clique-only bound. Focused current searches for the complex local-to-global monomial shift found GKR, general sparse positivity preservers, and the adjacent 2026 *Entrywise transforms preserving matrix positivity and nonpositivity* (DOI 10.1112/jlms.70560, §6 bidirectional sign-preserver problem), not the one-way local-to-global shift asserted here. The independent prior reviewer confirmed the same focused current scope, with arXiv:1406.3408 tree-sparse analytical negative-coefficient results and arXiv:2608.15904 fixed-order Euler–Hankel positivity also distinguished. All prior gates are clear for the stated narrow novelty scope. These are bounded literature checks, not a certification of external priority.

An independent exact-arithmetic regression is provided as `GraphCriticalExponent-TensorSpanSeparation-ExactRationalComplexRegression-MF35-20270102.js`. Executed using BigInt Gaussian-rational arithmetic, 64 block PSD tests of Lemma 4 and its mixed-conjugate/idle-slot extension passed, including six tests with repeated generators (singular local blocks). It tests the quadratic form inequality via exact Hermitian Schur elimination of the block with diagonal pieces multiplied by the cross bound and unscaled offdiagonal blocks. This finite diagnostic is not a substitute for the general analytical proof.
